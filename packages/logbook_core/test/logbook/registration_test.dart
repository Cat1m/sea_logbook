import 'package:logbook_core/logbook_core.dart';
import 'package:test/test.dart';

void main() {
  test('đọc số đăng ký, giữ hoa thường của mã tỉnh', () {
    expect(parseRegistration('QNg-90345-TS'), (
      province: 'QNg',
      number: '90345',
      suffix: 'TS',
    ));
    expect(parseRegistration('ĐNa-00001'), (
      province: 'ĐNa',
      number: '00001',
      suffix: null,
    ));
    expect(parseRegistration('BTh-12345-NTS')?.suffix, 'NTS');
  });

  test('bỏ khoảng trắng đầu cuối', () {
    expect(parseRegistration('  QNg-90345-TS  ')?.number, '90345');
  });

  test('sai định dạng → null', () {
    for (final input in [
      'QNg-9034-TS',
      'QNg-903456-TS',
      '90345',
      'QNg-90345-XX',
      'QNgABC-90345',
      '',
    ]) {
      expect(parseRegistration(input), isNull, reason: input);
    }
  });

  test('mã nhật ký đúng ví dụ chính thức', () {
    expect(
      logbookCode(
        province: 'QNg',
        number: '90345',
        kind: LogbookKind.kt,
        tripNo: 6,
        year: 2025,
      ),
      'QNg-90345-TS-KT-06-25',
    );
    expect(
      logbookCode(
        province: 'ĐNa',
        number: '00001',
        kind: LogbookKind.tm,
        tripNo: 12,
        year: 2105,
      ),
      'ĐNa-00001-TS-TM-12-05',
    );
  });

  test('số chuyến tiếp theo trong năm', () {
    expect(nextTripNo([]), 1);
    expect(nextTripNo([5, 1]), 6);
  });

  test('năm theo giờ địa phương lúc xuất bến', () {
    final utc = DateTime.utc(2026, 12, 31, 18).millisecondsSinceEpoch;

    expect(localYear(utc, 420), 2027);
    expect(localYear(utc, 0), 2026);
  });
}
