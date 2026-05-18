part of 'timer_form_cubit.dart';

@freezed
abstract class TimerFormState with _$TimerFormState {
  const factory TimerFormState({
    @Default('') String label,
    @Default(Duration.zero) Duration duration,
    int? segmentId,
    @Default(false) bool isSubmitting,
    @Default(false) bool isSubmitted,
    @Default(false) bool isRunning,
    String? error,
  }) = _TimerFormState;
}
