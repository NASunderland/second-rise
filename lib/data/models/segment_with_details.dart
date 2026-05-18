import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:second_rise/data/local/database.dart';

part 'segment_with_details.freezed.dart';

@freezed
sealed class SegmentWithDetails with _$SegmentWithDetails {
  const factory SegmentWithDetails.measurement(MeasurementDetail measurement) =
      MeasurementSegment;

  const factory SegmentWithDetails.timer(TimerDetail timer) = TimerSegment;

  const factory SegmentWithDetails.note(NoteDetail note) = NoteSegment;
}
