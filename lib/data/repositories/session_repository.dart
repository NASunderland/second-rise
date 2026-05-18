import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/cupertino.dart' show debugPrint;
import 'package:second_rise/data/data.dart'
    hide Session, SessionEvent, SessionReview, SessionWithStages;
import 'package:second_rise/data/models/segment_with_details.dart';
import 'package:second_rise/domain/domain.dart'
    show
    CommonIngredient,
    MeasurementData,
    MeasurementUnit,
    NoteData,
    SegmentData,
    SegmentType,
    SessionEvent,
    SessionEventType,
    SessionReview,
    Stage,
    TimerData;
import 'package:second_rise/domain/models/session/segment_data.dart'
    show LoggedIngredient;
import 'package:second_rise/domain/models/session/session.dart' show Session;
import 'package:second_rise/domain/models/session/session_with_stages.dart'
    show SessionWithStages;

class SessionRepository {
  SessionRepository({
    required Database database,
  }) : _database = database;

  final Database _database;

  // Structure only - feeds SessionBloc
  Stream<SessionWithStages> watchSessionStructure(String id) =>
      _database.watchSessionStructure(id: id).map((o) {
        final stages = <int, Stage>{};

        for (final stage in o.sessionStages) {
          stages[stage.order] = Stage(
            id: stage.id,
            label: stage.label,
            completedAt: stage.completedAt,
            durations: stage.durations,
          );
        }

        return SessionWithStages(
          id: o.id,
          label: o.label,
          stages: stages,
        );
      });

  Stream<List<SegmentData>> watchSegmentsForStage(String stageId) =>
      _database
          .watchSegmentsForStage(stageId: stageId)
          .map(
            (segments) =>
            segments
                .map(
                  (s) =>
                  _mapSegment(
                    segmentId: s.segmentId,
                    stageId: stageId,
                    type: s.type,
                    label: s.label,
                    value: s.value,
                    measurementUnit: s.unit,
                    ingredient: s.ingredient,
                  ),
            )
                .toList(),
      );

  Stream<List<SessionEvent>> watchSessionEvents({required String sessionId}) =>
      _database
          .watchSessionEvents(sessionId: sessionId)
          .map(
            (events) =>
            events
                .map(
                  (event) =>
                  SessionEvent(
                    id: event.id,
                    stageId: event.stageId,
                    sessionId: event.session,
                    timestamp: event.timestamp,
                    type: event.type,
                    metadata:
                    jsonDecode(event.metadata) as Map<String, dynamic>,
                  ),
            )
                .toList(),
      );

  Future<SessionReview?> getSessionReview({required String sessionId}) =>
      _database.managers.sessionReviews
          .filter((f) => f.session.id.equals(sessionId))
          .map(
            (record) =>
            SessionReview(
              createdAt: record.createdAt,
              updatedAt: record.updatedAt,
              overallRating: record.overallRating,
              aspectRating: jsonDecode(record.aspectRating) as Map<String, int>,
              tags: jsonDecode(record.tags) as List<String>,
              notes: record.notes,
            ),
      )
          .getSingleOrNull();

  // TODO: Finish implementation of review create
  // Future createSessionReview(
  //     {required String sessionId, required SessionReview sessionReview,}) =>
  //     _database.transaction(() async {
  //       await _database.managers.sessionEvents.create((f) => f(session: sessionId, type: SessionEventType.sessionReviewUpdated, metadata: jsonEncode(
  //           {'sessionId': Value(sessionId)})));
  //     });

  Future<int> deleteSegment({required int segmentId, String? eventMeta}) =>
      _database.transaction(() async {
        if (eventMeta != null) {
          final segment = await _database.managers.segments
              .filter((f) => f.id.equals(segmentId))
              .getSingle();

          final sessionId =
              (await _database.managers.sessionStages
                  .filter((f) => f.id.equals(segment.stage))
                  .getSingle())
                  .session;
          await _database.managers.sessionEvents.create(
                (f) =>
                f(
                  session: sessionId,
                  stageId: Value(segment.stage),
                  type: SessionEventType.segmentDeleted,
                  metadata: Value(jsonEncode(eventMeta)),
                ),
          );
        }

        return _database.managers.segments
            .filter((f) => f.id.equals(segmentId))
            .delete();
      });

  Future<void> timerEvent({
    required int segmentId,
    required SessionEventType type,
  }) async {
    final segment = await _database.getSegmentWithDetails(segmentId);
    final ssIds = await _database.getParentIdentifiersForSegment(segmentId);
    String? label;
    Duration? duration;

    switch (segment) {
      case MeasurementSegment():
        throw ArgumentError('Segment must be a timer');
      case TimerSegment():
        final durationParts = segment.timer.value.split(':');

        label = segment.timer.label;
        duration = Duration(
          minutes: int.tryParse(durationParts[0]) ?? 0,
          seconds: int.tryParse(durationParts[1]) ?? 0,
        );
      case NoteSegment():
        throw ArgumentError('Segment must be a timer');
    }

    await _database.managers.sessionEvents.create(
          (f) =>
          f(
            session: ssIds.$2,
            stageId: Value(ssIds.$1),
            metadata: Value(
              jsonEncode({
                'label': label,
                'duration': duration!.inSeconds.toString(),
              }),
            ),
            type: type,
          ),
    );
  }

  Future<int> insertOrReplaceSegment({
    required String stageId,
    required SegmentData data,
  }) =>
      _database.transaction(() async {
        final segmentId = data.segmentId;
        final sessionId =
            (await _database.managers.sessionStages
                .filter((f) => f.id.equals(stageId))
                .getSingle())
                .session;

        if (segmentId != null) {
          await _database.managers.segments
              .filter((f) => f.id.equals(segmentId))
              .delete();
        }

        final count = await _database.managers.segments
            .filter((f) => f.stage.id.equals(stageId))
            .count();

        final sid = await _database.managers.segments.create(
              (f) =>
              f(
                sortOrder: count + 1,
                stage: stageId,
              ),
        );

        switch (data) {
          case MeasurementData(
              :final label,
              :final value,
              :final measurementUnit,
              :final loggedIngredient,
          ):
            await _database.managers.measurementDetails.create(
              mode: InsertMode.insertOrReplace,
                  (f) =>
                  f(
                    label: label,
                    value: value,
                    measurementType: measurementUnit,
                    ingredientType: Value(loggedIngredient?.value),
                    segment: sid,
                  ),
            );
            if (data.segmentId == null) {
              debugPrint('[Session Events] measurement created');

              await _database.managers.sessionEvents.create(
                    (f) =>
                    f(
                      session: sessionId,
                      stageId: Value(stageId),
                      type: SessionEventType.measurementAdded,
                      metadata: Value(
                        jsonEncode({
                          'label': label,
                          'value': value,
                          'unit': measurementUnit.symbol,
                        }),
                      ),
                    ),
              );
            }

          case TimerData(:final label, :final duration):
            await _database.managers.timerDetails.create(
              mode: InsertMode.insertOrReplace,
                  (f) =>
                  f(
                    label: label,
                    value: duration.toString(),
                    segment: sid,
                  ),
            );

            if (data.segmentId == null) {
              await _database.managers.sessionEvents.create(
                    (f) =>
                    f(
                      session: sessionId,
                      stageId: Value(stageId),
                      type: SessionEventType.timerAdded,
                      metadata: Value(
                        jsonEncode({
                          'label': label,
                          'duration_seconds': duration.inSeconds,
                        }),
                      ),
                    ),
              );
            }

          case NoteData(:final label, :final value):
            await _database.managers.noteDetails.create(
              mode: InsertMode.insertOrReplace,
                  (f) =>
                  f(
                    label: label,
                    value: value,
                    segment: sid,
                  ),
            );

            if (data.segmentId == null) {
              await _database.managers.sessionEvents.create(
                    (f) =>
                    f(
                      session: sessionId,
                      stageId: Value(stageId),
                      type: SessionEventType.noteAdded,
                      metadata: Value(
                        jsonEncode({
                          'label': label,
                          'value': value,
                        }),
                      ),
                    ),
              );
            }
        }

        return sid;
      });

  Stream<List<Session>> watchSessions() =>
      _database.watchActiveSessions().map(
            (o) => o.map((p) => Session(id: p.id, label: p.label)).toList(),
      );

  Future<int> completeStage(String stageId) =>
      _database.transaction(() async {
        final stage = await _database.managers.sessionStages
            .filter((f) => f.id.equals(stageId))
            .getSingle();
        final sessionId = stage.session;
        await _database.managers.sessionEvents.create(
              (f) =>
              f(
                session: sessionId,
                stageId: Value(stageId),
                type: SessionEventType.sessionCompleted,
                metadata: Value(jsonEncode({'label': stage.label})),
              ),
        );

        return _database.markStageRecordComplete(id: stageId);
      });

  Future<int> rollbackToPreviousStageForSession(String sessionId) =>
      _database.rollbackToPreviousStageForSession(sessionId: sessionId);

  SegmentData _mapSegment({
    required int segmentId,
    required String stageId,
    required String label,
    required SegmentType type,
    required String value,
    CommonIngredient? ingredient,
    MeasurementUnit? measurementUnit,
  }) {
    switch (type) {
      case SegmentType.measurement:
        return SegmentData.measurement(
          segmentId: segmentId,
          stageId: stageId,
          label: label,
          value: value,
          loggedIngredient: ingredient != null
              ? LoggedIngredient(ingredient)
              : null,
          measurementUnit: measurementUnit!,
        );
      case SegmentType.timer:
        final durationParts = value.split(':');

        return SegmentData.timer(
          segmentId: segmentId,
          stageId: stageId,
          label: label,
          duration: Duration(
            hours: int.tryParse(durationParts[0]) ?? 0,
            minutes: int.tryParse(durationParts[1]) ?? 0,
          ),
        );
      case SegmentType.note:
        return SegmentData.note(
          segmentId: segmentId,
          stageId: stageId,
          label: label,
          value: value,
        );
    }
  }
}
