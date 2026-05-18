part of 'stage_bloc.dart';

// Events
@Freezed(copyWith: false)
sealed class StageEvent with _$StageEvent {
  const StageEvent._();

  const factory StageEvent.started() = _Started;

  const factory StageEvent.segmentSelected(SegmentData segment) =
      _SegmentSelected;

  const factory StageEvent.selectionCleared() = _SelectionCleared;

  const factory StageEvent.segmentDeleted(int segmentId) =
      _SegmentDeleted;
}
