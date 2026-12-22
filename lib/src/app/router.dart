import 'package:go_router/go_router.dart';
import 'package:sea_logbook/src/features/home/home_page.dart';

GoRouter createRouter() => GoRouter(
      routes: [
        GoRoute(path: '/', builder: (context, state) => const HomePage()),
      ],
    );
