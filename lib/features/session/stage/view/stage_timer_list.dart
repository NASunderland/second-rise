import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_rise/data/data.dart';
import 'package:second_rise/domain/domain.dart';
import 'package:second_rise/features/session/stage/bloc/stage_bloc.dart';
import 'package:second_rise/features/session/stage/timer/bloc/timer_bloc.dart';

class StageTimerList extends StatefulWidget {
  const StageTimerList({super.key});

  @override
  State<StageTimerList> createState() => _StageTimerListState();
}

class _StageTimerListState extends State<StageTimerList> {
  @override
  Widget build(BuildContext context) {
    return BlocSelector<StageBloc, StageState, List<TimerData>>(
      selector: (state) => state.timers,
      builder: (context, timers) {
        if (timers.isEmpty) return const SizedBox.shrink();

        return Card.outlined(
          child: Column(
            children: [
              BlocProvider<TimerBloc>(
                create: (context) => TimerBloc(
                  timerData: timers[0],
                  sessionRepository: context.read<SessionRepository>(),
                ),
                child: BlocBuilder<TimerBloc, TimerState>(
                  builder: (context, state) {
                    String? tStr;
                    switch (state) {
                      case TimerInitial():
                        tStr =
                            '${state.data.duration.inHours.remainder(60)}h:'
                            '${state.data.duration.inMinutes.remainder(60)}m:'
                            '${state.data.duration.inSeconds.remainder(60)}s';
                      case TimerRunPause():
                        tStr =
                            '${state.data.inHours.remainder(60)}h:'
                            '${state.data.inMinutes.remainder(60)}m:'
                            '${state.data.inSeconds.remainder(60)}s';
                      case TimerRunInProgress():
                        tStr =
                            '${state.duration.inHours.remainder(60)}h:'
                            '${state.duration.inMinutes.remainder(60)}m:'
                            '${state.duration.inSeconds.remainder(60)}s';
                      case TimerRunComplete():
                        tStr = 'Timer done.';
                      case TimerRemoved():
                        const SizedBox();
                    }
                    return ListTile(
                      title: Text(tStr ?? ''),
                      trailing: Column(
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () => context.read<TimerBloc>().add(
                                  (state is TimerRunPause)
                                      ? const TimerEvent.resumed()
                                      : const TimerEvent.started(),
                                ),
                                icon: const Icon(Icons.play_arrow),
                              ),
                              IconButton(
                                onPressed: () => context.read<TimerBloc>().add(
                                  const TimerEvent.paused(),
                                ),
                                icon: const Icon(Icons.pause),
                              ),
                              IconButton(
                                onPressed: () => context.read<TimerBloc>().add(
                                  const TimerEvent.reset(),
                                ),
                                icon: const Icon(Icons.settings_backup_restore),
                              ),
                              IconButton(
                                onPressed: () => context.read<TimerBloc>().add(
                                  const TimerEvent.removed(),
                                ),
                                icon: const Icon(Icons.dangerous),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
