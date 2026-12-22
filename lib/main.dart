import 'package:flutter/material.dart';
import 'package:sea_logbook/src/app/app.dart';
import 'package:sea_logbook/src/app/di.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const SeaLogbookApp());
}
