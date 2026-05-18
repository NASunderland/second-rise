part of 'note_form_cubit.dart';

@freezed
abstract class NoteFormState with _$NoteFormState {
  const factory NoteFormState({
    @Default('') String label,
    @Default('') String value,
    int? segmentId,
    @Default(false) bool isSubmitting,
    @Default(false) bool isSubmitted,
    String? error,
  }) = _NoteFormState;
}
