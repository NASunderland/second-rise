part of 'measurement_form_cubit.dart';

@freezed
abstract class MeasurementFormState with _$MeasurementFormState {
  const factory MeasurementFormState({
    @Default('') String label,
    @Default('') String value,
    @Default(MeasurementUnit.grams) MeasurementUnit unit,
    CommonIngredient? ingredient,
    int? segmentId,
    @Default(false) bool isSubmitting,
    @Default(false) bool isSubmitted,
    String? error,
  }) = _MeasurementFormState;
}
