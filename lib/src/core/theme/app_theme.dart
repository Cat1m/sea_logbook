import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const double minTapTarget = 64;
  static const double bodySize = 18;

  static ThemeData day() => _build(
    const ColorScheme.highContrastLight(primary: Color(0xFF00345C)),
    background: Colors.white,
    foreground: Colors.black,
  );

  static ThemeData night() => _build(
    const ColorScheme.highContrastDark(primary: Color(0xFF8CC8FF)),
    background: Colors.black,
    foreground: const Color(0xFFE6E6E6),
  );

  static ThemeData _build(
    ColorScheme scheme, {
    required Color background,
    required Color foreground,
  }) {
    const button = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size.square(minTapTarget)),
      textStyle: WidgetStatePropertyAll(
        TextStyle(fontSize: bodySize, fontWeight: FontWeight.w700),
      ),
    );
    final base = ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
    );
    final text = base.textTheme.apply(
      bodyColor: foreground,
      displayColor: foreground,
    );
    return base.copyWith(
      textTheme: text.copyWith(
        bodyLarge: text.bodyLarge!.copyWith(fontSize: bodySize + 2),
        bodyMedium: text.bodyMedium!.copyWith(fontSize: bodySize),
      ),
      appBarTheme: const AppBarTheme(
        toolbarHeight: minTapTarget + 8,
        leadingWidth: minTapTarget + 8,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        sizeConstraints: BoxConstraints.tightFor(
          width: minTapTarget,
          height: minTapTarget,
        ),
      ),
      elevatedButtonTheme: const ElevatedButtonThemeData(style: button),
      // SegmentedButton bỏ qua minimumSize, chỉ cao thêm được bằng padding.
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: button.copyWith(
          padding: const WidgetStatePropertyAll(EdgeInsets.all(24)),
        ),
      ),
      filledButtonTheme: const FilledButtonThemeData(style: button),
      outlinedButtonTheme: const OutlinedButtonThemeData(style: button),
      textButtonTheme: const TextButtonThemeData(style: button),
      iconButtonTheme: const IconButtonThemeData(style: button),
    );
  }
}
