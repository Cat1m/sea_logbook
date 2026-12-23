import 'dart:convert';

String canonicalJson(Object? value) {
  final out = StringBuffer();
  _write(value, out);
  return out.toString();
}

void _write(Object? value, StringBuffer out) {
  switch (value) {
    case null || bool() || int() || String():
      out.write(jsonEncode(value));
    case List():
      out.write('[');
      for (var i = 0; i < value.length; i++) {
        if (i > 0) out.write(',');
        _write(value[i], out);
      }
      out.write(']');
    case Map():
      if (value.keys.any((k) => k is! String)) {
        throw ArgumentError.value(value, 'value', 'khóa phải là String');
      }
      out.write('{');
      final keys = value.keys.cast<String>().toList()..sort();
      for (var i = 0; i < keys.length; i++) {
        if (i > 0) out.write(',');
        out
          ..write(jsonEncode(keys[i]))
          ..write(':');
        _write(value[keys[i]], out);
      }
      out.write('}');
    default:
      throw ArgumentError.value(value, 'value', '${value.runtimeType}');
  }
}
