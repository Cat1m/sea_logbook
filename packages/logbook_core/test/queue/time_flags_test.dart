import 'package:logbook_core/logbook_core.dart';
import 'package:test/test.dart';

import '../helpers/fakes.dart';

const minute = 60 * 1000;
const day = 24 * 60 * minute;

void main() {
  test('giờ máy lệch GPS 6 phút → clock_skew, 4 phút thì không', () {
    expect(clockFlags(meta: testMeta(deviceMs: 6 * minute, gpsMs: 0)), {
      'clock_skew',
    });
    expect(clockFlags(meta: testMeta(deviceMs: 0, gpsMs: 4 * minute)), isEmpty);
    expect(clockFlags(meta: testMeta(deviceMs: day)), isEmpty);
  });

  test('giờ máy lùi 1 ngày, đồng hồ đơn điệu tiến 1 phút → clock_jump', () {
    const before = ClockMark(wallMs: 2 * day, elapsedMs: 1000, bootId: 'a');
    final meta = testMeta(
      clock: const ClockMark(
        wallMs: day,
        elapsedMs: 1000 + minute,
        bootId: 'a',
      ),
    );

    expect(clockFlags(meta: meta, previous: before), {'clock_jump'});
  });

  test('máy ngủ lâu hoặc khởi động lại → không gắn cờ', () {
    const before = ClockMark(wallMs: 0, elapsedMs: 0, bootId: 'a');

    expect(
      clockFlags(
        meta: testMeta(
          clock: const ClockMark(wallMs: day, elapsedMs: day, bootId: 'a'),
        ),
        previous: before,
      ),
      isEmpty,
    );
    expect(
      clockFlags(
        meta: testMeta(
          clock: const ClockMark(wallMs: day, elapsedMs: 5, bootId: 'b'),
        ),
        previous: before,
      ),
      isEmpty,
    );
  });

  test('thứ tự thời gian của mẻ', () {
    expect(outOfOrder(setMs: 10, haulEndMs: 9), isTrue);
    expect(outOfOrder(setMs: 10, haulEndMs: 11), isFalse);
    expect(outOfOrder(setMs: 10, previousSetMs: 11), isTrue);
    expect(outOfOrder(setMs: 12, previousSetMs: 11), isFalse);
    expect(outOfOrder(), isFalse);
  });
}
