# Nhật ký biển (Sea Logbook)

[English](README.md)

Nhật ký khai thác thủy sản chạy offline, viết bằng Flutter. Thuyền trưởng đi biển 10–20 ngày không có mạng; bản ghi
phải còn nguyên dù app bị tắt giữa chừng, và sửa ngầm dữ liệu phải bị phát hiện.

> Dự án cá nhân, độc lập. **Không** phải app của cơ quan nhà nước và không thay thế nhật ký điện tử chính thức.

## Đang ở đâu

| | |
|---|---|
| Đã xong | Khung dự án, thư viện lõi (sổ cái, chuỗi hash, hàng đợi chờ, kiểm chuỗi, chuyến demo), đo giờ GPS |
| Kế tiếp | Màn hình chính: hồ sơ tàu, xuất bến, thả và thu, nhập sản lượng, cập bến |
| Sau đó | Bản đồ, xuất file (ZIP / CSV / PDF), phát hành, đồng bộ |

App chưa có màn hình ghi nhật ký. Phần lõi hiện được kiểm bằng test và lệnh demo.
Android đã thử trên Pixel 7a; iOS mới chỉ build trên CI, chưa chạy trên máy thật.

## Bảo vệ dữ liệu

```
bấm ──> pending_write ──(10 s hoàn tác, 20 s chờ GPS)──> ledger (chỉ ghi thêm) ──> bảng hiện tại
                                                          │
                              record_hash = SHA-256(prev_hash + canonical JSON)
                              đầu chuỗi   = HMAC-SHA256, khóa nằm ngoài database
```

- Bấm là ghi xuống đĩa ngay, app bị tắt vẫn còn, và vẫn hoàn tác được trước khi vào chuỗi.
- Sổ cái chỉ ghi thêm (trigger SQLite chặn sửa, xóa). Sửa một bản ghi là thêm phiên bản mới.
- Bộ kiểm chuỗi soát thứ tự, liên kết, hash, đầu chuỗi, bảng hiện tại so với sổ cái, file đính kèm, rồi báo mục sai
  đầu tiên.
- Mất khóa thì báo "không xác minh được", không báo "bị can thiệp".

### Giới hạn

- Neo chỉ nằm trên máy: xóa cả chuyến hoặc khôi phục database cũ thì không phát hiện được.
- Kho khóa lỗi một lần giữa chuyến thì chuyến đó mãi "không xác minh được".

## Một phát hiện

Trên Android 12+, `geolocator` dùng fused provider kể cả khi đặt `forceLocationManager: true`, nên
`Position.timestamp` chạy theo giờ máy. Đọc thẳng `GPS_PROVIDER` thì giữ đúng giờ thật:
[số đo](docs/superpowers/spikes/2026-gio-gps.md).

## Chạy thử

Flutter 3.47.8.

```sh
flutter pub get
flutter run

# sinh chuyến demo 15 ngày, rồi một bản có một mục bị sửa ngầm
dart run tool/seed_trip.dart --out demo.sqlite
dart run tool/seed_trip.dart --out tampered.sqlite --tamper

dart test packages/logbook_core
flutter test
```

## Giấy phép

[MIT](LICENSE)
