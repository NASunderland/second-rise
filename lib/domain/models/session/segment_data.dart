import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:second_rise/domain/domain.dart';

part 'segment_data.freezed.dart';

@freezed
sealed class SegmentData with _$SegmentData {
  const SegmentData._();

  factory SegmentData.measurement({
    int? segmentId,
    @Default('') String stageId,
    @Default('') String label,
    @Default('') String value,
    @Default(MeasurementUnit.grams) MeasurementUnit measurementUnit,
    LoggedIngredient? loggedIngredient
  }) = MeasurementData;

  factory SegmentData.timer({
    int? segmentId,
    @Default('') String stageId,
    @Default('') String label,
    @Default(Duration.zero) Duration duration,
  }) = TimerData;

  factory SegmentData.note({
    int? segmentId,
    @Default('') String stageId,
    @Default('') String label,
    @Default('') String value,
  }) = NoteData;
}

class LoggedIngredient {
  LoggedIngredient(this.value);
  final CommonIngredient value;
}