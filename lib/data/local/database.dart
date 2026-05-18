import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/cupertino.dart' show debugPrint;
import 'package:path_provider/path_provider.dart';
import 'package:second_rise/data/local/duration_set_convertor.dart';
import 'package:second_rise/data/local/enum_converter.dart';
import 'package:second_rise/data/local/enum_set_converter.dart';
import 'package:second_rise/data/models/segment_with_details.dart';
import 'package:second_rise/domain/enums/ingredient_type.dart'
    show CommonIngredient;
import 'package:second_rise/domain/enums/measurement_type.dart'
    show MeasurementUnit;
import 'package:second_rise/domain/enums/segment_type.dart' show SegmentType;
import 'package:second_rise/domain/models/session/session_event.dart';
import 'package:uuid/uuid.dart';

part 'database.g.dart';

mixin TableMetaMixin on Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();

  TextColumn get label => text()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().nullable()();

  DateTimeColumn get completedAt => dateTime().nullable()();
}

class Templates extends Table with TableMetaMixin {
  BoolColumn get supportsTimers => boolean()();

  TextColumn get ingredientsJson =>
      text().map(const EnumSetConverter(CommonIngredient.values)).nullable()();

  TextColumn get measurementsJson =>
      text().map(const EnumSetConverter(MeasurementUnit.values)).nullable()();

  TextColumn get reviewTags => text().withDefault(const Constant('[]'))();

  TextColumn get ratingCategories => text().withDefault(const Constant('{}'))();

  @override
  Set<Column<Object>>? get primaryKey => {id};
}

class TemplateStages extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();

  TextColumn get label => text()();

  TextColumn get timerDurations =>
      text().map(const DurationSetConverter()).nullable()();

  TextColumn get template => text().references(Templates, #id)();

  IntColumn get order => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class Sessions extends Table with TableMetaMixin {
  TextColumn get template => text().references(Templates, #id)();

  @override
  Set<Column<Object>>? get primaryKey => {id};

  @override
  List<Set<Column<Object>>>? get uniqueKeys => [
    {id, template},
  ];
}

class SessionStages extends Table with TableMetaMixin {
  TextColumn get session =>
      text().references(Sessions, #id, onDelete: KeyAction.cascade)();

  TextColumn get templateStage =>
      text().references(TemplateStages, #id, onDelete: KeyAction.cascade)();

  IntColumn get order => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column<Object>>>? get uniqueKeys => [
    {id, session},
    {id, templateStage},
  ];
}

class Segments extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get sortOrder => integer()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().nullable()();

  DateTimeColumn get completedAt => dateTime().nullable()();

  TextColumn get stage =>
      text().references(SessionStages, #id, onDelete: KeyAction.cascade)();
}

class MeasurementDetails extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();

  TextColumn get value => text()();

  TextColumn get label => text()();

  TextColumn get ingredientType => textEnum<CommonIngredient>().nullable()();

  TextColumn get measurementType => textEnum<MeasurementUnit>()();

  TextColumn get segmentType => textEnum<SegmentType>().clientDefault(
    () => SegmentType.measurement.name,
  )();

  IntColumn get segment =>
      integer().references(Segments, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column<Object>>? get primaryKey => {id};
}

class TimerDetails extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();

  TextColumn get value => text()();

  TextColumn get label => text()();

  TextColumn get segmentType =>
      textEnum<SegmentType>().clientDefault(() => SegmentType.timer.name)();

  IntColumn get segment =>
      integer().references(Segments, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column<Object>>? get primaryKey => {id};
}

class NoteDetails extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();

  TextColumn get value => text()();

  TextColumn get label => text()();

  TextColumn get segmentType =>
      textEnum<SegmentType>().clientDefault(() => SegmentType.note.name)();

  IntColumn get segment =>
      integer().references(Segments, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column<Object>>? get primaryKey => {id};
}

class SessionReviews extends Table with TableMetaMixin {
  IntColumn get overallRating => integer()();

  TextColumn get aspectRating => text().withDefault(const Constant('{}'))();

  TextColumn get tags => text()();

  TextColumn get notes => text().nullable()();

  TextColumn get session =>
      text().references(Sessions, #id, onDelete: KeyAction.cascade).unique()();

  @override
  Set<Column<Object>>? get primaryKey => {id};
}

//
// @TableIndex(
//   name: 'session_events_by_session',
//   columns: {#session, #timestamp},
// )
// @TableIndex(name: 'session_events_by_stage', columns: {#id, #timestamp})
class SessionEvents extends Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();

  TextColumn get session =>
      text().references(Sessions, #id, onDelete: KeyAction.cascade)();

  TextColumn get stageId => text().nullable()();

  DateTimeColumn get timestamp => dateTime().clientDefault(DateTime.now)();

  TextColumn get type => text().map(
    const EnumConverter(SessionEventType.values),
  )();

  TextColumn get metadata => text().withDefault(const Constant('{}'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    Templates,
    TemplateStages,
    Sessions,
    SessionStages,
    Segments,
    MeasurementDetails,
    TimerDetails,
    NoteDetails,
    SessionReviews,
    SessionEvents,
  ],
)
class Database extends _$Database {
  Database([QueryExecutor? executor]) : super(executor ?? _openConnection()) {
    _seedData();
  }

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, n, b) async {
      await m.createAll();
      await _seedData();
    },
  );

  Stream<List<SessionEvent>> watchSessionEvents({required String sessionId}) {
    debugPrint('[Session Events] Watch on session events requested');
    final query = select(sessionEvents)
      ..where((e) => e.session.equals(sessionId))
      ..orderBy([(e) => OrderingTerm.desc(e.timestamp)]);

    return query.watch();
  }
  Stream<List<Session>> watchActiveSessions() {
    final query =
        select(sessions).join([
            innerJoin(
              sessionStages,
              sessionStages.session.equalsExp(sessions.id),
              useColumns: false,
            ),
          ])
          ..where(sessions.completedAt.isNull())
          ..orderBy([OrderingTerm.desc(sessions.createdAt)]);

    return query.watch().map(
      (rows) => rows.map((r) => r.readTable(sessions)).toSet().toList(),
    );
  }

  Stream<SessionWithStages> watchSessionStructure({required String id}) {
    final query =
        select(sessions).join([
            innerJoin(
              sessionStages,
              sessionStages.session.equalsExp(sessions.id),
            ),
            innerJoin(
              templateStages,
              templateStages.id.equalsExp(sessionStages.templateStage),
            ),
          ])
          ..where(sessions.id.equals(id))
          ..orderBy([OrderingTerm.asc(sessionStages.order)]);

    return query.watch().map((rows) {
      final session = rows.first.readTable(sessions);

      final stages = rows.map((r) {
        final stage = r.readTable(sessionStages);
        final template = r.readTable(templateStages);

        return StageWithSegments(
          id: stage.id,
          order: stage.order,
          label: stage.label,
          createdAt: stage.createdAt,
          updatedAt: stage.updatedAt,
          completedAt: stage.completedAt,
          durations: template.timerDurations?.toList(),
        );
      }).toList();

      return SessionWithStages(
        id: session.id,
        label: session.label,
        createdAt: session.createdAt,
        updatedAt: session.updatedAt,
        completedAt: session.completedAt,
        sessionStages: stages,
      );
    });
  }

  Stream<List<SegmentWithData>> watchSegmentsForStage({
    required String stageId,
  }) {
    final segmentLabelExpr = coalesce([
      measurementDetails.label,
      timerDetails.label,
      noteDetails.label,
    ]);

    final segmentValueExpr = coalesce([
      measurementDetails.value,
      timerDetails.value,
      noteDetails.value,
    ]);

    final segmentTypeExpr = coalesce([
      measurementDetails.segmentType,
      timerDetails.segmentType,
      noteDetails.segmentType,
    ]);

    final query =
        select(segments).join([
            leftOuterJoin(
              measurementDetails,
              measurementDetails.segment.equalsExp(segments.id),
            ),
            leftOuterJoin(
              timerDetails,
              timerDetails.segment.equalsExp(segments.id),
            ),
            leftOuterJoin(
              noteDetails,
              noteDetails.segment.equalsExp(segments.id),
            ),
          ])
          ..addColumns([
            segmentLabelExpr,
            segmentValueExpr,
            segmentTypeExpr,
            measurementDetails.ingredientType,
            measurementDetails.measurementType,
          ])
          ..where(segments.stage.equals(stageId));

    return query.watch().map(
      (rows) => rows.map((row) {
        final segment = row.readTable(segments);
        return SegmentWithData(
          segmentId: segment.id,
          label: row.read(segmentLabelExpr)!,
          type: SegmentType.values.byName(row.read(segmentTypeExpr)!),
          value: row.read(segmentValueExpr)!,
          ingredient: row.read(measurementDetails.ingredientType) != null
              ? CommonIngredient.values.byName(
                  row.read(measurementDetails.ingredientType)!,
                )
              : null,
          unit: row.read(measurementDetails.measurementType) != null
              ? MeasurementUnit.values.byName(
                  row.read(measurementDetails.measurementType)!,
                )
              : null,
        );
      }).toList(),
    );
  }

  Future<SegmentWithDetails> getSegmentWithDetails(int segmentId) async {
    final query = select(segments).join([
      leftOuterJoin(
        measurementDetails,
        measurementDetails.segment.equalsExp(segments.id),
      ),
      leftOuterJoin(timerDetails, timerDetails.segment.equalsExp(segments.id)),
      leftOuterJoin(noteDetails, noteDetails.segment.equalsExp(segments.id)),
    ])..where(segments.id.equals(segmentId));

    final row = await query.getSingle();

    final measurement = row.readTableOrNull(measurementDetails);
    final timer = row.readTableOrNull(timerDetails);
    final note = row.readTableOrNull(noteDetails);

    if (measurement != null) return SegmentWithDetails.measurement(measurement);
    if (timer != null) return SegmentWithDetails.timer(timer);
    if (note != null) return SegmentWithDetails.note(note);

    throw StateError('Segment $segmentId has no detail record');
  }

  Future<int> markStageRecordComplete({required String id}) {
    return (update(sessionStages)..where((o) => o.id.equals(id))).write(
      SessionStagesCompanion(completedAt: Value(DateTime.now())),
    );
  }

  Future<int> rollbackToPreviousStageForSession({
    required String sessionId,
  }) async {
    // 1. Find the most recently completed stage for this session
    final stage =
        await (select(sessionStages)
              ..where(
                (s) => s.session.equals(sessionId) & s.completedAt.isNotNull(),
              )
              ..orderBy([(s) => OrderingTerm.desc(s.completedAt)])
              ..limit(1))
            .getSingleOrNull();

    if (stage == null) return 0;

    // 2. Null out completedAt on that specific row by PK
    return (update(sessionStages)..where((s) => s.id.equals(stage.id))).write(
      const SessionStagesCompanion(completedAt: Value(null)),
    );
  }

  Future<(String stageId, String sessionId)> getParentIdentifiersForSegment(
    int segmentId,
  ) async {
    final query =
        select(
            segments,
          ).join([
            innerJoin(
              sessionStages,
              sessionStages.id.equalsExp(segments.stage),
            ),
          ])
          ..where(segments.id.equals(segmentId));

    final segment = await query.getSingle();
    final stage = segment.readTable(sessionStages);

    return (stage.id, stage.session);
  }

  Future<void> _seedData() async {
    final templateId = const Uuid().v4();
    await batch((b) async {
      b.insertAll(templates, [
        TemplatesCompanion.insert(
          id: Value(templateId),
          label: 'sourdough',
          supportsTimers: true,
          ingredientsJson: const Value({CommonIngredient.breadFlour}),
          measurementsJson: const Value({MeasurementUnit.grams}),
        ),
      ]);

      final templateStageAutolyseId = const Uuid().v4();
      final templateStageMixId = const Uuid().v4();
      final templateStageProofId = const Uuid().v4();
      final templateStageBakeId = const Uuid().v4();
      b.insertAll(templateStages, [
        TemplateStagesCompanion.insert(
          id: Value(templateStageAutolyseId),
          label: 'autolyse',
          template: templateId,
          order: 0,
        ),
        TemplateStagesCompanion.insert(
          id: Value(templateStageMixId),
          label: 'mix',
          template: templateId,
          order: 1,
        ),
        TemplateStagesCompanion.insert(
          id: Value(templateStageProofId),
          label: 'proof',
          template: templateId,
          order: 2,
        ),
        TemplateStagesCompanion.insert(
          id: Value(templateStageBakeId),
          label: 'bake',
          template: templateId,
          order: 3,
        ),
      ]);

      final sessionId = const Uuid().v4();
      b.insertAll(sessions, [
        SessionsCompanion.insert(
          id: Value(sessionId),
          label: 'A test session!',
          template: templateId,
        ),
      ]);

      final sessionStageAutolyseId = const Uuid().v4();
      final sessionStageMixId = const Uuid().v4();
      final sessionStageProofId = const Uuid().v4();
      final sessionStageBakeId = const Uuid().v4();
      b.insertAll(sessionStages, [
        SessionStagesCompanion.insert(
          id: Value(sessionStageAutolyseId),
          order: const Value(0),
          label: 'autolyse',
          session: sessionId,
          templateStage: templateStageAutolyseId,
        ),
        SessionStagesCompanion.insert(
          id: Value(sessionStageMixId),
          order: const Value(1),
          label: 'mix',
          session: sessionId,
          templateStage: templateStageMixId,
        ),
        SessionStagesCompanion.insert(
          id: Value(sessionStageProofId),
          order: const Value(2),
          label: 'proof',
          session: sessionId,
          templateStage: templateStageProofId,
        ),
        SessionStagesCompanion.insert(
          id: Value(sessionStageBakeId),
          order: const Value(3),
          label: 'bake',
          session: sessionId,
          templateStage: templateStageBakeId,
        ),
      ]);
      final stageSegmentMeasurementId = await into(segments).insert(
        SegmentsCompanion.insert(
          sortOrder: 0,
          stage: sessionStageAutolyseId,
        ),
      );

      b.insertAll(measurementDetails, [
        MeasurementDetailsCompanion.insert(
          value: '500',
          label: 'Flour - Bread',
          segmentType: const Value(SegmentType.measurement),
          measurementType: MeasurementUnit.grams,
          ingredientType: const Value(CommonIngredient.breadFlour),
          segment: stageSegmentMeasurementId,
        ),
      ]);
    });
  }

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'database',
      native: const DriftNativeOptions(
        // By default, `driftDatabase` from `package:drift_flutter` stores the
        // database files in `getApplicationDocumentsDirectory()`.
        databaseDirectory: getApplicationSupportDirectory,
      ),
      // If you need web support, see https://drift.simonbinder.eu/platforms/web/
    );
  }
}

class SessionWithStages {
  SessionWithStages({
    required this.id,
    required this.label,
    required this.createdAt,
    required this.updatedAt,
    required this.completedAt,
    required this.sessionStages,
  });

  final String id;
  final String label;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? completedAt;
  final List<StageWithSegments> sessionStages;
}

class StageWithSegments {
  StageWithSegments({
    required this.id,
    required this.order,
    required this.label,
    required this.createdAt,
    required this.updatedAt,
    required this.completedAt,
    this.durations,
    this.segmentsWithData,
  });

  final String id;
  final int order;
  final String label;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? completedAt;
  final List<Duration>? durations;
  final List<SegmentWithData>? segmentsWithData;
}

class SegmentWithData {
  const SegmentWithData({
    required this.segmentId,
    required this.label,
    required this.type,
    required this.value,
    this.ingredient,
    this.unit,
  });

  final int segmentId;
  final String label;
  final SegmentType type;
  final String value;
  final CommonIngredient? ingredient;
  final MeasurementUnit? unit;
}
