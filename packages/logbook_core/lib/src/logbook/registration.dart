final _registration = RegExp(r'^([A-Za-zĐđ]{1,4})-(\d{5})(?:-(TS|NTS))?$');

({String province, String number, String? suffix})? parseRegistration(
  String input,
) {
  final match = _registration.firstMatch(input.trim());
  if (match == null) return null;
  return (province: match[1]!, number: match[2]!, suffix: match[3]);
}

enum LogbookKind {
  /// Nhật ký khai thác.
  kt,

  /// Nhật ký thu mua, chuyển tải.
  tm,
}

String logbookCode({
  required String province,
  required String number,
  required LogbookKind kind,
  required int tripNo,
  required int year,
}) {
  String two(int value) => value.toString().padLeft(2, '0');
  return '$province-$number-TS-${kind.name.toUpperCase()}'
      '-${two(tripNo)}-${two(year % 100)}';
}

int nextTripNo(Iterable<int> usedInYear) =>
    usedInYear.fold(0, (max, n) => n > max ? n : max) + 1;

int localYear(int utcMs, int tzOffsetMin) =>
    DateTime.fromMillisecondsSinceEpoch(
      utcMs + tzOffsetMin * Duration.millisecondsPerMinute,
      isUtc: true,
    ).year;
