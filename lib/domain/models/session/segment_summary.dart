import 'package:freezed_annotation/freezed_annotation.dart';

part 'segment_summary.freezed.dart';

@freezed
sealed class SegmentSummary with _$SegmentSummary {
  factory SegmentSummary({
    required int segmentId,
    required String label,
    required String value,
  }) = _SegmentSummary;
}
