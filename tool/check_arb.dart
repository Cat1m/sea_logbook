import 'dart:convert';
import 'dart:io';

List<String> checkArb(Map<String, String> arbByLocale) {
  final messages = <String, Map<String, String>>{};
  arbByLocale.forEach((locale, content) {
    final json = jsonDecode(content) as Map<String, Object?>;
    messages[locale] = {
      for (final entry in json.entries)
        if (!entry.key.startsWith('@')) entry.key: '${entry.value}',
    };
  });

  final errors = <String>[];
  final keys = messages.values.expand((m) => m.keys).toSet().toList()..sort();
  for (final key in keys) {
    final missing = messages.keys.where((l) => !messages[l]!.containsKey(key));
    if (missing.isNotEmpty) {
      errors.add('$key: thiếu ở ${missing.join(', ')}');
      continue;
    }
    final names = {
      for (final locale in messages.keys)
        locale: (_placeholders(
          messages[locale]![key]!,
        ).toList()..sort()).join(', '),
    };
    if (names.values.toSet().length > 1) {
      errors.add('$key: placeholder lệch nhau $names');
    }
  }
  return errors;
}

Set<String> _placeholders(String message) {
  final names = <String>{};
  // Đọc đệ quy vì nhánh của plural/select cũng nằm trong ngoặc nhọn như placeholder.
  int scan(int i) {
    while (i < message.length && message[i] != '}') {
      if (message[i] != '{') {
        i++;
        continue;
      }
      final head = RegExp(r'\s*(\w+)\s*').matchAsPrefix(message, i + 1);
      if (head == null) {
        i++;
        continue;
      }
      names.add(head.group(1)!);
      i = head.end;
      while (i < message.length && message[i] != '}') {
        if (message[i] == '{') {
          i = scan(i + 1);
        }
        i++;
      }
      i++;
    }
    return i;
  }

  scan(0);
  return names;
}

void main() {
  const dir = 'lib/src/core/l10n';
  final errors = checkArb({
    for (final locale in ['vi', 'en'])
      locale: File('$dir/app_$locale.arb').readAsStringSync(),
  });
  if (errors.isEmpty) {
    stdout.writeln('check_arb: OK');
    return;
  }
  errors.forEach(stderr.writeln);
  exitCode = 1;
}
