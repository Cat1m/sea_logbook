import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sea_logbook/src/core/theme/app_theme.dart';

void expectReadableSizes(ThemeData theme) {
  expect(theme.textTheme.bodyLarge!.fontSize, greaterThanOrEqualTo(18));
  expect(theme.textTheme.bodyMedium!.fontSize, greaterThanOrEqualTo(18));
  for (final style in [
    theme.filledButtonTheme.style,
    theme.outlinedButtonTheme.style,
    theme.textButtonTheme.style,
    theme.iconButtonTheme.style,
  ]) {
    final size = style!.minimumSize!.resolve({})!;
    expect(size.width, greaterThanOrEqualTo(64));
    expect(size.height, greaterThanOrEqualTo(64));
  }
}

void main() {
  test('day: nền trắng, chữ đen, cỡ chữ và nút đủ lớn', () {
    final theme = AppTheme.day();
    expect(theme.scaffoldBackgroundColor, Colors.white);
    expect(theme.textTheme.bodyLarge!.color, Colors.black);
    expect(theme.textTheme.bodyMedium!.color, Colors.black);
    expectReadableSizes(theme);
  });

  test('night: tối, cùng cỡ chữ và cỡ nút', () {
    final theme = AppTheme.night();
    expect(theme.brightness, Brightness.dark);
    expect(theme.scaffoldBackgroundColor.computeLuminance(), lessThan(0.05));
    expectReadableSizes(theme);
  });
}
