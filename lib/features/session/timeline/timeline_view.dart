import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_rise/features/session/timeline/cubit/timeline_cubit.dart';
import 'package:second_rise/features/session/timeline/cubit/timeline_state.dart';

class TimelineView extends StatelessWidget {
  const TimelineView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimelineCubit, TimelineState>(
      builder: (context, state) {
        return CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: switch (state) {
                  TimelineLoading() => [const CircularProgressIndicator()],
                  TimelineLoaded(:final events) =>
                    events!.isNotEmpty
                        ? events
                              .expand(
                                (event) => [
                                  Align(
                                    child: Text(
                                      event.description,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium,
                                    ),
                                  ),
                                  const Icon(Icons.circle, size: 21),
                                ],
                              )
                              .toList()
                    .sublist(0, events.length*2-1)
                        : [const SizedBox.shrink()],
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
