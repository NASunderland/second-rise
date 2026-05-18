import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:second_rise/domain/models/session/session_event.dart';
part 'timeline_state.freezed.dart';

@freezed
sealed class TimelineState with _$TimelineState {
  factory TimelineState.loading() = TimelineLoading;
  factory TimelineState.loaded({List<SessionEvent>? events}) = TimelineLoaded;
}
