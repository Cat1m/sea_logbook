import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:sea_logbook/src/app/di.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  getIt.init();
}
