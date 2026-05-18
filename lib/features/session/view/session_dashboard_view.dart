import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_rise/data/data.dart';
import 'package:second_rise/data/repositories/session_repository.dart';
import 'package:second_rise/features/session/session.dart';
import 'package:second_rise/features/session/stage/bloc/stage_bloc.dart';
import 'package:second_rise/features/session/stage/segment/measurement/cubit/measurement_form_cubit.dart';
import 'package:second_rise/features/session/stage/segment/note/cubit/note_form_cubit.dart';
import 'package:second_rise/features/session/stage/segment/timer/cubit/timer_form_cubit.dart';
import 'package:second_rise/features/session/timeline/cubit/timeline_cubit.dart';
import 'package:second_rise/features/session/view/session_home_tab.dart';
import 'package:second_rise/features/session/view/session_timeline_tab.dart';
import 'package:second_rise/theme/spacing.dart';

class SessionDashboardView extends StatefulWidget {
  const SessionDashboardView({super.key});

  @override
  State<SessionDashboardView> createState() => _SessionDashboardViewState();
}

class _SessionDashboardViewState extends State<SessionDashboardView> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: Spacing.kScreenPadding,
          child: BlocBuilder<SessionBloc, SessionState>(
            buildWhen: (prev, curr) =>
                prev.mapOrNull(
                  loaded: (s) => s.session.featuredStage?.key,
                ) !=
                curr.mapOrNull(
                  loaded: (s) => s.session.featuredStage?.key,
                ),
            builder: (context, state) =>
                state.when(
                  loaded: (s) {
                    final stageId = s.featuredStage?.value.id;
                    if (stageId == null) {
                      return const SizedBox.shrink();
                    }

                    return MultiBlocProvider(
                      key: ValueKey(stageId),
                      providers: [
                        BlocProvider(
                          create: (_) => StageBloc(
                            repository: context.read<SessionRepository>(),
                            stageId: stageId,
                          ),
                        ),
                        BlocProvider(
                          create: (_) => MeasurementFormCubit(
                            repository: context.read<SessionRepository>(),
                            stageId: stageId,
                          ),
                        ),
                        BlocProvider(
                          create: (_) => NoteFormCubit(
                            repository: context.read<SessionRepository>(),
                            stageId: stageId,
                          ),
                        ),
                        BlocProvider(
                          create: (_) => TimerFormCubit(
                            repository: context.read<SessionRepository>(),
                            stageId: stageId,
                          ),
                        ),
                        BlocProvider(
                          create: (_) => TimelineCubit(
                            sessionId: s.id,
                            repository: context.read<SessionRepository>(),
                          ),
                        ),
                      ],
                      child: <Widget>[
                        const SessionHomeTab(),
                        const SessionTimelineTab(),
                      ][_selectedTab],
                    );
                  },
                  error: Text.new,
                  loading: () => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  initial: SizedBox.new,
                ) ??
                const SizedBox.shrink(),
          ),
        ),
        bottomNavigationBar: NavigationBar(
          onDestinationSelected: (index) => setState(() => _selectedTab = index),
          selectedIndex: _selectedTab,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.list), label: 'Timeline'),
          ],
        ),
      ),
    );
  }
}
