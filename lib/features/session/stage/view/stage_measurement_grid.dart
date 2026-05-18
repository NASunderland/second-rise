import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_rise/domain/enums/ingredient_type.dart';
import 'package:second_rise/domain/models/session/segment_data.dart';
import 'package:second_rise/features/session/stage/bloc/stage_bloc.dart';
import 'package:second_rise/theme/spacing.dart';

class StageMeasurementsGrid extends StatelessWidget {
  const StageMeasurementsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<StageBloc, StageState, List<MeasurementData>>(
      selector: (state) => state.measurements,
      builder: (context, measurements) {
        if (measurements.isEmpty) return const SizedBox.shrink();
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 2,
            crossAxisSpacing: Spacing.kExtraTightSpacing,
            mainAxisSpacing: Spacing.kExtraTightSpacing,
          ),
          itemCount: measurements.length,
          itemBuilder: (context, index) {
            final segment = measurements[index];
            return _MeasurementCell(segment: segment);
          },
        );
      },
    );
  }
}

class _MeasurementCell extends StatelessWidget {
  const _MeasurementCell({required this.segment});

  final MeasurementData segment;

  @override
  Widget build(BuildContext context) {
    return Card.filled(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.read<StageBloc>().add(
          StageEvent.segmentSelected(segment),
        ),
        onLongPress: () => context.read<StageBloc>().add(
          StageEvent.segmentDeleted(segment.segmentId!),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.kTightSpacing,
            vertical: Spacing.kTightSpacing,
          ),
          child: Row(
            children: [
              Text(
                segment.loggedIngredient?.value.emoji ??
                    segment.loggedIngredient?.value.category.emoji ??
                    '⚖️',
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(width: Spacing.kTightSpacing),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      segment.label,
                      style: Theme.of(context).textTheme.labelMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '${segment.value}${segment.measurementUnit.symbol}',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
