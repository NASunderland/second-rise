import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:second_rise/data/repositories/session_repository.dart'
    show SessionRepository;
import 'package:second_rise/features/dashboard/dashboard.dart';
import 'package:second_rise/features/session/session.dart';

class Routes {
  // GoRouter configuration
  static GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => BlocProvider(
          create: (context) => DashboardBloc(
            context.read<SessionRepository>(),
          )..add(const DashboardEvent.started()),
          child: const DashboardView(),
        ),
      ),
      GoRoute(
        path: '/session/:id',
        builder: (context, state) => BlocProvider(
          create: (_) => SessionBloc(
            context.read<SessionRepository>(),
          )..add(SessionEvent.watchSession(state.pathParameters['id']!)),
          child: const SessionDashboardView(),
        ),
      ),
    ],
  );
}
