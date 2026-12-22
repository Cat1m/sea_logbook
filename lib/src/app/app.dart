import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sea_logbook/src/app/router.dart';
import 'package:sea_logbook/src/core/l10n/gen/app_localizations.dart';
import 'package:sea_logbook/src/core/theme/app_theme.dart';

class SeaLogbookApp extends StatefulWidget {
  const SeaLogbookApp({super.key, this.locale});

  final Locale? locale;

  @override
  State<SeaLogbookApp> createState() => _SeaLogbookAppState();
}

class _SeaLogbookAppState extends State<SeaLogbookApp> {
  // Tạo một lần: router dựng lại theo mỗi build sẽ mất ngăn xếp màn hình.
  late final GoRouter _router = createRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        locale: widget.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppTheme.day(),
        darkTheme: AppTheme.night(),
        themeMode: ThemeMode.light,
        routerConfig: _router,
      );
}
