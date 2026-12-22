# Sea Logbook (Nhật ký biển)

[Tiếng Việt](README.vi.md)

An offline fishing logbook built with Flutter. A skipper spends 10–20 days at sea with no network; every record must
survive the app being killed, and silent edits to the data must be detectable.

> Independent side project. It is **not** a government app and does not replace any official electronic logbook.

## Status

| | |
|---|---|
| Done | Project skeleton, core library (ledger, hash chain, pending queue, verifier, demo trip), GPS time spike |
| Next | Main screens: vessel profile, departure, set and haul, catch entry, arrival |
| Later | Map, export (ZIP / CSV / PDF), store release, sync |

The app itself has no logbook screens yet. The core is exercised by tests and by the demo command below.
Android is tested on a Pixel 7a; iOS is only built in CI, never run on a device.

## How data is protected

```
press ──> pending_write ──(10 s undo, 20 s GPS wait)──> ledger (append-only) ──> current tables
                                                          │
                              record_hash = SHA-256(prev_hash + canonical JSON)
                              chain head  = HMAC-SHA256, key kept outside the database
```

- A press is written to disk immediately, so it survives the app being killed, and can still be undone before it
  enters the chain.
- The ledger is append-only (enforced by SQLite triggers). Editing a record adds a new version.
- The verifier checks sequence, links, hashes, chain head, current tables against the ledger, and attached files.
  It reports the first broken entry.
- A lost key is reported as "cannot verify", not as "tampered".

### Known limits

- The anchor is local only. Deleting a whole trip, or restoring an older copy of the database, is not detected.
- If the key store fails once during a trip, that trip stays "cannot verify".

## A finding worth sharing

On Android 12+, `geolocator` uses the fused provider even with `forceLocationManager: true`, so
`Position.timestamp` follows the device clock. Moving the clock back a day moves the "GPS time" with it. Reading
`GPS_PROVIDER` directly keeps the real time. Measurements (Vietnamese):
[docs/superpowers/spikes/2026-gio-gps.md](docs/superpowers/spikes/2026-gio-gps.md).

## Run it

Flutter 3.47.8.

```sh
flutter pub get
flutter run

# generate a 15-day demo trip, then one with a silently edited record
dart run tool/seed_trip.dart --out demo.sqlite
dart run tool/seed_trip.dart --out tampered.sqlite --tamper
```

```
hauls: 49                      hauls: 49
catch: 11281 kg                catch: 11281 kg
chain: ok (335 entries)        chain: broken at seq 173
```

## Layout

| Path | Contents |
|---|---|
| `packages/logbook_core` | Pure Dart: drift database, ledger, queue, verifier, trip and haul rules |
| `lib/` | Flutter app: DI (get_it + injectable), go_router, theme, vi/en strings |
| `tool/` | Demo generator, layer-dependency check, translation-key check |
| `docs/superpowers` | Design, plan and spike notes (Vietnamese) |

## Tests

```sh
dart test packages/logbook_core
flutter test
```

## License

[MIT](LICENSE)
