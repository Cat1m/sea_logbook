# Sea Logbook mốc 0–2 (khung và lõi) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Project Flutter `sea_logbook` có CI, và package `logbook_core` ghi nhật ký vào sổ cái có chuỗi hash, hoàn tác 10 giây, kiểm chuỗi, sinh chuyến demo từ CLI.

**Architecture:** Pub workspace: app Flutter ở gốc, `packages/logbook_core` là Dart thuần chứa database và mọi quy tắc nghiệp vụ. Mọi lần ghi đi qua hàng đợi chờ bền, rồi `LedgerWriter` nối vào sổ cái và cập nhật bảng hiện tại trong một transaction.

**Tech Stack:** Flutter 3.47.8 / Dart 3.13.7, drift + sqlite3, crypto, uuid, flutter_bloc, get_it + injectable, go_router, intl/ARB.

**Spec:** `docs/superpowers/specs/2026-12-22-sea-logbook-design.md` (thiết kế đã duyệt). Spec gốc: `D:\Downloads\Spec App nhật ký khai thác offline (E-logbook).pdf`.

**Project tham khảo:** `D:\my_project\flutter\flutter_clean_arch_demo` (dưới đây gọi là `REF`, chỉ đọc).

## Global Constraints

- Thư mục `D:\my_project\flutter\sea_logbook`; package `sea_logbook`; application ID / bundle ID `io.github.cat1m.sealogbook`.
- Tên hiển thị: "Nhật ký biển" (vi), "Sea Logbook" (en).
- `packages/logbook_core` không import `package:flutter`.
- Tầng trong `lib/src`: `app/ → features/ → kits/ → core/`.
- Không lấy từ REF: network, auth, Error Bus, Rust, Firebase, Syncfusion.
- Release không có quyền `INTERNET`, không analytics hay crash SDK, `android:allowBackup="false"`.
- Sổ cái không chứa số thực. Khối lượng: gram. Tọa độ: phần triệu độ. Thời gian: epoch mili giây UTC kèm `tz_offset_min`. Đại lượng khác: số nguyên theo đơn vị ghi trong tên cột.
- Chuỗi hiển thị chỉ nằm trong `app_vi.arb` và `app_en.arb`.
- Dependency thêm bằng `flutter pub add` / `dart pub add`, không gõ tay version.
- Mỗi task: viết test, chạy thấy fail đúng lý do, mới viết code. Trước mỗi task giải thích ngắn kỹ thuật dùng ở đó cho user.
- Không comment trừ một dòng giải thích "vì sao". Commit không có `Co-Authored-By` hay "Generated with". Không push, không tạo repo GitHub, không tạo `.agent_chien/` khi chưa hỏi user.
- Nhánh: commit đầu (tài liệu) trên `main`, mốc 1 trên `feat/m1-khung`, mốc 2 trên `feat/m2-loi`.

## Review Focus

1. Keystore lỗi hoặc ném exception khi đang lưu mẻ → mẻ vẫn được lưu, chuỗi báo "không xác minh được" (Task 7, 8).
2. `body` trong sổ cái bị sửa thành chuỗi không phải JSON → kiểm chuỗi trả về mục sai, không crash (Task 8).
3. Đồng hồ máy bị vặn lùi khi còn dòng chờ → dòng chờ vẫn được nối, không kẹt tới "tương lai" (Task 10).
4. Bấm Thả hai lần, hoặc Thu khi chưa Thả → bị từ chối, không sinh mẻ rác (Task 10).
5. Số đăng ký gõ có khoảng trắng đầu cuối hoặc thiếu `-TS` → vẫn đọc được, giữ nguyên hoa thường mã tỉnh (Task 9).

---

## File Structure

```
pubspec.yaml                     app + workspace
lib/main.dart
lib/src/app/                     DeskApp, router, DI
lib/src/core/{logging,theme,l10n}/
lib/src/features/home/           màn chờ của mốc 1
tool/{check_layers,layer_rules,layer_allowlist,check_arb,seed_trip}.dart, hooks/claude_hook.dart
packages/logbook_core/lib/
  logbook_core.dart              export công khai
  src/db/{database,tables}.dart
  src/ledger/{canonical_json,hash_chain,entry,ledger_writer,chain_verifier}.dart
  src/ledger/{chain_key_store,file_store}.dart
  src/queue/{pending_queue,time_flags}.dart
  src/logbook/{logbook_service,registration}.dart
  src/demo/demo_trip.dart
```

---

## Mốc 0 + 1: khung

### Task 1: Tạo project và chốt danh tính app

**Files:**
- Create: project Flutter tại gốc, `.gitattributes` (chép từ REF)
- Modify: `android/app/build.gradle.kts`, `android/app/src/main/AndroidManifest.xml`, `ios/Runner.xcodeproj/project.pbxproj`, `ios/Runner/Info.plist`, `MainActivity.kt` (đổi thư mục theo package)
- Test: `test/tool/app_identity_test.dart`

**Interfaces:** Produces: repo build được APK debug.

- [ ] **Step 1:** Commit tài liệu đang có lên `main` (`docs: thiết kế và kế hoạch mốc 0-2`), rồi `git checkout -b feat/m1-khung`.
- [ ] **Step 2:** `flutter create --org io.github.cat1m --project-name sea_logbook --platforms android,ios .`
- [ ] **Step 3: Test.** Đọc file cấu hình dạng chuỗi và kiểm:
  - `build.gradle.kts chứa applicationId = "io.github.cat1m.sealogbook"`
  - `project.pbxproj: bundle ID của Runner là io.github.cat1m.sealogbook`
  - `main manifest có android:allowBackup="false" và không có android.permission.INTERNET`
- [ ] **Step 4:** `flutter test test/tool/app_identity_test.dart` → FAIL (ID mặc định `sea_logbook`/`seaLogbook`).
- [ ] **Step 5:** Sửa cấu hình; thêm cách ký release theo `REF/android/app/build.gradle.kts` (đọc `key.properties`, không có thì ký debug); `.gitignore` thêm `key.properties`, `*.jks`, `*.keystore`.
- [ ] **Step 6:** Test PASS; `flutter build apk --debug` → `Built build\app\outputs\flutter-apk\app-debug.apk`.
- [ ] **Step 7:** Commit `chore: tạo project sea_logbook`.

### Task 2: Workspace và spike Drift (PC lẫn app)

**Files:**
- Create: `packages/logbook_core/{pubspec.yaml,lib/logbook_core.dart,lib/src/db/database.dart}`, `tool/seed_trip.dart` (tạm: mở DB, in phiên bản SQLite)
- Modify: `pubspec.yaml` (`workspace:`, dependency path)
- Test: `packages/logbook_core/test/db/database_test.dart`

**Interfaces:**
- Produces: `class LogbookDatabase extends GeneratedDatabase` với `LogbookDatabase(QueryExecutor e)`, `factory LogbookDatabase.memory()`, `factory LogbookDatabase.file(File file)`.

- [ ] **Step 1: Test.**

```dart
test('mở file bật WAL và synchronous=FULL', () async {
  final db = LogbookDatabase.file(File('${dir.path}/a.sqlite'));
  expect((await db.customSelect('PRAGMA journal_mode').getSingle()).data.values.single, 'wal');
  expect((await db.customSelect('PRAGMA synchronous').getSingle()).data.values.single, 2);
});
```

- [ ] **Step 2:** `dart test packages/logbook_core` → FAIL (chưa có `LogbookDatabase`).
- [ ] **Step 3:** Viết package (`resolution: workspace`), đặt PRAGMA trong `beforeOpen`; chạy `build_runner`.
- [ ] **Step 4:** Test PASS.
- [ ] **Step 5: Spike hai đường chạy.** `dart run tool/seed_trip.dart` từ gốc repo → in phiên bản SQLite, exit 0. Trong app, `flutter build apk --debug` vẫn thành công. Nếu `dart run` từ gốc fail vì build hook của package Flutter: chuyển script sang `packages/logbook_core/bin/seed_trip.dart`, gọi `dart run logbook_core:seed_trip`, sửa lại lệnh trong spec.
- [ ] **Step 6:** Commit `feat(core): workspace logbook_core với Drift`.

### Task 3: Hàng rào: lint, tầng, ARB, hook, CI

**Files:**
- Create: `analysis_options.yaml`, `tool/{check_layers,layer_rules,layer_allowlist,check_arb}.dart`, `tool/hooks/claude_hook.dart`, `.claude/settings.json`, `.github/workflows/ci.yaml`
- Test: `test/tool/check_layers_test.dart`, `test/tool/check_arb_test.dart`

**Interfaces:**
- Produces: `List<String> checkArb(Map<String, String> arbByLocale)` (tên locale → nội dung file); trả danh sách lỗi, rỗng là đạt. `dart tool/check_arb.dart` exit 1 khi có lỗi.

- [ ] **Step 1: Test `check_arb`.**
  - `khóa có ở vi mà thiếu ở en → 1 lỗi nêu tên khóa và locale`
  - `khóa @metadata không tính`
  - `placeholder khác nhau giữa hai bản ({count} vs {n}) → 1 lỗi`
  - `hai file khớp → rỗng`
- [ ] **Step 2:** `flutter test test/tool/check_arb_test.dart` → FAIL.
- [ ] **Step 3:** Viết `checkArb` + `main`.
- [ ] **Step 4:** Chép `check_layers`, `layer_rules`, test tương ứng, `analysis_options.yaml`, hook từ REF. Bỏ mọi nhắc tới Rust, `.env`, Firebase; `layer_allowlist` rỗng.
- [ ] **Step 5:** CI từ `REF/.github/workflows/ci.yaml`, `FLUTTER_VERSION: 3.47.8`. Job `dart`: pub get → build_runner (gốc và `packages/logbook_core`) → `git status --porcelain -- lib packages/logbook_core/lib` phải rỗng → analyze → `check_layers` → `check_arb` → `dart test packages/logbook_core` → `flutter test`. Job `android`: `flutter build apk --debug`. Job `ios` trên `macos-latest`: `flutter build ios --no-codesign`.
- [ ] **Step 6:** Chạy song song: `flutter analyze`, `dart tool/check_layers.dart`, `flutter test` → `No issues found!`, `check_layers: OK`, tất cả PASS.
- [ ] **Step 7:** Commit `chore: lint, check tầng, check ARB, hook, CI`.

### Task 4: Vỏ app: DI, theme, hai ngôn ngữ

**Files:**
- Create: `lib/src/app/{app.dart,di.dart,router.dart}`, `lib/src/core/theme/app_theme.dart`, `lib/src/core/l10n/{app_vi.arb,app_en.arb}`, `lib/src/core/logging/app_logger.dart` (chép REF), `lib/src/features/home/home_page.dart`, `l10n.yaml`
- Modify: `lib/main.dart`
- Test: `test/app/app_test.dart`, `test/core/theme/app_theme_test.dart`

**Interfaces:**
- Produces: `ThemeData AppTheme.day()`, `ThemeData AppTheme.night()`; `Future<void> configureDependencies()`; `class SeaLogbookApp extends StatelessWidget { const SeaLogbookApp({super.key, Locale? locale}); }`; khóa ARB `appTitle`, `independentNotice`.

- [ ] **Step 1: Test.**
  - `locale vi hiện "Nhật ký biển" và "Dự án độc lập, không thuộc cơ quan nhà nước."`
  - `locale en hiện "Sea Logbook" và "Independent project, not affiliated with any government agency."`
  - `day(): nền trắng, chữ đen; bodyLarge/bodyMedium >= 18; nút cao và rộng tối thiểu >= 64`
  - `night(): brightness tối, cùng cỡ chữ và cỡ nút`
- [ ] **Step 2:** `flutter test test/app test/core/theme` → FAIL.
- [ ] **Step 3:** Viết theme, ARB, `gen-l10n`, injectable, router một route `/` tới `HomePage`.
- [ ] **Step 4:** PASS; chạy song song `flutter analyze`, `dart tool/check_arb.dart`, `dart tool/check_layers.dart`.
- [ ] **Step 5:** Commit `feat(app): vỏ app, theme tương phản cao, vi/en`.

---

## Mốc 2: lõi (nhánh `feat/m2-loi`, tất cả trong `packages/logbook_core`)

Lệnh test của mốc này: `dart test packages/logbook_core`. Đường dẫn dưới đây tính từ `packages/logbook_core/`.

### Task 5: Canonical JSON và chuỗi hash

Kỹ thuật: tuần tự hóa chuẩn tắc (cùng dữ liệu luôn ra cùng byte) + hash chain SHA-256.

**Files:** Create `lib/src/ledger/{canonical_json,hash_chain}.dart`; Test `test/ledger/{canonical_json,hash_chain}_test.dart`

**Interfaces:** Produces:
- `String canonicalJson(Object? value)`: chỉ nhận null, bool, int, String, List, Map khóa String; khóa sắp theo `String.compareTo`, không khoảng trắng; kiểu khác ném `ArgumentError`.
- `String chainSeed(String tripId)` = hex SHA256(utf8(tripId))
- `String recordHash(String prevHash, String body)` = hex SHA256(utf8(prevHash + body))
- `String keyId(List<int> key)` = 16 ký tự hex đầu của SHA256(key)
- `String headMac(List<int> key, String tripId, int seq, String hash)` = hex HMAC-SHA256(key, utf8('$tripId|$seq|$hash'))

- [ ] **Step 1: Test.**

```dart
expect(canonicalJson({'b': 1, 'a': [true, null, 'Cá "thu"\n']}), r'{"a":[true,null,"Cá \"thu\"\n"],"b":1}');
expect(() => canonicalJson({'w': 1.5}), throwsArgumentError);
expect(() => canonicalJson({1: 'x'}), throwsArgumentError);
expect(recordHash('', 'abc'), 'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad');
expect(chainSeed('abc'), 'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad');
```
  Thêm: `thứ tự chèn khóa khác nhau → cùng chuỗi`, `headMac đổi khi đổi seq`.
- [ ] **Step 2:** FAIL. **Step 3:** Viết. **Step 4:** PASS. **Step 5:** Commit `feat(core): canonical JSON và chuỗi hash`.

### Task 6: Schema

**Files:** Create `lib/src/db/tables.dart`; Modify `database.dart`; Test `test/db/schema_test.dart`

**Interfaces:** Produces: các bảng dưới (tên cột SQL đúng như ghi, chỉ TEXT và INTEGER; bool là 0/1; danh sách là TEXT JSON). Mọi bảng theo chuyến có `id TEXT PK`, `trip_id TEXT`.

| Bảng | Cột (ngoài `id`, `trip_id`) |
|---|---|
| `trip` (`trip_id` = `id`) | vessel_id, master_id, trip_no_in_year, logbook_code, logbook_book_no, main_gear_code, crew_count, departure_port, departure_time_ms, arrival_port, arrival_time_ms, main_fishing_grounds, status (`at_sea`/`returned`/`submitted`), submitted_at_ms, master_signature_sha256 |
| `fishing_operation` | sequence_no, gear_code, set_time_ms, set_lat_e6, set_lon_e6, set_position_source, set_sea_area_code, haul_end_time_ms, haul_end_lat_e6, haul_end_lon_e6, haul_end_position_source, haul_end_sea_area_code, notes |
| `catch_item` | operation_id, species_code, species_name_entered, species_list_version, weight_g, is_estimate, fate (`retained`/`discarded`) |
| `protected_species_event` | operation_id, species_code, observed_at_ms, lat_e6, lon_e6, count_est, weight_per_ind_g, size_est_mm, encounter_type, condition, notes, photo_sha256s |
| `transshipment` | occurred_at_ms, lat_e6, lon_e6, receiver_registration, receiver_license, receiver_signature_sha256 |
| `transshipment_item` | transshipment_id, species_code, weight_g |
| `note` | occurred_at_ms, lat_e6, lon_e6, text, photo_sha256s |

Ngoài chuyến (sửa trực tiếp, `id TEXT PK`):

| Bảng | Cột |
|---|---|
| `person` | role (`owner`/`master`/`crew`), full_name, date_of_birth, address, phone |
| `vessel` | registration_number, vessel_name, flag_country, length_overall_mm, engine_power_w, owner_id, license_number, license_expiry, main_gear_code, secondary_gear_codes, home_port, has_gps |
| `gear_spec` | vessel_id, gear_code, line_length_mm, hook_count, net_length_mm, net_height_mm, mouth_circumference_mm, headline_length_mm, mesh_size_um, light_power_mw, other_spec |

`national_id` để mốc 3 (mã hóa, ngoài sổ cái). `track_point` để bản 2.

Hệ thống:
- `ledger(entry_id TEXT PK, trip_id, seq INTEGER, entity_type, entity_id, version INTEGER, supersedes_id, is_deleted INTEGER, body, prev_hash, record_hash, UNIQUE(trip_id, seq))`
- `chain_head(trip_id, key_id, seq, hash, mac, PK(trip_id, key_id))`
- `pending_write(id INTEGER PK AUTOINCREMENT, batch_id INTEGER, trip_id, change_json, meta_json, position_slot, created_at_ms)`

- [ ] **Step 1: Test.** `UPDATE ledger bị trigger chặn`, `DELETE ledger bị trigger chặn`, `hai mục cùng (trip_id, seq) → lỗi UNIQUE`, `không bảng nào có cột REAL` (duyệt `db.allTables`).
- [ ] **Step 2:** FAIL. **Step 3:** Viết bảng, trigger trong `onCreate`, `build_runner`. **Step 4:** PASS. **Step 5:** Commit `feat(core): schema sổ cái và bảng hiện tại`.

### Task 7: LedgerWriter

Kỹ thuật: event sourcing thu gọn: mỗi mục là ảnh chụp đầy đủ của bản ghi ở một phiên bản; bảng hiện tại là projection.

**Files:** Create `lib/src/ledger/{entry,ledger_writer,chain_key_store}.dart`; Test `test/ledger/ledger_writer_test.dart`, `test/helpers/fakes.dart`

**Interfaces:**
- Consumes: Task 5, 6.
- Produces:
  - `enum EntityType { trip, fishingOperation, catchItem, protectedSpeciesEvent, transshipment, transshipmentItem, note, vesselSnapshot, personSnapshot, gearSpecSnapshot }` với `String get wire` (snake_case) và `bool get hasCurrentTable` (false cho ba snapshot).
  - `class Change { const Change({required EntityType type, required String entityId, required String tripId, required Map<String, Object?> patch, bool delete = false}); }`
  - `class ClockMark { final int wallMs, elapsedMs; final String bootId; }`
  - `class Meta { const Meta({required int recordedAtDeviceMs, int? recordedAtGpsMs, required int tzOffsetMin, int? locationAccuracyMm, required String deviceId, required String authorId, ClockMark? clock, List<String> flags = const []}); }`; `time_source` = `gps` nếu có `recordedAtGpsMs`, ngược lại `device`.
  - `abstract interface class ChainKeyStore { Future<List<int>?> loadOrCreate(); }` (null = không dùng được)
  - `class LedgerWriter { LedgerWriter(LogbookDatabase db, ChainKeyStore keys, String Function() newId); Future<LedgerEntry> append(Change change, Meta meta); }`
  - `body` = canonicalJson của `{entry_id, trip_id, seq, entity_type, entity_id, version, supersedes_id, is_deleted, record, meta}`.
  - Test helpers: `FakeKeyStore(List<int>? key, {bool throws = false})`, `IdSequence`, `Meta testMeta({...})`.

Quy tắc: `record` = dòng hiện tại (hoặc mục mới nhất với snapshot) gộp `patch`; cột không có giá trị là null; patch chứa cột lạ → `ArgumentError`. `delete` → `is_deleted`, xóa dòng khỏi bảng hiện tại. Đầu chuỗi chỉ được cập nhật khi đầu chuỗi cũ của khóa hiện tại khớp đúng mục cuối trước đó (nếu lệch hoặc tụt lại thì giữ nguyên làm bằng chứng), hoặc khi chuyến chưa có mục nào. Khóa mới (chưa có dòng cho `key_id` này nhưng có dòng khóa khác) thì thêm dòng mới, không đụng dòng cũ. Lấy khóa ngoài transaction.

- [ ] **Step 1: Test.**
  - `mục đầu: seq 1, version 1, prev_hash = chainSeed(tripId), bảng hiện tại có dòng`
  - `sửa: version 2, supersedes_id trỏ mục cũ, mục cũ còn nguyên, id bản ghi không đổi`
  - `xóa: mục mới is_deleted, dòng hiện tại biến mất`
  - `patch có cột lạ → ArgumentError và không ghi gì`
  - `lỗi giữa transaction → ledger, bảng hiện tại, chain_head đều không đổi` (tiêm lỗi bằng trigger tạm trên `chain_head`)
  - `keyStore ném lỗi hoặc trả null → mục vẫn được ghi, không có chain_head`
  - `đầu chuỗi lệch (đã cắt đuôi) → ghi tiếp không cập nhật chain_head`
- [ ] **Step 2:** FAIL. **Step 3:** Viết. **Step 4:** PASS. **Step 5:** Commit `feat(core): ghi sổ cái trong một transaction`.

### Task 8: Kiểm chuỗi

**Files:** Create `lib/src/ledger/{chain_verifier,file_store}.dart`; Test `test/ledger/chain_verifier_test.dart`

**Interfaces:**
- Produces:
  - `abstract interface class FileStore { Future<String> put(List<int> bytes); Future<List<int>?> read(String sha256); }` và `class DirectoryFileStore implements FileStore { DirectoryFileStore(Directory dir); }` (tên file = sha256).
  - `sealed class ChainStatus`: `ChainOk(String headHash, int entries)`, `ChainUnverifiable(String headHash, int entries)`, `ChainBroken(int seq, String? entryId, BreakReason reason)`.
  - `enum BreakReason { sequence, link, hash, envelope, head, currentRow, file }`
  - `class ChainVerifier { ChainVerifier(LogbookDatabase db, ChainKeyStore keys, FileStore files); Future<ChainStatus> verify(String tripId); }`

Thứ tự kiểm: từng mục theo `seq` (liên tục → `prev_hash` → `record_hash` → cột khớp `body`) → đầu chuỗi → bảng hiện tại hai chiều → file. Đầu chuỗi của khóa hiện tại khớp một mục ở giữa (keystore từng lỗi nên đầu chuỗi tụt lại), có dòng `chain_head` của khóa khác, hoặc không lấy được khóa → `ChainUnverifiable` nếu mọi kiểm tra còn lại đạt. Có khóa, không có dòng nào của khóa nào mà sổ cái có mục → `ChainUnverifiable`; đầu chuỗi của khóa hiện tại có `mac` sai, `seq` vượt mục cuối, hoặc `hash` khác mục cùng `seq` → `ChainBroken(head)`.

- [ ] **Step 1: Test.** (helper `tamper(db, sql)` bỏ trigger rồi chạy SQL)
  - `chuỗi nguyên vẹn → ChainOk`
  - `sửa body mục 41 → ChainBroken(41, hash)`
  - `body thành "xx{" → ChainBroken đúng mục, không ném exception`
  - `sửa body và tính lại record_hash của riêng mục 3 → ChainBroken(4, link)`
  - `tính lại toàn bộ chuỗi từ mục 3 → ChainBroken(head)`
  - `cắt đuôi 2 mục → ChainBroken(head)`
  - `xóa mục giữa → ChainBroken(sequence)`
  - `sửa cột is_deleted không sửa body → ChainBroken(envelope)`
  - `sửa weight_g trong catch_item → ChainBroken(currentRow)`; `thêm dòng mẻ giả → ChainBroken(currentRow)`
  - `sửa nội dung file ảnh hoặc xóa file → ChainBroken(file)`
  - `đổi khóa → ChainUnverifiable`, `ghi tiếp bằng khóa mới → vẫn ChainUnverifiable`
  - `keyStore trả null → ChainUnverifiable`
  - `keystore lỗi đúng một lần giữa chuyến rồi ghi tiếp → ChainUnverifiable, không bao giờ ChainBroken`
  - `cắt đuôi rồi app ghi tiếp → vẫn ChainBroken(head)`
- [ ] **Step 2:** FAIL. **Step 3:** Viết. **Step 4:** PASS. **Step 5:** Commit `feat(core): kiểm chuỗi, chỉ ra mục sai đầu tiên`.

### Task 9: Số đăng ký, mã nhật ký, số chuyến

**Files:** Create `lib/src/logbook/registration.dart`; Test `test/logbook/registration_test.dart`

**Interfaces:** Produces:
- `({String province, String number, String? suffix})? parseRegistration(String input)`: trim rồi khớp `^([A-Za-zĐđ]{1,4})-(\d{5})(?:-(TS|NTS))?$`.
- `enum LogbookKind { kt, tm }`
- `String logbookCode({required String province, required String number, required LogbookKind kind, required int tripNo, required int year})` → `{tỉnh}-{số}-TS-{KT|TM}-{chuyến:02}-{năm:02}`
- `int nextTripNo(Iterable<int> usedInYear)`; `int localYear(int utcMs, int tzOffsetMin)`

- [ ] **Step 1: Test.** `QNg-90345-TS` và `ĐNa-00001` đọc được, giữ hoa thường; `  QNg-90345-TS  ` đọc được; `QNg-9034-TS`, `90345`, `QNg-90345-XX` → null. `logbookCode(QNg, 90345, kt, 6, 2025) == 'QNg-90345-TS-KT-06-25'`. `nextTripNo([]) == 1`, `nextTripNo([1, 5]) == 6`. `localYear` của 31/12/2026 18:00 UTC với offset +420 == 2027.
- [ ] **Step 2:** FAIL. **Step 3:** Viết. **Step 4:** PASS. **Step 5:** Commit `feat(core): số đăng ký và mã nhật ký`.

### Task 10: Hàng đợi chờ, cờ giờ và LogbookService

Kỹ thuật: durable FIFO queue (lưu đĩa trước, nối chuỗi sau); phát hiện chỉnh giờ bằng cách so độ lệch đồng hồ tường với đồng hồ đơn điệu.

**Files:** Create `lib/src/queue/{pending_queue,time_flags}.dart`, `lib/src/logbook/logbook_service.dart`; Test `test/queue/{pending_queue,time_flags}_test.dart`, `test/logbook/logbook_service_test.dart`

**Interfaces:**
- Consumes: Task 7, 9.
- Produces:
  - `enum PositionSlot { set, haulEnd, point }`
  - `class Fix { const Fix({required int latE6, required int lonE6, int? accuracyMm, int? gpsTimeMs}); }`
  - `class PendingQueue { PendingQueue(LogbookDatabase db, LedgerWriter writer, int Function() nowMs); Future<int> enqueue(Change change, Meta meta, {PositionSlot? slot}); Future<bool> setPosition(int pendingId, Fix? fix); Future<bool> undoLast(); Future<int> drain(); Future<int> flushAll(); }` — `recover()` không cần: khi mở app gọi `flushAll()`.
  - `Set<String> clockFlags({required Meta meta, ClockMark? previous})` → `clock_skew` khi |gps − device| > 300000 ms; `clock_jump` khi cùng `bootId` và |Δwall − Δelapsed| > 300000 ms.
  - `abstract interface class RecordContext { int nowMs(); int get tzOffsetMin; ClockMark? clockMark(); String get deviceId; String get authorId; }`
  - `sealed class WriteResult`: `Queued(int pendingId, String entityId)`, `Rejected(RejectReason reason)`; `enum RejectReason { tripSubmitted, tripNotAtSea, haulAlreadyOpen, noOpenHaul, unknownRecord }`
  - `class CatchLine { const CatchLine({required String speciesCode, required String nameEntered, required String listVersion, required int weightG, required bool isEstimate, bool discarded = false}); }`
  - `class LogbookService` (constructor `LogbookService(LogbookDatabase db, PendingQueue queue, RecordContext context, FileStore files, String Function() newId)`):
    - `Future<WriteResult> depart({required String vesselId, required String masterId, required String port, required int crewCount, String? gearCode, int? tripNo})` (chụp vessel, chủ tàu, thuyền trưởng, gear_spec vào chuỗi)
    - `Future<WriteResult> startHaul(String tripId)`, `Future<WriteResult> endHaul(String tripId)`
    - `Future<WriteResult> saveCatch(String operationId, List<CatchLine> lines)` (so với dòng hiện có theo `speciesCode`+`discarded`: thêm, sửa, xóa)
    - `Future<WriteResult> recordProtected(String tripId, Map<String, Object?> fields)`, `recordNote(...)` cùng dạng
    - `Future<WriteResult> recordTransshipment(String tripId, Map<String, Object?> fields, List<({String speciesCode, int weightG})> items)`
    - `Future<WriteResult> arrive(String tripId, {required String port, required List<int> signaturePng})`
    - `Future<WriteResult> submit(String tripId)`
    - `Future<Map<String, Object?>?> effectiveRecord(EntityType type, String id)` (bảng hiện tại + dòng chờ đè lên)

Quy tắc hàng đợi: `drain` nối theo thứ tự `id` và **dừng ở dòng đầu chưa sẵn sàng**. Sẵn sàng khi tuổi ≥ 10 000 ms và (không cần vị trí, hoặc đã có, hoặc tuổi ≥ 20 000 ms); tuổi âm coi là sẵn sàng. Hết chờ mà chưa có vị trí → cờ `no_position`. `setPosition` trả false khi dòng đã nối hoặc đã hủy. Một thao tác sinh nhiều dòng (depart, saveCatch, transshipment) dùng `Future<int> enqueueBatch(List<Change> changes, Meta meta)`, các dòng chung `batch_id`; `undoLast` chỉ hủy nhóm mới nhất, hủy cả nhóm. Nối một dòng = append + xóa dòng chờ trong cùng transaction.

Quy tắc giờ thứ tự: `haul_end_time_ms < set_time_ms`, hoặc mẻ mới có `set_time_ms` nhỏ hơn mẻ trước → vẫn lưu, cờ `time_order`. `set_position_source`/`haul_end_position_source` = `gps` khi có Fix.

- [ ] **Step 1: Test hàng đợi.**
  - `hoàn tác trong 10 giây → sổ cái không có dấu vết`
  - `sau khi đã nối, undoLast trả false, sổ cái giữ nguyên`
  - `tắt app ngay sau Lưu → mở lại flushAll còn bản ghi, chuỗi ChainOk` (DB file thật, đóng rồi mở)
  - `bấm Thu khi GPS của Thả chưa xong → Thu không vượt Thả`
  - `quá 20 giây không có GPS → nối với cờ no_position`
  - `đồng hồ lùi 1 ngày khi còn dòng chờ → drain vẫn nối`
  - `hoàn tác saveCatch 3 loài → mất cả 3`
- [ ] **Step 2: Test cờ giờ.** `lệch 6 phút → clock_skew`, `lệch 4 phút → không`, `giờ máy lùi 1 ngày, elapsed tiến 1 phút → clock_jump`, `khác bootId → không cờ`.
- [ ] **Step 3: Test service.**
  - `startHaul hai lần → Rejected(haulAlreadyOpen)`, `endHaul khi chưa thả → Rejected(noOpenHaul)`
  - `mẻ số tăng 1, 2, 3; hoàn tác mẻ 2 rồi thả lại vẫn là mẻ 2`
  - `saveCatch lần hai: đổi 1 loài, bỏ 1 loài → đúng 1 phiên bản sửa và 1 phiên bản xóa`
  - `chuyến đã submitted → mọi hàm ghi trả Rejected(tripSubmitted)`, `submit nối hết hàng đợi trước`
- [ ] **Step 4:** FAIL. **Step 5:** Viết. **Step 6:** PASS. **Step 7:** Commit `feat(core): hàng đợi chờ, hoàn tác 10 giây, quy tắc nhật ký`.

### Task 11: Chuyến demo và CLI

Kỹ thuật: sinh dữ liệu giả tất định: seed cho `Random`, đồng hồ và ID đều tiêm vào.

**Files:** Create `lib/src/demo/demo_trip.dart`; Modify `tool/seed_trip.dart`; Test `test/demo/demo_trip_test.dart`

**Interfaces:**
- Produces:
  - `Future<String> generateDemoTrip(LogbookDatabase db, {required ChainKeyStore keys, required FileStore files, int seed = 42, int days = 15, int skewMinutes = 0, required int startMs})` → tripId.
  - `Future<int> tamperDemo(LogbookDatabase db, String tripId)` → seq bị sửa.
  - CLI: `dart run tool/seed_trip.dart --seed 42 --days 15 [--tamper] [--skew 30] --out demo.sqlite` (khóa HMAC cố định dành cho demo; file kèm thư mục `demo.sqlite.files/`).

Ghi qua `LogbookService` và `PendingQueue`, không insert thẳng. Tham số: tàu `DEMO-Biển Xanh`, lưới rê 16 000 mm, 4 thuyền viên, `QNg-99999-TS`; cảng Quy Nhơn đi và về; 2–4 mẻ/ngày, ngâm 3–8 giờ, chủ yếu ban đêm; 6–10 loài mã nội bộ (`vn:ca_thu`, ...), 50–600 kg/mẻ phân phối lệch; 1 rùa biển thả sống; 1 chuyển tải; 3 mẻ sửa sản lượng; ảnh chữ ký PNG cố định. Vị trí mẻ trong hộp vĩ độ 12.5–15.0, kinh độ 110.3–111.5 (toàn biển, không chạm Hoàng Sa). Không sinh track point (bản 2).

- [ ] **Step 1: Test.**
  - `cùng seed và startMs → record_hash cuối giống nhau`, `khác seed → khác`
  - `15 ngày: mỗi ngày đi biển 2–4 mẻ; mỗi mẻ 50 000–600 000 g; mọi vị trí trong hộp`
  - `đúng 1 sự kiện nguy cấp, 1 chuyển tải, 3 mẻ có phiên bản sửa`
  - `verify → ChainOk, hàng đợi rỗng`
  - `tamperDemo → ChainBroken(đúng seq trả về)`
  - `skewMinutes 30 → có mục mang cờ clock_skew`
- [ ] **Step 2:** FAIL. **Step 3:** Viết. **Step 4:** PASS.
- [ ] **Step 5:** `dart run tool/seed_trip.dart --seed 42 --days 15 --out <thư mục tạm>/demo.sqlite` → in số mẻ, tổng kg, `chain: ok`; thêm `--tamper` → in `chain: broken at seq N`.
- [ ] **Step 6:** Commit `feat(core): sinh chuyến demo và CLI`.

---

## Trước mốc 3

### Task 12: Spike giờ GPS trên máy Android thật (cần user cắm máy)

**Files:** Create `docs/superpowers/spikes/2026-gio-gps.md`. Code spike nằm trong thư mục tạm, không vào repo.

- [ ] **Step 1:** App spike: `geolocator` với `AndroidSettings(forceLocationManager: true)` và `false`; in `position.timestamp`, `DateTime.now()`, độ lệch.
- [ ] **Step 2:** Đo ngoài trời, từng kịch bản: giờ tự động; chế độ máy bay + giờ máy chỉnh lùi 1 ngày; khởi động lại máy rồi chỉnh giờ khi chưa có mạng.
- [ ] **Step 3:** Ghi số đo và kết luận. Đạt: với LocationManager, `timestamp` không đổi theo giờ máy. Không đạt: thử platform channel đọc thẳng `GPS_PROVIDER`; vẫn theo giờ máy thì Android dùng `time_source = device` như iOS, sửa mục "Giờ đáng tin" trong spec và báo user.
- [ ] **Step 4:** Commit `docs: kết quả spike giờ GPS`.

Sau task này viết kế hoạch mốc 3.
