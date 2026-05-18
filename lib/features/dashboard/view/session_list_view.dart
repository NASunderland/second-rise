import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:second_rise/features/dashboard/bloc/dashboard_bloc.dart';
import 'package:second_rise/theme/spacing.dart';

class SessionListView extends StatelessWidget {
  const SessionListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        spacing: Spacing.kSectionSpacing,
        children: [
          Text('Sessions', style: Theme.of(context).textTheme.titleLarge),
          Expanded(
            child: BlocBuilder<DashboardBloc, DashboardState>(
              builder: (context, state) {
                return state.when(
                  loaded: (sessions) => ListView.separated(
                    itemCount: sessions.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) => Card(
                      child: ListTile(
                        title: Text(sessions[index].label),
                        onTap: () => context.go('/session/${sessions[index].id}'),
                      ),
                    ),
                  ),
                  error: Text.new,
                  loading: CircularProgressIndicator.new,
                  initial: SizedBox.new,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
