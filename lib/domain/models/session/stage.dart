import 'package:freezed_annotation/freezed_annotation.dart';

part 'stage.freezed.dart';

@freezed
sealed class Stage with _$Stage {
  factory Stage({
    required String id,
    required String label,
    DateTime? completedAt,
    List<Duration>? durations,
  }) = _Stage;
}
