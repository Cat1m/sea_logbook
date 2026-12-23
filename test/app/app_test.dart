import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sea_logbook/src/app/app.dart';

void main() {
  testWidgets('locale vi hiện tên app và lưu ý bằng tiếng Việt', (tester) async {
    await tester.pumpWidget(const SeaLogbookApp(locale: Locale('vi')));
    await tester.pumpAndSettle();

    expect(find.text('Nhật ký biển'), findsOneWidget);
    expect(
      find.text('Dự án độc lập, không thuộc cơ quan nhà nước.'),
      findsOneWidget,
    );
  });

  testWidgets('locale en hiện tên app và lưu ý bằng tiếng Anh', (tester) async {
    await tester.pumpWidget(const SeaLogbookApp(locale: Locale('en')));
    await tester.pumpAndSettle();

    expect(find.text('Sea Logbook'), findsOneWidget);
    expect(
      find.text(
        'Independent project, not affiliated with any government agency.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('máy dùng ngôn ngữ khác thì hiện tiếng Anh', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('fr')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(const SeaLogbookApp());
    await tester.pumpAndSettle();

    expect(find.text('Sea Logbook'), findsOneWidget);
  });
}
