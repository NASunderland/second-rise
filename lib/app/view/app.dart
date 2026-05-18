import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_rise/data/data.dart';
import 'package:second_rise/l10n/l10n.dart';
import 'package:second_rise/router/routes.dart';

class App extends StatelessWidget {
  const App({required Database database, super.key}) : _database = database;
  final Database _database;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (_) => SessionRepository(
            database: _database,
          ),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: Routes.router,
        theme: ThemeData(
          brightness: Brightness.dark,
          appBarTheme: AppBarTheme(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          ),
          useMaterial3: true,
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
  }
}
