import 'package:logbook_core/src/ledger/entry.dart';

const _tolerance = 5 * Duration.millisecondsPerMinute;

Set<String> clockFlags({required Meta meta, ClockMark? previous}) {
  final gps = meta.recordedAtGpsMs;
  final now = meta.clock;
  return {
    if (gps != null && (meta.recordedAtDeviceMs - gps).abs() > _tolerance)
      'clock_skew',
    // Khởi động lại thì đồng hồ đơn điệu đặt lại, không so được.
    if (now != null && previous != null && now.bootId == previous.bootId)
      if (((now.wallMs - previous.wallMs) -
                  (now.elapsedMs - previous.elapsedMs))
              .abs() >
          _tolerance)
        'clock_jump',
  };
}

bool outOfOrder({int? setMs, int? haulEndMs, int? previousSetMs}) =>
    setMs != null &&
    ((haulEndMs != null && haulEndMs < setMs) ||
        (previousSetMs != null && setMs < previousSetMs));
