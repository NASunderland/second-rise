import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_rise/features/session/session.dart';

class FocusedStageView extends StatefulWidget {
  const FocusedStageView({super.key});

  @override
  State<StatefulWidget> createState() => _FocusedStageViewState();
}

class _FocusedStageViewState extends State<FocusedStageView> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SessionBloc, SessionState>(
      builder: (context, state) {
        return state.when(
          loaded: (session) => Card(
            clipBehavior: Clip.antiAlias,
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                // banner
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.6),
                        Theme.of(context).colorScheme.primaryContainer,
                      ],
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Chip(
                        label: Text(
                          'Stage ${session.featuredStage!.key+1}/${session.totalStages}',
                        ),
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        labelStyle: TextStyle(
                          color: Theme.of(
                            context,
                          ).colorScheme.onPrimaryContainer,
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: 100,
                        child: LinearProgressIndicator(
                          value: session.stageProgressionAsPercentage,
                        ),
                      ),
                    ],
                  ),
                ),

                // body
                ColoredBox(
                  color: Theme.of(context).colorScheme.surface,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          session.label,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Started 2h ago • Last updated 15m ago',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Divider(height: 1),
                OverflowBar(
                  alignment: MainAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconButton(
                          onPressed: session.featuredStage != null
                              ? () => context.read<SessionBloc>().add(
                                  SessionEvent.rollbackStage(
                                    session.featuredStage!.value.id,
                                  ),
                                )
                              : null,
                          icon: Icon(
                            Icons.settings_backup_restore,
                            color: Theme.of(
                              context,
                            ).colorScheme.onPrimaryContainer,
                          ),
                          tooltip: 'Rollback stage',
                        ),
                      ],
                    ),
                    // IconButton(
                    //   onPressed: null,
                    //   icon: Icon(
                    //     Icons.note_add,
                    //     color: Theme.of(
                    //       context,
                    //     ).colorScheme.onPrimaryContainer,
                    //   ),
                    //   tooltip: 'Add note',
                    // ),
                    // IconButton(
                    //   onPressed: () {},
                    //   icon: Icon(
                    //     Icons.timer,
                    //     color: Theme.of(
                    //       context,
                    //     ).colorScheme.onPrimaryContainer,
                    //   ),
                    //   tooltip: 'Add timer',
                    // ),
                    // IconButton(
                    //   onPressed: () {},
                    //   icon: Icon(
                    //     Icons.science,
                    //     color: Theme.of(
                    //       context,
                    //     ).colorScheme.onPrimaryContainer,
                    //   ),
                    //   tooltip: 'Add log',
                    // ),
                    IconButton(
                      onPressed: session.featuredStage != null
                          ? () => context.read<SessionBloc>().add(
                              SessionEvent.completeStage(
                                session.featuredStage!.value.id,
                              ),
                            )
                          : null,
                      icon: Icon(
                        Icons.check_circle,
                        color: Theme.of(
                          context,
                        ).colorScheme.onPrimaryContainer,
                      ),
                      tooltip: 'Complete',
                    ),
                  ],
                ),
              ],
            ),
          ),

          error: Text.new,
          loading: () => const Center(child: CircularProgressIndicator()),
          initial: SizedBox.new,
        );
      },
    );
  }
}
