# Thiết kế: Nhật ký biển (`sea_logbook`), bản 1 offline

## Context

- **Nguồn:** `D:\Downloads\Spec App nhật ký khai thác offline (E-logbook).pdf` (23 trang, 21/12/2026).
- **Mục đích:** side project cho CV, phát hành thật trên Google Play và App Store.
- **Vấn đề app giải:** thuyền trưởng ghi nhật ký giữa biển 10–20 ngày không mạng; dữ liệu phải bền và sửa ngầm phải lộ ra.
- **Không phải:** app nhà nước, không nộp hồ sơ thay eCDT.
- Tài liệu này là **thiết kế cần duyệt**. Duyệt xong mới viết kế hoạch code chi tiết, rồi mới tạo project.

## Bạn đã chọn

| Việc | Quyết định |
|---|---|
| Bản đầu lên store | Chỉ offline, chưa đăng nhập, chưa đồng bộ |
| Cách lưu | Sổ cái chỉ ghi thêm + bảng hiện tại |
| Hành trình 15 phút | Để bản sau; bản 1 lấy GPS khi bấm Thả, Thu, ghi sự kiện |
| iOS | Chưa có Mac, iPhone hay tài khoản Apple → Android trước, iOS qua CI macOS |
| Tên | Nhật ký biển / Sea Logbook, repo `sea_logbook`, ID `io.github.cat1m.sealogbook` |

## Phạm vi

**Có trong bản 1:** hồ sơ tàu, xuất/cập bến kèm chữ ký, Thả/Thu, nhập sản lượng, loài nguy cấp, chuyển tải, ghi chú kèm ảnh,
lịch sử sửa, kiểm chuỗi hash, bản đồ và tổng hợp chuyến, xuất ZIP (JSON/CSV/PDF), chuyến demo, vi/en, chế độ đêm.

**Bản 2:** đăng nhập OTP, đồng bộ Supabase, web chủ tàu, hành trình 15 phút. **Sau nữa:** giọng nói, nhiều máy, gói quốc gia
thứ hai, UN/FLUX, `fishing_zone`/`zone_code` (cần tọa độ tuyến bờ, tuyến lộng).

**Coi là thất bại dù app chạy được:** mất một mẻ đã bấm Lưu; báo "bị can thiệp" oan; người dùng tưởng đây là app nhà nước.

## Các cách lưu đã cân nhắc

| Cách | Được | Mất |
|---|---|---|
| **A. Sổ cái + bảng hiện tại (chọn)** | Hash, lịch sử và đồng bộ sau này nằm một chỗ; ID mẻ không đổi khi sửa | Dữ liệu ở hai nơi, phải đối chiếu |
| B. Mỗi bảng giữ phiên bản (sát spec) | Một nơi lưu | Sản lượng trỏ về ID mẻ cũ; chuỗi thiếu thứ tự; truy vấn nào cũng phải lọc |
| C. Bảng thường + audit log | Dễ viết | Ghi đè bản gốc, chống sửa yếu |

## Kiến trúc

```
sea_logbook/                 (pub workspace)
  packages/logbook_core/     Dart thuần: Drift DB, sổ cái, hash, đổi đơn vị/tọa độ, xuất ZIP+PDF, sinh chuyến demo
  lib/src/app|features|kits|core   Flutter: màn hình, GPS, chữ ký, ảnh, chia sẻ
  assets/packs/vn/           gói quốc gia: loài, ngư cụ, vùng biển, mã tỉnh (JSON có version, source_ref)
  tool/                      seed_trip.dart, check_layers, check_arb, hooks
```

- `logbook_core` không phụ thuộc Flutter, nên test nhanh bằng `dart test` và `dart run tool/seed_trip.dart` chạy được trên PC.
- State: Cubit + get_it/injectable + go_router, như repo tham khảo. Cubit chỉ biết interface repository.
- Repository trả kết quả bằng sealed class của Dart 3, không kéo `dartz` sang.

**Lấy từ `D:\my_project\flutter\flutter_clean_arch_demo`:** `tool/check_layers.dart`, `tool/layer_rules.dart`, `tool/hooks/`,
`.claude/settings.json`, `analysis_options.yaml`, `.github/workflows/ci.yaml` (bỏ phần Rust), `core/logging`, `core/ui/theme`,
`core/navigation`, font Roboto, cách ký release trong `android/app/build.gradle.kts`.
**Không lấy:** `core/network`, `core/auth`, Error Bus, Rust, Firebase, Syncfusion.

## Sổ cái và chuỗi hash

Kỹ thuật: **event sourcing thu gọn** + **hash chain**. Bảng `ledger`:

`entry_id` (UUID v7) · `trip_id` · `seq` · `entity_type` · `entity_id` · `version` · `supersedes_id` · `is_deleted` · `body` · `prev_hash` · `record_hash`

- `body` là canonical JSON của toàn bộ bản ghi và trường hệ thống. Lưu nguyên chuỗi đã hash; kiểm tra thì hash lại đúng chuỗi đó.
- `record_hash = SHA256(prev_hash || body)`; mục đầu dùng `prev_hash = SHA256(trip_id)`. `UNIQUE(trip_id, seq)`.
- Trigger SQLite chặn `UPDATE`/`DELETE` trên `ledger`.
- **Không dùng số thực:** khối lượng lưu gram, tọa độ lưu phần triệu độ, số đo khác lưu phần nghìn đơn vị, đều là số nguyên.
  File xuất đổi lại đúng tên và đơn vị trong spec.
- Mỗi lần ghi: thêm mục sổ cái + cập nhật bảng hiện tại + cập nhật đầu chuỗi, trong **một transaction**, SQLite WAL + `synchronous=FULL`.
- Hồ sơ tàu và người nằm ngoài chuyến, nên lúc xuất bến chụp một bản vào chuỗi của chuyến.
- Ảnh và chữ ký là file; sổ cái giữ SHA-256 của file.

**Lỗ hổng spec chưa nói:** SHA-256 không có khóa, nên người sửa được file có thể tính lại cả chuỗi hoặc cắt bớt đuôi. Bản 1 thêm
**HMAC đầu chuỗi** (`trip_id`, `seq`, `hash`) với khóa trong Keystore/Keychain. Mất khóa thì báo "không xác minh được", không báo
"bị can thiệp". Neo chắc hơn (server giữ hash) thuộc bản 2, README ghi rõ giới hạn này.

**Kiểm tra** khi mở chuyến và trước khi xuất: `seq` liên tục → hash đúng → HMAC đầu chuỗi → bảng hiện tại khớp sổ cái → hash file ảnh.
Trả về mục sai đầu tiên.

## Lưu ngay nhưng vẫn hoàn tác được 10 giây

Kỹ thuật: **hàng đợi chờ bền** (`pending_write`, vào trước ra trước), tách "đã lưu xuống đĩa" khỏi "đã nối vào chuỗi".

1. Bấm **Thả**: ghi ngay một dòng chờ có giờ bấm; màn hình hiện "Mẻ 7 đang thả" và nút Hoàn tác.
2. GPS tìm tối đa 20 giây, điền vị trí tốt nhất vào dòng chờ.
3. Đủ 10 giây và GPS đã xong hoặc hết giờ → nối vào chuỗi, theo đúng thứ tự.
4. App bị tắt giữa chừng → mở lại thì nối nốt các dòng chờ; thiếu vị trí thì gắn cờ `no_position`, nhập bổ sung sau thành phiên bản 2.
5. Hoàn tác chỉ áp dụng cho dòng chờ mới nhất; dòng bị hủy không vào chuỗi.
6. Xuất file, cập bến hoặc đánh dấu đã nộp → nối hết hàng đợi trước.

## Giờ đáng tin

| | Android | iOS |
|---|---|---|
| Nguồn | Giờ của điểm đọc thẳng từ `GPS_PROVIDER` qua platform channel | Giờ máy, `time_source = device` |
| Lệch quá 5 phút | cờ `clock_skew` | không so được với vệ tinh |
| Chỉnh giờ khi đang bật máy | cờ `clock_jump` | cờ `clock_jump` |

- `clock_jump`: so mức thay đổi của giờ máy với đồng hồ đếm từ lúc khởi động (platform channel nhỏ). Máy khởi động lại thì đặt mốc mới.
- Đã đo trên Pixel 7a (`docs/superpowers/spikes/2026-gio-gps.md`): `position.timestamp` của `geolocator` đi theo đồng hồ máy
  vì plugin dùng fused provider trên Android 12+. Không có điểm từ `GPS_PROVIDER` thì để trống giờ GPS.
- Vi phạm thứ tự thời gian: vẫn cho lưu, gắn cờ `time_order`.

## Chỗ lệch khác so với từ điển dữ liệu

- `position_source` và `sea_area_code` tách riêng cho lúc thả và lúc thu, vì hai lần có thể khác nguồn.
- `national_id` mã hóa AES-GCM, khóa trong Keystore/Keychain, **không vào sổ cái**; chỉ xuất khi bật tùy chọn.
- Chưa có `outbox`, `sync_status`: bản 2 chỉ cần nhớ đã gửi tới mục sổ cái nào. Cảnh báo "chưa đồng bộ 7 ngày" đổi thành
  "chuyến chưa xuất file sao lưu", vì bản 1 mất máy là mất dữ liệu.
- Số chuyến tự tăng theo tàu và năm (theo giờ địa phương lúc xuất bến), người dùng sửa được.
- Tàu dưới 6 m: PDF và gói xuất bỏ phần sản lượng, đúng phạm vi spec.

## Màn hình

```
┌──────────────────────────┐   1. Lần đầu: ngôn ngữ, lưu ý, tạo tàu / thử demo
│ DEMO-Biển Xanh   ⚙ Cài đặt│   2. Hồ sơ tàu
│ Chuyến 06 · ngày 4       │   3. Trang chính
│ Hôm nay: 2 mẻ · 420 kg   │   4. Xuất bến / Cập bến (ký tên)
│ ⚠ Mẻ 6 chưa có sản lượng │   5. Nhập sản lượng: lưới loài + bàn phím số
│ [Ghi sự kiện] [Tổng hợp] │   6. Ghi sự kiện
├──────────────────────────┤   7. Tổng hợp: bản đồ, bảng, cảnh báo, xuất file
│    ⬇  THẢ  (mẻ 7)        │   Phụ: chi tiết mẻ + lịch sử sửa, Cài đặt
├──────────────────────────┤
│    ⬆  THU  (mờ khi chưa thả)│
└──────────────────────────┘
```

- Giữ mọi quy tắc UX của spec: vùng bấm 64 dp, chữ 18 sp, số 32 sp, icon luôn kèm chữ, không vuốt ẩn, không nhấn giữ.
- **Loài:** khoảng 30 loài thương mại + 9 mục loài nguy cấp nêu trong spec. Mã ASFIS lấy từ file FAO, không tự đặt; chưa khớp thì để trống.
  Hình minh họa là hình bóng SVG tự vẽ theo nhóm, tránh ảnh không rõ license.
- **Bản đồ:** `flutter_map` + đường bờ Natural Earth (public domain) đóng gói sẵn, không cần tải tile. Không vẽ biên giới;
  phải có và ghi nhãn đúng Hoàng Sa, Trường Sa; kiểm tra bằng mắt trước khi phát hành.

## Xuất file

Đủ các file ở mục "Xuất dữ liệu" của spec. `schema.json` và header CSV sinh từ **một** bảng mô tả trường trong `logbook_core`;
test đối chiếu bảng này với cột Drift. Chuỗi gãy vẫn xuất được, `manifest.json` ghi rõ và PDF in "Chưa xác thực".
Xuất chạy trong isolate để không đứng màn hình.

## Chuyến demo

Bộ sinh nằm trong `logbook_core`, nhận seed, đồng hồ và bộ sinh ID giả để cùng seed ra cùng chuyến. Hai đường gọi:
- CLI trên PC: `dart run tool/seed_trip.dart --seed 42 --days 15 [--tamper] [--skew 30] --out demo.sqlite`
- Trong app: nút "Thử chuyến demo" (có trong bản release cho người duyệt store); giả lập sửa ngầm chỉ có ở màn hình demo.

Dữ liệu demo luôn mang nhãn DEMO và xóa được riêng: app mở một database riêng (`demo.sqlite`, thư mục file riêng), xóa demo là
xóa file. Lõi từ chối sinh demo vào database đã có dữ liệu.

## Phát hành: các lỗi hay dính

- **Google Play:** tài khoản cá nhân tạo sau 13/11/2023 cần 12 người thử liên tục 14 ngày → tìm người thử từ mốc 3, đừng đợi cuối.
- **Mạo nhận nhà nước:** ghi "dự án độc lập, không thuộc cơ quan nhà nước" trong app và mô tả store.
- **Quyền:** chỉ xin vị trí khi dùng app; xử lý từ chối, vị trí gần đúng, tắt GPS (đều nhập tay được).
- **Bảo mật:** trang privacy policy; khai "không thu thập dữ liệu" phải đúng, nên bản 1 không gắn analytics hay crash SDK.
- **Sao lưu Android:** tắt auto backup, vì khôi phục database mà thiếu khóa Keystore sẽ hỏng phần mã hóa.
- **Khóa ký:** giữ bản sao upload key ngoài máy, không commit.
- **iOS:** CI macOS build không ký từ mốc 1. TestFlight cần tài khoản Apple Developer trả phí và một iPhone để thử GPS, Keychain.

## Các mốc

| Mốc | Kết quả kiểm được |
|---|---|
| 0. Spike | Đo giờ GPS trên máy Android thật; Drift chạy được cả trong `dart run` lẫn app |
| 1. Khung | Project, DI, theme, ARB, hooks, CI xanh cho Android và iOS không ký |
| 2. Lõi | Sổ cái, hash, HMAC, hàng đợi chờ, kiểm chuỗi, bộ sinh demo + CLI |
| 3. Luồng chính | Hồ sơ tàu → xuất bến → Thả → Thu → sản lượng → cập bến, dùng được ở chế độ máy bay |
| 4. Đủ Mẫu 01 | Loài nguy cấp, chuyển tải, ảnh, sửa và lịch sử, tổng hợp, bản đồ, cảnh báo |
| 5. Xuất | ZIP, CSV, PDF, schema, README song ngữ |
| 6. Phát hành | Closed testing Play, video 60 giây, README cho nhà tuyển dụng; TestFlight khi có tài khoản Apple |

## Kiểm chứng

Mỗi phần viết test trước, thấy fail đúng lý do rồi mới viết code. Test có tên theo kịch bản:

- `tắt app ngay sau Lưu → mở lại còn bản ghi, chuỗi hợp lệ` (đóng DB file giữa chừng rồi mở lại)
- `hoàn tác trong 10 giây → sổ cái không có dấu vết`
- `sửa ngầm mục 41 → báo đúng mục 41`; `cắt đuôi chuỗi → bị phát hiện`; `mất khóa → không báo can thiệp`
- `sửa bảng hiện tại mà không qua sổ cái → bị phát hiện`
- `bấm Thu khi GPS của Thả chưa xong → vẫn đúng thứ tự`
- `chuyến đã nộp → không sửa được`; `giờ máy lùi 1 ngày → có cờ`
- `tổng catch_wide.csv = tổng PDF = tổng app`; `độ-phút đổi ngược lệch < 0,01 phút`
- Golden test trang chính và màn nhập sản lượng, vi và en; `tool/check_arb.dart` báo lệch khóa

**CI:** build_runner không lệch, `flutter analyze`, `check_layers`, `check_arb`, `dart test`, `flutter test`, build APK, build iOS không ký.

**Trên máy Android thật:** kịch bản video 60 giây của spec trừ bước đồng bộ; rút app khỏi RAM ngay sau Lưu; ghi một mẻ dưới 30 giây;
đọc ngoài nắng; mở CSV bằng Excel; đưa gói ZIP cho AI điền Mẫu số 03. Các mục nghiệm thu về server chuyển sang bản 2.

## Tôi tự quyết, bạn xem có ổn không

1. Tách `logbook_core` thành package Dart thuần.
2. Lưu số nguyên thay cho số thập phân 6 chữ số.
3. Thêm HMAC đầu chuỗi và cờ `clock_jump`.
4. Bản đồ nền là đường bờ đóng gói sẵn, không phải vector tile.
5. Khoảng 30 loài thay vì toàn bộ danh mục Phụ lục III (số hiệu thông tư còn chưa rõ).

## Sau khi duyệt

1. Tạo `D:\my_project\flutter\sea_logbook`, `git init`, lưu tài liệu này vào `docs/superpowers/specs/2026-12-22-sea-logbook-design.md`.
2. Dùng skill `superpowers:writing-plans` viết kế hoạch chi tiết cho mốc 0–2; các mốc sau viết khi tới, dựa trên kết quả spike.
3. Tạo repo GitHub và `.agent_chien/`: hỏi bạn trước.

Phiên bản đã tra trên pub.dev 22/12/2026, chạy với Flutter 3.47.8 / Dart 3.13.7: drift 2.36.0, sqlite3 3.9.3, geolocator 14.2.0,
flutter_map 8.4.0, go_router 18.2.1, pdf 3.14.0, archive 4.7.1, share_plus 13.3.1, flutter_secure_storage 11.2.0. Riêng flutter_bloc 9.1.4
cần Dart 3.14 nên dùng bản 9.x thấp hơn.

## Nguồn tra cứu

- [Google: yêu cầu thử nghiệm với tài khoản cá nhân mới](https://support.google.com/googleplay/android-developer/answer/14151465?hl=en)
- [Google: vị trí nền](https://support.google.com/googleplay/android-developer/answer/9799150?hl=en) · [khai báo foreground service](https://support.google.com/googleplay/android-developer/answer/13392821)
- [Apple: CLLocation.timestamp](https://developer.apple.com/documentation/corelocation/cllocation/timestamp.md) · [thảo luận về giờ vệ tinh](https://developer.apple.com/forums/thread/70620) (diễn đàn, chưa phải xác nhận chính thức)
- [geolocator](https://pub.dev/documentation/geolocator/latest/)
