part of 'stage_bloc.dart';

@freezed
sealed class StageState with _$StageState {
  const StageState._();

  const factory StageState.loading() = _Loading;

  const factory StageState.loaded({
    required List<SegmentData> segments,
    SelectedSegment? selected,
  }) = StageStateLoaded;

  const factory StageState.error(String message) = _Error;

  List<MeasurementData> get measurements => maybeWhen(
    loaded: (segments, _) => segments.whereType<MeasurementData>().toList(),
    orElse: () => [],
  );

  List<TimerData> get timers => maybeWhen(
    loaded: (segments, _) => segments.whereType<TimerData>().toList(),
    orElse: () => [],
  );
}

class SelectedSegment {
  const SelectedSegment(this.value);

  final SegmentData value;
}
