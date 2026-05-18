part of 'timer_bloc.dart';

@freezed
abstract class TimerEvent with _$TimerEvent {
  const factory TimerEvent.started() = _TimerStarted;
  const factory TimerEvent.paused() = _TimerPaused;
  const factory TimerEvent.resumed() = _TimerResumed;
  const factory TimerEvent.reset() = _TimerReset;
  const factory TimerEvent.removed() = _TimerRemoved;
  const factory TimerEvent.ticked({required int duration}) = _TimerTicked;
}
