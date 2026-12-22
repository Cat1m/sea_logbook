import 'package:flutter_test/flutter_test.dart';

import '../../tool/check_arb.dart';

void main() {
  test('khóa có ở vi mà thiếu ở en → 1 lỗi nêu tên khóa và locale', () {
    final errors = checkArb({
      'vi': '{"appTitle": "A", "save": "Lưu"}',
      'en': '{"appTitle": "A"}',
    });
    expect(errors, hasLength(1));
    expect(errors.single, allOf(contains('save'), contains('en')));
  });

  test('khóa @metadata không tính', () {
    expect(
      checkArb({
        'vi': '{"@@locale": "vi", "n": "x", "@n": {"description": "d"}}',
        'en': '{"@@locale": "en", "n": "y"}',
      }),
      isEmpty,
    );
  });

  test('placeholder khác nhau giữa hai bản → 1 lỗi', () {
    final errors = checkArb({
      'vi': '{"hauls": "{count} mẻ"}',
      'en': '{"hauls": "{n} hauls"}',
    });
    expect(errors, hasLength(1));
    expect(errors.single, contains('hauls'));
  });

  test('placeholder trong plural được so, nhánh chữ thì không', () {
    expect(
      checkArb({
        'vi': '{"h": "{count, plural, other{{count} mẻ}}"}',
        'en': '{"h": "{count, plural, one{{count} haul} other{{count} hauls}}"}',
      }),
      isEmpty,
    );
  });

  test('nhánh plural/select chỉ có một từ không bị coi là placeholder', () {
    expect(
      checkArb({
        'vi': '{"h": "{n, plural, =0{trống} other{mẻ}}"}',
        'en': '{"h": "{n, plural, =0{empty} one {haul} other {hauls}}"}',
      }),
      isEmpty,
    );
  });

  test('hai file khớp → rỗng', () {
    expect(
      checkArb({'vi': '{"a": "{x} kg"}', 'en': '{"a": "{x} kg"}'}),
      isEmpty,
    );
  });
}
