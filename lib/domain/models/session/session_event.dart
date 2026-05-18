class SessionEvent {
  const SessionEvent({
    required this.id,
    required this.sessionId,
    required this.timestamp,
    required this.type,
    this.stageId,
    this.metadata = const {},
  });

  final String id;
  final String sessionId;
  final String? stageId;
  final DateTime timestamp;
  final SessionEventType type;
  final Map<String, dynamic> metadata;

  String get description {
    return switch (type) {
      SessionEventType.sessionStarted => 'Session started',
      SessionEventType.stageStarted => 'Started ${metadata['stageName']}',
      SessionEventType.stageCompleted => 'Completed ${metadata['stageName']}',
      SessionEventType.timerAdded =>
              () {
            final duration = Duration(
              seconds: metadata['duration_seconds'] as int ?? 0,
            );

            return 'Added timer: ${metadata['label']} '
                '(${duration.inHours.remainder(60)}h '
                '${duration.inMinutes.remainder(60)}m)';
          }(),
      SessionEventType.timerCompleted =>
      'Timer completed: ${metadata['label']}',
      SessionEventType.measurementAdded =>
      'Recorded ${metadata['label']}: '
          '${metadata['value']}${metadata['unit']}',
      SessionEventType.noteAdded => 'Added note: ${metadata['label']}',
      SessionEventType.segmentDeleted =>
      'Removed ${metadata['segmentType']}: ${metadata['label']}',
      SessionEventType.sessionCompleted =>
      'Session completed at ${metadata['sessionCompletedAt']}',
      SessionEventType.timerStarted =>
              () {
            return 'Started timer: ${metadata['label']} (${metadata['duration']})';
          }(),
      SessionEventType.timerPaused => 'Paused timer: ${metadata['label']}',
      SessionEventType
          .sessionReviewUpdated => 'Review updated for session ${metadata['sessionId']}',
    };
  }
}

enum SessionEventType {
  sessionStarted,
  sessionCompleted,
  stageStarted,
  stageCompleted,
  timerAdded,
  timerStarted,
  timerPaused,
  timerCompleted,
  measurementAdded,
  noteAdded,
  segmentDeleted,
  sessionReviewUpdated;

  String get value => name;
}
