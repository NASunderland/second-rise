part of 'timer_bloc.dart';

@freezed
sealed class TimerState with _$TimerState {
  const factory TimerState.initial({required TimerData data}) = TimerInitial;

  const factory TimerState.runPause({required Duration data}) = TimerRunPause;

  const factory TimerState.runInProgress({required Duration duration}) =
      TimerRunInProgress;

  const factory TimerState.runComplete() = TimerRunComplete;

  const factory TimerState.removed() = TimerRemoved;

  @override
  String toString() => switch (this) {
    TimerInitial() => throw UnimplementedError(),
    TimerRunPause() => throw UnimplementedError(),
    TimerRunInProgress() => throw UnimplementedError(),
    TimerRunComplete() => throw UnimplementedError(),
    TimerRemoved() => throw UnimplementedError(),
  };
}
