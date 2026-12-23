import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

String read(String path) => File(path).readAsStringSync();

void main() {
  const appId = 'io.github.cat1m.sealogbook';

  test('Android: applicationId và namespace đúng', () {
    final gradle = read('android/app/build.gradle.kts');
    expect(gradle, contains('applicationId = "$appId"'));
    expect(gradle, contains('namespace = "$appId"'));
    expect(
      read('android/app/src/main/kotlin/io/github/cat1m/sealogbook/MainActivity.kt'),
      startsWith('package $appId'),
    );
  });

  test('iOS: bundle ID của Runner đúng', () {
    final ids = RegExp(r'PRODUCT_BUNDLE_IDENTIFIER = (.+);')
        .allMatches(read('ios/Runner.xcodeproj/project.pbxproj'))
        .map((m) => m.group(1)!)
        .toSet();
    expect(ids, {appId, '$appId.RunnerTests'});
  });

  test('manifest chính tắt auto backup và không xin INTERNET', () {
    final manifest = read('android/app/src/main/AndroidManifest.xml');
    expect(manifest, contains('android:allowBackup="false"'));
    expect(manifest, isNot(contains('android.permission.INTERNET')));
  });

  test('tên hiển thị Android theo ngôn ngữ máy', () {
    expect(
      read('android/app/src/main/AndroidManifest.xml'),
      contains('android:label="@string/app_name"'),
    );
    const res = 'android/app/src/main/res';
    expect(read('$res/values/strings.xml'), contains('>Sea Logbook<'));
    expect(read('$res/values-vi/strings.xml'), contains('>Nhật ký biển<'));
  });

  test('khóa ký không lọt vào git', () {
    final ignore = read('android/.gitignore') + read('.gitignore');
    for (final pattern in ['key.properties', '*.jks', '*.keystore']) {
      expect(ignore.split(RegExp(r'\r?\n')), contains(anyOf(pattern, '**/$pattern')));
    }
  });
}
