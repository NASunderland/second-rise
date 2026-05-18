import 'package:collection/collection.dart' show IterableExtension;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:second_rise/domain/models/session/stage.dart';

part 'session_with_stages.freezed.dart';

@freezed
sealed class SessionWithStages with _$SessionWithStages {
  factory SessionWithStages({
    required String id,
    required String label,
    required Map<int, Stage> stages,
  }) = _SessionWithStages;

  SessionWithStages._();

  int get totalStages => stages.length;

  MapEntry<int, Stage>? get featuredStage {
    final stage = stages.entries.firstWhereOrNull(
      (o) => o.value.completedAt == null,
    );

    if (stage == null) return stages.entries.last;

    return stage;
  }

  double get stageProgressionAsPercentage {
    final stageIndex = featuredStage!.key + 1;
    return stageIndex / totalStages;
  }
}
