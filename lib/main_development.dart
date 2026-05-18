import 'package:flutter/material.dart';
import 'package:second_rise/app/app.dart';
import 'package:second_rise/bootstrap.dart';
import 'package:second_rise/data/local/database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = Database();

  await bootstrap(() => App(database: database,));
}
