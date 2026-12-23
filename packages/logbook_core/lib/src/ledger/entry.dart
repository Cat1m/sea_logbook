import 'package:logbook_core/src/db/database.dart';

typedef LedgerEntry = LedgerRow;

enum EntityType {
  trip('trip'),
  fishingOperation('fishing_operation'),
  catchItem('catch_item'),
  protectedSpeciesEvent('protected_species_event'),
  transshipment('transshipment'),
  transshipmentItem('transshipment_item'),
  note('note'),
  vesselSnapshot('vessel_snapshot', source: 'vessel'),
  personSnapshot('person_snapshot', source: 'person'),
  gearSpecSnapshot('gear_spec_snapshot', source: 'gear_spec');

  const EntityType(this.wire, {this.source});

  final String wire;

  /// Bảng hồ sơ mà bản chụp lấy cột từ đó; null với loại có bảng hiện tại.
  final String? source;

  bool get hasCurrentTable => source == null;

  String get table => source ?? wire;

  static EntityType fromWire(String wire) => values.firstWhere(
    (type) => type.wire == wire,
    orElse: () => throw FormatException('loại bản ghi lạ', wire),
  );
}

class Change {
  const Change({
    required this.type,
    required this.entityId,
    required this.tripId,
    required this.patch,
    this.delete = false,
  });

  factory Change.fromJson(Map<String, Object?> json) => Change(
    type: EntityType.fromWire(json['type']! as String),
    entityId: json['entity_id']! as String,
    tripId: json['trip_id']! as String,
    patch: (json['patch']! as Map).cast<String, Object?>(),
    delete: json['delete']! as bool,
  );

  final EntityType type;
  final String entityId;
  final String tripId;
  final Map<String, Object?> patch;
  final bool delete;

  Map<String, Object?> toJson() => {
    'type': type.wire,
    'entity_id': entityId,
    'trip_id': tripId,
    'patch': patch,
    'delete': delete,
  };
}

/// Ảnh chụp đồng hồ tường và đồng hồ đơn điệu cùng một lúc.
class ClockMark {
  const ClockMark({
    required this.wallMs,
    required this.elapsedMs,
    required this.bootId,
  });

  factory ClockMark.fromJson(Map<String, Object?> json) => ClockMark(
    wallMs: json['wall_ms']! as int,
    elapsedMs: json['elapsed_ms']! as int,
    bootId: json['boot_id']! as String,
  );

  final int wallMs;
  final int elapsedMs;
  final String bootId;

  Map<String, Object?> toJson() => {
    'wall_ms': wallMs,
    'elapsed_ms': elapsedMs,
    'boot_id': bootId,
  };
}

class Meta {
  const Meta({
    required this.recordedAtDeviceMs,
    this.recordedAtGpsMs,
    required this.tzOffsetMin,
    this.locationAccuracyMm,
    required this.deviceId,
    required this.authorId,
    this.clock,
    this.flags = const [],
  });

  factory Meta.fromJson(Map<String, Object?> json) {
    final clock = json['clock'] as Map?;
    return Meta(
      recordedAtDeviceMs: json['recorded_at_device_ms']! as int,
      recordedAtGpsMs: json['recorded_at_gps_ms'] as int?,
      tzOffsetMin: json['tz_offset_min']! as int,
      locationAccuracyMm: json['location_accuracy_mm'] as int?,
      deviceId: json['device_id']! as String,
      authorId: json['author_id']! as String,
      clock: clock == null
          ? null
          : ClockMark.fromJson(clock.cast<String, Object?>()),
      flags: (json['flags']! as List).cast<String>(),
    );
  }

  final int recordedAtDeviceMs;
  final int? recordedAtGpsMs;
  final int tzOffsetMin;
  final int? locationAccuracyMm;
  final String deviceId;
  final String authorId;
  final ClockMark? clock;
  final List<String> flags;

  Map<String, Object?> toJson() => {
    'recorded_at_device_ms': recordedAtDeviceMs,
    'recorded_at_gps_ms': recordedAtGpsMs,
    'tz_offset_min': tzOffsetMin,
    'location_accuracy_mm': locationAccuracyMm,
    'device_id': deviceId,
    'author_id': authorId,
    'time_source': recordedAtGpsMs == null ? 'device' : 'gps',
    'clock': clock?.toJson(),
    'flags': flags,
  };
}
