import 'package:logbook_core/logbook_core.dart';
import 'package:test/test.dart';

void main() {
  test('khóa sắp xếp, không khoảng trắng, escape chuỗi', () {
    expect(
      canonicalJson({
        'b': 1,
        'a': [true, null, 'Cá "thu"\n'],
      }),
      r'{"a":[true,null,"Cá \"thu\"\n"],"b":1}',
    );
  });

  test('thứ tự chèn khóa khác nhau → cùng chuỗi, kể cả map lồng', () {
    expect(
      canonicalJson({
        'z': {'b': 2, 'a': 1},
        'a': 0,
      }),
      canonicalJson({
        'a': 0,
        'z': {'a': 1, 'b': 2},
      }),
    );
  });

  test('số thực, khóa không phải String và kiểu lạ bị từ chối', () {
    expect(() => canonicalJson({'w': 1.5}), throwsArgumentError);
    expect(() => canonicalJson({1: 'x'}), throwsArgumentError);
    expect(() => canonicalJson([DateTime(2026)]), throwsArgumentError);
  });
}
