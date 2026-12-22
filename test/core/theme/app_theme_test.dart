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

  for (final (name, theme) in [
    ('day', AppTheme.day()),
    ('night', AppTheme.night()),
  ]) {
    testWidgets('$name: mọi loại nút vẽ ra đều >= 64 dp', (tester) async {
      await tester.pumpWidget(
        MaterialApp(theme: theme, home: const SizedBox()),
      );
      tester
          .state<NavigatorState>(find.byType(Navigator))
          .push(
            MaterialPageRoute<void>(
              builder: (_) => Scaffold(
                appBar: AppBar(
                  actions: [
                    IconButton(onPressed: () {}, icon: const Icon(Icons.add)),
                  ],
                ),
                floatingActionButton: FloatingActionButton(
                  onPressed: () {},
                  child: const Icon(Icons.add),
                ),
                body: Column(
                  children: [
                    FilledButton(onPressed: () {}, child: const Text('a')),
                    ElevatedButton(onPressed: () {}, child: const Text('b')),
                    OutlinedButton(onPressed: () {}, child: const Text('c')),
                    TextButton(onPressed: () {}, child: const Text('d')),
                    SegmentedButton<int>(
                      segments: const [
                        ButtonSegment(value: 1, label: Text('1')),
                        ButtonSegment(value: 2, label: Text('2')),
                      ],
                      selected: const {1},
                      onSelectionChanged: (_) {},
                    ),
                  ],
                ),
              ),
            ),
          );
      await tester.pumpAndSettle();

      for (final type in [
        BackButton,
        IconButton,
        FloatingActionButton,
        FilledButton,
        ElevatedButton,
        OutlinedButton,
        TextButton,
        SegmentedButton<int>,
      ]) {
        for (final element in find.byType(type).evaluate()) {
          final size = (element.renderObject! as RenderBox).size;
          expect(size.width, greaterThanOrEqualTo(64), reason: '$type rộng');
          expect(size.height, greaterThanOrEqualTo(64), reason: '$type cao');
        }
      }
    });
  }
}
