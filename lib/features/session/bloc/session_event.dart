part of 'session_bloc.dart';

@freezed
abstract class SessionEvent with _$SessionEvent {
  const SessionEvent._();

  const factory SessionEvent.watchSession(String id) = _WatchSession;

  const factory SessionEvent.watchStage(String id) = _WatchStage;

  const factory SessionEvent.completeStage(String id) = _CompleteStage;

  const factory SessionEvent.rollbackStage(String id) = _RollbackStage;
}
