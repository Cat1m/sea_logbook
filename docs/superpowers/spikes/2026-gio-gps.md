# Spike: giờ GPS trên Android (22/12/2026)

## Câu hỏi

Giờ của điểm vị trí có độc lập với đồng hồ máy không? Nếu không thì `clock_skew` vô nghĩa.

## Cách đo

Pixel 7a, Android 17 (API 37), `geolocator` 14.2.0 / `geolocator_android` 5.3.1. Mỗi lần bấm đo ba nguồn:

- **A:** `geolocator`, `forceLocationManager: false`
- **B:** `geolocator`, `forceLocationManager: true`
- **C:** platform channel Kotlin, `LocationManager.GPS_PROVIDER`

Độ lệch = giờ của điểm trừ giờ máy lúc nhận. Đo ngoài trời, chế độ máy bay ở hai lần chỉnh giờ.

## Kết quả

| Kịch bản | A | B | C |
|---|---|---|---|
| Giờ tự động | -2 s | 0 s | -1 s |
| Giờ máy lùi 1 ngày | -2 s | 0 s | **+86398 s** |
| Khởi động lại, giờ máy lùi 2 ngày | -3 s | 0 s | **+172799 s** |

A và B đi theo đồng hồ máy: vặn giờ lùi thì giờ "GPS" lùi theo. C giữ đúng giờ thật.

Nguyên nhân: `determineProvider` trong `LocationManagerClient.java` chọn `FUSED_PROVIDER` trên Android 12+ với mọi độ chính xác
trừ `lowest`, kể cả khi `forceLocationManager: true`.

## Kết luận

- Android **không** dùng `position.timestamp` của `geolocator` làm giờ GPS. `recorded_at_gps_ms` phải lấy từ `GPS_PROVIDER`.
- Không có điểm từ `GPS_PROVIDER` thì để `recorded_at_gps_ms` trống, không lấy giờ fused thay vào.
- Lõi không phải sửa: `Fix.gpsTimeMs` đã tùy chọn.

## Giới hạn

- Mới đo một máy. Chip định vị khác có thể khác; đo lại khi có người thử ở mốc 3.
- App giả vị trí có thể giả cả giờ; chưa thử.
- iOS chưa đo (chưa có máy).

## Đoạn đọc `GPS_PROVIDER` đã chạy được

```kotlin
val listener = object : LocationListener {
    override fun onLocationChanged(location: Location) {
        manager.removeUpdates(this)
        val ageMs = (SystemClock.elapsedRealtimeNanos() - location.elapsedRealtimeNanos) / 1_000_000
        result.success(mapOf("time" to location.time, "device" to System.currentTimeMillis(), "ageMs" to ageMs))
    }
}
manager.requestLocationUpdates(LocationManager.GPS_PROVIDER, 0L, 0f, listener, Looper.getMainLooper())
```

Bản thật ở mốc 3 cần thêm: timeout, hủy khi màn hình đóng, xử lý thiếu quyền và GPS tắt.
