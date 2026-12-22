// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class Trip extends Table with TableInfo<Trip, TripData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Trip(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _vesselIdMeta = const VerificationMeta(
    'vesselId',
  );
  late final GeneratedColumn<String> vesselId = GeneratedColumn<String>(
    'vessel_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _masterIdMeta = const VerificationMeta(
    'masterId',
  );
  late final GeneratedColumn<String> masterId = GeneratedColumn<String>(
    'master_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _tripNoInYearMeta = const VerificationMeta(
    'tripNoInYear',
  );
  late final GeneratedColumn<int> tripNoInYear = GeneratedColumn<int>(
    'trip_no_in_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _logbookCodeMeta = const VerificationMeta(
    'logbookCode',
  );
  late final GeneratedColumn<String> logbookCode = GeneratedColumn<String>(
    'logbook_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _logbookBookNoMeta = const VerificationMeta(
    'logbookBookNo',
  );
  late final GeneratedColumn<String> logbookBookNo = GeneratedColumn<String>(
    'logbook_book_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _mainGearCodeMeta = const VerificationMeta(
    'mainGearCode',
  );
  late final GeneratedColumn<String> mainGearCode = GeneratedColumn<String>(
    'main_gear_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _crewCountMeta = const VerificationMeta(
    'crewCount',
  );
  late final GeneratedColumn<int> crewCount = GeneratedColumn<int>(
    'crew_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _departurePortMeta = const VerificationMeta(
    'departurePort',
  );
  late final GeneratedColumn<String> departurePort = GeneratedColumn<String>(
    'departure_port',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _departureTimeMsMeta = const VerificationMeta(
    'departureTimeMs',
  );
  late final GeneratedColumn<int> departureTimeMs = GeneratedColumn<int>(
    'departure_time_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _arrivalPortMeta = const VerificationMeta(
    'arrivalPort',
  );
  late final GeneratedColumn<String> arrivalPort = GeneratedColumn<String>(
    'arrival_port',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _arrivalTimeMsMeta = const VerificationMeta(
    'arrivalTimeMs',
  );
  late final GeneratedColumn<int> arrivalTimeMs = GeneratedColumn<int>(
    'arrival_time_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _mainFishingGroundsMeta =
      const VerificationMeta('mainFishingGrounds');
  late final GeneratedColumn<String> mainFishingGrounds =
      GeneratedColumn<String>(
        'main_fishing_grounds',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _submittedAtMsMeta = const VerificationMeta(
    'submittedAtMs',
  );
  late final GeneratedColumn<int> submittedAtMs = GeneratedColumn<int>(
    'submitted_at_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _masterSignatureSha256Meta =
      const VerificationMeta('masterSignatureSha256');
  late final GeneratedColumn<String> masterSignatureSha256 =
      GeneratedColumn<String>(
        'master_signature_sha256',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    vesselId,
    masterId,
    tripNoInYear,
    logbookCode,
    logbookBookNo,
    mainGearCode,
    crewCount,
    departurePort,
    departureTimeMs,
    arrivalPort,
    arrivalTimeMs,
    mainFishingGrounds,
    status,
    submittedAtMs,
    masterSignatureSha256,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trip';
  @override
  VerificationContext validateIntegrity(
    Insertable<TripData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('vessel_id')) {
      context.handle(
        _vesselIdMeta,
        vesselId.isAcceptableOrUnknown(data['vessel_id']!, _vesselIdMeta),
      );
    }
    if (data.containsKey('master_id')) {
      context.handle(
        _masterIdMeta,
        masterId.isAcceptableOrUnknown(data['master_id']!, _masterIdMeta),
      );
    }
    if (data.containsKey('trip_no_in_year')) {
      context.handle(
        _tripNoInYearMeta,
        tripNoInYear.isAcceptableOrUnknown(
          data['trip_no_in_year']!,
          _tripNoInYearMeta,
        ),
      );
    }
    if (data.containsKey('logbook_code')) {
      context.handle(
        _logbookCodeMeta,
        logbookCode.isAcceptableOrUnknown(
          data['logbook_code']!,
          _logbookCodeMeta,
        ),
      );
    }
    if (data.containsKey('logbook_book_no')) {
      context.handle(
        _logbookBookNoMeta,
        logbookBookNo.isAcceptableOrUnknown(
          data['logbook_book_no']!,
          _logbookBookNoMeta,
        ),
      );
    }
    if (data.containsKey('main_gear_code')) {
      context.handle(
        _mainGearCodeMeta,
        mainGearCode.isAcceptableOrUnknown(
          data['main_gear_code']!,
          _mainGearCodeMeta,
        ),
      );
    }
    if (data.containsKey('crew_count')) {
      context.handle(
        _crewCountMeta,
        crewCount.isAcceptableOrUnknown(data['crew_count']!, _crewCountMeta),
      );
    }
    if (data.containsKey('departure_port')) {
      context.handle(
        _departurePortMeta,
        departurePort.isAcceptableOrUnknown(
          data['departure_port']!,
          _departurePortMeta,
        ),
      );
    }
    if (data.containsKey('departure_time_ms')) {
      context.handle(
        _departureTimeMsMeta,
        departureTimeMs.isAcceptableOrUnknown(
          data['departure_time_ms']!,
          _departureTimeMsMeta,
        ),
      );
    }
    if (data.containsKey('arrival_port')) {
      context.handle(
        _arrivalPortMeta,
        arrivalPort.isAcceptableOrUnknown(
          data['arrival_port']!,
          _arrivalPortMeta,
        ),
      );
    }
    if (data.containsKey('arrival_time_ms')) {
      context.handle(
        _arrivalTimeMsMeta,
        arrivalTimeMs.isAcceptableOrUnknown(
          data['arrival_time_ms']!,
          _arrivalTimeMsMeta,
        ),
      );
    }
    if (data.containsKey('main_fishing_grounds')) {
      context.handle(
        _mainFishingGroundsMeta,
        mainFishingGrounds.isAcceptableOrUnknown(
          data['main_fishing_grounds']!,
          _mainFishingGroundsMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('submitted_at_ms')) {
      context.handle(
        _submittedAtMsMeta,
        submittedAtMs.isAcceptableOrUnknown(
          data['submitted_at_ms']!,
          _submittedAtMsMeta,
        ),
      );
    }
    if (data.containsKey('master_signature_sha256')) {
      context.handle(
        _masterSignatureSha256Meta,
        masterSignatureSha256.isAcceptableOrUnknown(
          data['master_signature_sha256']!,
          _masterSignatureSha256Meta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TripData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TripData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      vesselId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vessel_id'],
      ),
      masterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}master_id'],
      ),
      tripNoInYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trip_no_in_year'],
      ),
      logbookCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logbook_code'],
      ),
      logbookBookNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logbook_book_no'],
      ),
      mainGearCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}main_gear_code'],
      ),
      crewCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}crew_count'],
      ),
      departurePort: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}departure_port'],
      ),
      departureTimeMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}departure_time_ms'],
      ),
      arrivalPort: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}arrival_port'],
      ),
      arrivalTimeMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}arrival_time_ms'],
      ),
      mainFishingGrounds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}main_fishing_grounds'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
      submittedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}submitted_at_ms'],
      ),
      masterSignatureSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}master_signature_sha256'],
      ),
    );
  }

  @override
  Trip createAlias(String alias) {
    return Trip(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class TripData extends DataClass implements Insertable<TripData> {
  final String id;
  final String tripId;
  final String? vesselId;
  final String? masterId;
  final int? tripNoInYear;
  final String? logbookCode;
  final String? logbookBookNo;
  final String? mainGearCode;
  final int? crewCount;
  final String? departurePort;
  final int? departureTimeMs;
  final String? arrivalPort;
  final int? arrivalTimeMs;
  final String? mainFishingGrounds;
  final String? status;
  final int? submittedAtMs;
  final String? masterSignatureSha256;
  const TripData({
    required this.id,
    required this.tripId,
    this.vesselId,
    this.masterId,
    this.tripNoInYear,
    this.logbookCode,
    this.logbookBookNo,
    this.mainGearCode,
    this.crewCount,
    this.departurePort,
    this.departureTimeMs,
    this.arrivalPort,
    this.arrivalTimeMs,
    this.mainFishingGrounds,
    this.status,
    this.submittedAtMs,
    this.masterSignatureSha256,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['trip_id'] = Variable<String>(tripId);
    if (!nullToAbsent || vesselId != null) {
      map['vessel_id'] = Variable<String>(vesselId);
    }
    if (!nullToAbsent || masterId != null) {
      map['master_id'] = Variable<String>(masterId);
    }
    if (!nullToAbsent || tripNoInYear != null) {
      map['trip_no_in_year'] = Variable<int>(tripNoInYear);
    }
    if (!nullToAbsent || logbookCode != null) {
      map['logbook_code'] = Variable<String>(logbookCode);
    }
    if (!nullToAbsent || logbookBookNo != null) {
      map['logbook_book_no'] = Variable<String>(logbookBookNo);
    }
    if (!nullToAbsent || mainGearCode != null) {
      map['main_gear_code'] = Variable<String>(mainGearCode);
    }
    if (!nullToAbsent || crewCount != null) {
      map['crew_count'] = Variable<int>(crewCount);
    }
    if (!nullToAbsent || departurePort != null) {
      map['departure_port'] = Variable<String>(departurePort);
    }
    if (!nullToAbsent || departureTimeMs != null) {
      map['departure_time_ms'] = Variable<int>(departureTimeMs);
    }
    if (!nullToAbsent || arrivalPort != null) {
      map['arrival_port'] = Variable<String>(arrivalPort);
    }
    if (!nullToAbsent || arrivalTimeMs != null) {
      map['arrival_time_ms'] = Variable<int>(arrivalTimeMs);
    }
    if (!nullToAbsent || mainFishingGrounds != null) {
      map['main_fishing_grounds'] = Variable<String>(mainFishingGrounds);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    if (!nullToAbsent || submittedAtMs != null) {
      map['submitted_at_ms'] = Variable<int>(submittedAtMs);
    }
    if (!nullToAbsent || masterSignatureSha256 != null) {
      map['master_signature_sha256'] = Variable<String>(masterSignatureSha256);
    }
    return map;
  }

  TripCompanion toCompanion(bool nullToAbsent) {
    return TripCompanion(
      id: Value(id),
      tripId: Value(tripId),
      vesselId: vesselId == null && nullToAbsent
          ? const Value.absent()
          : Value(vesselId),
      masterId: masterId == null && nullToAbsent
          ? const Value.absent()
          : Value(masterId),
      tripNoInYear: tripNoInYear == null && nullToAbsent
          ? const Value.absent()
          : Value(tripNoInYear),
      logbookCode: logbookCode == null && nullToAbsent
          ? const Value.absent()
          : Value(logbookCode),
      logbookBookNo: logbookBookNo == null && nullToAbsent
          ? const Value.absent()
          : Value(logbookBookNo),
      mainGearCode: mainGearCode == null && nullToAbsent
          ? const Value.absent()
          : Value(mainGearCode),
      crewCount: crewCount == null && nullToAbsent
          ? const Value.absent()
          : Value(crewCount),
      departurePort: departurePort == null && nullToAbsent
          ? const Value.absent()
          : Value(departurePort),
      departureTimeMs: departureTimeMs == null && nullToAbsent
          ? const Value.absent()
          : Value(departureTimeMs),
      arrivalPort: arrivalPort == null && nullToAbsent
          ? const Value.absent()
          : Value(arrivalPort),
      arrivalTimeMs: arrivalTimeMs == null && nullToAbsent
          ? const Value.absent()
          : Value(arrivalTimeMs),
      mainFishingGrounds: mainFishingGrounds == null && nullToAbsent
          ? const Value.absent()
          : Value(mainFishingGrounds),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
      submittedAtMs: submittedAtMs == null && nullToAbsent
          ? const Value.absent()
          : Value(submittedAtMs),
      masterSignatureSha256: masterSignatureSha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(masterSignatureSha256),
    );
  }

  factory TripData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TripData(
      id: serializer.fromJson<String>(json['id']),
      tripId: serializer.fromJson<String>(json['trip_id']),
      vesselId: serializer.fromJson<String?>(json['vessel_id']),
      masterId: serializer.fromJson<String?>(json['master_id']),
      tripNoInYear: serializer.fromJson<int?>(json['trip_no_in_year']),
      logbookCode: serializer.fromJson<String?>(json['logbook_code']),
      logbookBookNo: serializer.fromJson<String?>(json['logbook_book_no']),
      mainGearCode: serializer.fromJson<String?>(json['main_gear_code']),
      crewCount: serializer.fromJson<int?>(json['crew_count']),
      departurePort: serializer.fromJson<String?>(json['departure_port']),
      departureTimeMs: serializer.fromJson<int?>(json['departure_time_ms']),
      arrivalPort: serializer.fromJson<String?>(json['arrival_port']),
      arrivalTimeMs: serializer.fromJson<int?>(json['arrival_time_ms']),
      mainFishingGrounds: serializer.fromJson<String?>(
        json['main_fishing_grounds'],
      ),
      status: serializer.fromJson<String?>(json['status']),
      submittedAtMs: serializer.fromJson<int?>(json['submitted_at_ms']),
      masterSignatureSha256: serializer.fromJson<String?>(
        json['master_signature_sha256'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'trip_id': serializer.toJson<String>(tripId),
      'vessel_id': serializer.toJson<String?>(vesselId),
      'master_id': serializer.toJson<String?>(masterId),
      'trip_no_in_year': serializer.toJson<int?>(tripNoInYear),
      'logbook_code': serializer.toJson<String?>(logbookCode),
      'logbook_book_no': serializer.toJson<String?>(logbookBookNo),
      'main_gear_code': serializer.toJson<String?>(mainGearCode),
      'crew_count': serializer.toJson<int?>(crewCount),
      'departure_port': serializer.toJson<String?>(departurePort),
      'departure_time_ms': serializer.toJson<int?>(departureTimeMs),
      'arrival_port': serializer.toJson<String?>(arrivalPort),
      'arrival_time_ms': serializer.toJson<int?>(arrivalTimeMs),
      'main_fishing_grounds': serializer.toJson<String?>(mainFishingGrounds),
      'status': serializer.toJson<String?>(status),
      'submitted_at_ms': serializer.toJson<int?>(submittedAtMs),
      'master_signature_sha256': serializer.toJson<String?>(
        masterSignatureSha256,
      ),
    };
  }

  TripData copyWith({
    String? id,
    String? tripId,
    Value<String?> vesselId = const Value.absent(),
    Value<String?> masterId = const Value.absent(),
    Value<int?> tripNoInYear = const Value.absent(),
    Value<String?> logbookCode = const Value.absent(),
    Value<String?> logbookBookNo = const Value.absent(),
    Value<String?> mainGearCode = const Value.absent(),
    Value<int?> crewCount = const Value.absent(),
    Value<String?> departurePort = const Value.absent(),
    Value<int?> departureTimeMs = const Value.absent(),
    Value<String?> arrivalPort = const Value.absent(),
    Value<int?> arrivalTimeMs = const Value.absent(),
    Value<String?> mainFishingGrounds = const Value.absent(),
    Value<String?> status = const Value.absent(),
    Value<int?> submittedAtMs = const Value.absent(),
    Value<String?> masterSignatureSha256 = const Value.absent(),
  }) => TripData(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    vesselId: vesselId.present ? vesselId.value : this.vesselId,
    masterId: masterId.present ? masterId.value : this.masterId,
    tripNoInYear: tripNoInYear.present ? tripNoInYear.value : this.tripNoInYear,
    logbookCode: logbookCode.present ? logbookCode.value : this.logbookCode,
    logbookBookNo: logbookBookNo.present
        ? logbookBookNo.value
        : this.logbookBookNo,
    mainGearCode: mainGearCode.present ? mainGearCode.value : this.mainGearCode,
    crewCount: crewCount.present ? crewCount.value : this.crewCount,
    departurePort: departurePort.present
        ? departurePort.value
        : this.departurePort,
    departureTimeMs: departureTimeMs.present
        ? departureTimeMs.value
        : this.departureTimeMs,
    arrivalPort: arrivalPort.present ? arrivalPort.value : this.arrivalPort,
    arrivalTimeMs: arrivalTimeMs.present
        ? arrivalTimeMs.value
        : this.arrivalTimeMs,
    mainFishingGrounds: mainFishingGrounds.present
        ? mainFishingGrounds.value
        : this.mainFishingGrounds,
    status: status.present ? status.value : this.status,
    submittedAtMs: submittedAtMs.present
        ? submittedAtMs.value
        : this.submittedAtMs,
    masterSignatureSha256: masterSignatureSha256.present
        ? masterSignatureSha256.value
        : this.masterSignatureSha256,
  );
  TripData copyWithCompanion(TripCompanion data) {
    return TripData(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      vesselId: data.vesselId.present ? data.vesselId.value : this.vesselId,
      masterId: data.masterId.present ? data.masterId.value : this.masterId,
      tripNoInYear: data.tripNoInYear.present
          ? data.tripNoInYear.value
          : this.tripNoInYear,
      logbookCode: data.logbookCode.present
          ? data.logbookCode.value
          : this.logbookCode,
      logbookBookNo: data.logbookBookNo.present
          ? data.logbookBookNo.value
          : this.logbookBookNo,
      mainGearCode: data.mainGearCode.present
          ? data.mainGearCode.value
          : this.mainGearCode,
      crewCount: data.crewCount.present ? data.crewCount.value : this.crewCount,
      departurePort: data.departurePort.present
          ? data.departurePort.value
          : this.departurePort,
      departureTimeMs: data.departureTimeMs.present
          ? data.departureTimeMs.value
          : this.departureTimeMs,
      arrivalPort: data.arrivalPort.present
          ? data.arrivalPort.value
          : this.arrivalPort,
      arrivalTimeMs: data.arrivalTimeMs.present
          ? data.arrivalTimeMs.value
          : this.arrivalTimeMs,
      mainFishingGrounds: data.mainFishingGrounds.present
          ? data.mainFishingGrounds.value
          : this.mainFishingGrounds,
      status: data.status.present ? data.status.value : this.status,
      submittedAtMs: data.submittedAtMs.present
          ? data.submittedAtMs.value
          : this.submittedAtMs,
      masterSignatureSha256: data.masterSignatureSha256.present
          ? data.masterSignatureSha256.value
          : this.masterSignatureSha256,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TripData(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('vesselId: $vesselId, ')
          ..write('masterId: $masterId, ')
          ..write('tripNoInYear: $tripNoInYear, ')
          ..write('logbookCode: $logbookCode, ')
          ..write('logbookBookNo: $logbookBookNo, ')
          ..write('mainGearCode: $mainGearCode, ')
          ..write('crewCount: $crewCount, ')
          ..write('departurePort: $departurePort, ')
          ..write('departureTimeMs: $departureTimeMs, ')
          ..write('arrivalPort: $arrivalPort, ')
          ..write('arrivalTimeMs: $arrivalTimeMs, ')
          ..write('mainFishingGrounds: $mainFishingGrounds, ')
          ..write('status: $status, ')
          ..write('submittedAtMs: $submittedAtMs, ')
          ..write('masterSignatureSha256: $masterSignatureSha256')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tripId,
    vesselId,
    masterId,
    tripNoInYear,
    logbookCode,
    logbookBookNo,
    mainGearCode,
    crewCount,
    departurePort,
    departureTimeMs,
    arrivalPort,
    arrivalTimeMs,
    mainFishingGrounds,
    status,
    submittedAtMs,
    masterSignatureSha256,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TripData &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.vesselId == this.vesselId &&
          other.masterId == this.masterId &&
          other.tripNoInYear == this.tripNoInYear &&
          other.logbookCode == this.logbookCode &&
          other.logbookBookNo == this.logbookBookNo &&
          other.mainGearCode == this.mainGearCode &&
          other.crewCount == this.crewCount &&
          other.departurePort == this.departurePort &&
          other.departureTimeMs == this.departureTimeMs &&
          other.arrivalPort == this.arrivalPort &&
          other.arrivalTimeMs == this.arrivalTimeMs &&
          other.mainFishingGrounds == this.mainFishingGrounds &&
          other.status == this.status &&
          other.submittedAtMs == this.submittedAtMs &&
          other.masterSignatureSha256 == this.masterSignatureSha256);
}

class TripCompanion extends UpdateCompanion<TripData> {
  final Value<String> id;
  final Value<String> tripId;
  final Value<String?> vesselId;
  final Value<String?> masterId;
  final Value<int?> tripNoInYear;
  final Value<String?> logbookCode;
  final Value<String?> logbookBookNo;
  final Value<String?> mainGearCode;
  final Value<int?> crewCount;
  final Value<String?> departurePort;
  final Value<int?> departureTimeMs;
  final Value<String?> arrivalPort;
  final Value<int?> arrivalTimeMs;
  final Value<String?> mainFishingGrounds;
  final Value<String?> status;
  final Value<int?> submittedAtMs;
  final Value<String?> masterSignatureSha256;
  final Value<int> rowid;
  const TripCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.vesselId = const Value.absent(),
    this.masterId = const Value.absent(),
    this.tripNoInYear = const Value.absent(),
    this.logbookCode = const Value.absent(),
    this.logbookBookNo = const Value.absent(),
    this.mainGearCode = const Value.absent(),
    this.crewCount = const Value.absent(),
    this.departurePort = const Value.absent(),
    this.departureTimeMs = const Value.absent(),
    this.arrivalPort = const Value.absent(),
    this.arrivalTimeMs = const Value.absent(),
    this.mainFishingGrounds = const Value.absent(),
    this.status = const Value.absent(),
    this.submittedAtMs = const Value.absent(),
    this.masterSignatureSha256 = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TripCompanion.insert({
    required String id,
    required String tripId,
    this.vesselId = const Value.absent(),
    this.masterId = const Value.absent(),
    this.tripNoInYear = const Value.absent(),
    this.logbookCode = const Value.absent(),
    this.logbookBookNo = const Value.absent(),
    this.mainGearCode = const Value.absent(),
    this.crewCount = const Value.absent(),
    this.departurePort = const Value.absent(),
    this.departureTimeMs = const Value.absent(),
    this.arrivalPort = const Value.absent(),
    this.arrivalTimeMs = const Value.absent(),
    this.mainFishingGrounds = const Value.absent(),
    this.status = const Value.absent(),
    this.submittedAtMs = const Value.absent(),
    this.masterSignatureSha256 = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tripId = Value(tripId);
  static Insertable<TripData> custom({
    Expression<String>? id,
    Expression<String>? tripId,
    Expression<String>? vesselId,
    Expression<String>? masterId,
    Expression<int>? tripNoInYear,
    Expression<String>? logbookCode,
    Expression<String>? logbookBookNo,
    Expression<String>? mainGearCode,
    Expression<int>? crewCount,
    Expression<String>? departurePort,
    Expression<int>? departureTimeMs,
    Expression<String>? arrivalPort,
    Expression<int>? arrivalTimeMs,
    Expression<String>? mainFishingGrounds,
    Expression<String>? status,
    Expression<int>? submittedAtMs,
    Expression<String>? masterSignatureSha256,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (vesselId != null) 'vessel_id': vesselId,
      if (masterId != null) 'master_id': masterId,
      if (tripNoInYear != null) 'trip_no_in_year': tripNoInYear,
      if (logbookCode != null) 'logbook_code': logbookCode,
      if (logbookBookNo != null) 'logbook_book_no': logbookBookNo,
      if (mainGearCode != null) 'main_gear_code': mainGearCode,
      if (crewCount != null) 'crew_count': crewCount,
      if (departurePort != null) 'departure_port': departurePort,
      if (departureTimeMs != null) 'departure_time_ms': departureTimeMs,
      if (arrivalPort != null) 'arrival_port': arrivalPort,
      if (arrivalTimeMs != null) 'arrival_time_ms': arrivalTimeMs,
      if (mainFishingGrounds != null)
        'main_fishing_grounds': mainFishingGrounds,
      if (status != null) 'status': status,
      if (submittedAtMs != null) 'submitted_at_ms': submittedAtMs,
      if (masterSignatureSha256 != null)
        'master_signature_sha256': masterSignatureSha256,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TripCompanion copyWith({
    Value<String>? id,
    Value<String>? tripId,
    Value<String?>? vesselId,
    Value<String?>? masterId,
    Value<int?>? tripNoInYear,
    Value<String?>? logbookCode,
    Value<String?>? logbookBookNo,
    Value<String?>? mainGearCode,
    Value<int?>? crewCount,
    Value<String?>? departurePort,
    Value<int?>? departureTimeMs,
    Value<String?>? arrivalPort,
    Value<int?>? arrivalTimeMs,
    Value<String?>? mainFishingGrounds,
    Value<String?>? status,
    Value<int?>? submittedAtMs,
    Value<String?>? masterSignatureSha256,
    Value<int>? rowid,
  }) {
    return TripCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      vesselId: vesselId ?? this.vesselId,
      masterId: masterId ?? this.masterId,
      tripNoInYear: tripNoInYear ?? this.tripNoInYear,
      logbookCode: logbookCode ?? this.logbookCode,
      logbookBookNo: logbookBookNo ?? this.logbookBookNo,
      mainGearCode: mainGearCode ?? this.mainGearCode,
      crewCount: crewCount ?? this.crewCount,
      departurePort: departurePort ?? this.departurePort,
      departureTimeMs: departureTimeMs ?? this.departureTimeMs,
      arrivalPort: arrivalPort ?? this.arrivalPort,
      arrivalTimeMs: arrivalTimeMs ?? this.arrivalTimeMs,
      mainFishingGrounds: mainFishingGrounds ?? this.mainFishingGrounds,
      status: status ?? this.status,
      submittedAtMs: submittedAtMs ?? this.submittedAtMs,
      masterSignatureSha256:
          masterSignatureSha256 ?? this.masterSignatureSha256,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (vesselId.present) {
      map['vessel_id'] = Variable<String>(vesselId.value);
    }
    if (masterId.present) {
      map['master_id'] = Variable<String>(masterId.value);
    }
    if (tripNoInYear.present) {
      map['trip_no_in_year'] = Variable<int>(tripNoInYear.value);
    }
    if (logbookCode.present) {
      map['logbook_code'] = Variable<String>(logbookCode.value);
    }
    if (logbookBookNo.present) {
      map['logbook_book_no'] = Variable<String>(logbookBookNo.value);
    }
    if (mainGearCode.present) {
      map['main_gear_code'] = Variable<String>(mainGearCode.value);
    }
    if (crewCount.present) {
      map['crew_count'] = Variable<int>(crewCount.value);
    }
    if (departurePort.present) {
      map['departure_port'] = Variable<String>(departurePort.value);
    }
    if (departureTimeMs.present) {
      map['departure_time_ms'] = Variable<int>(departureTimeMs.value);
    }
    if (arrivalPort.present) {
      map['arrival_port'] = Variable<String>(arrivalPort.value);
    }
    if (arrivalTimeMs.present) {
      map['arrival_time_ms'] = Variable<int>(arrivalTimeMs.value);
    }
    if (mainFishingGrounds.present) {
      map['main_fishing_grounds'] = Variable<String>(mainFishingGrounds.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (submittedAtMs.present) {
      map['submitted_at_ms'] = Variable<int>(submittedAtMs.value);
    }
    if (masterSignatureSha256.present) {
      map['master_signature_sha256'] = Variable<String>(
        masterSignatureSha256.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('vesselId: $vesselId, ')
          ..write('masterId: $masterId, ')
          ..write('tripNoInYear: $tripNoInYear, ')
          ..write('logbookCode: $logbookCode, ')
          ..write('logbookBookNo: $logbookBookNo, ')
          ..write('mainGearCode: $mainGearCode, ')
          ..write('crewCount: $crewCount, ')
          ..write('departurePort: $departurePort, ')
          ..write('departureTimeMs: $departureTimeMs, ')
          ..write('arrivalPort: $arrivalPort, ')
          ..write('arrivalTimeMs: $arrivalTimeMs, ')
          ..write('mainFishingGrounds: $mainFishingGrounds, ')
          ..write('status: $status, ')
          ..write('submittedAtMs: $submittedAtMs, ')
          ..write('masterSignatureSha256: $masterSignatureSha256, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class FishingOperation extends Table
    with TableInfo<FishingOperation, FishingOperationData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  FishingOperation(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _sequenceNoMeta = const VerificationMeta(
    'sequenceNo',
  );
  late final GeneratedColumn<int> sequenceNo = GeneratedColumn<int>(
    'sequence_no',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _gearCodeMeta = const VerificationMeta(
    'gearCode',
  );
  late final GeneratedColumn<String> gearCode = GeneratedColumn<String>(
    'gear_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _setTimeMsMeta = const VerificationMeta(
    'setTimeMs',
  );
  late final GeneratedColumn<int> setTimeMs = GeneratedColumn<int>(
    'set_time_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _setLatE6Meta = const VerificationMeta(
    'setLatE6',
  );
  late final GeneratedColumn<int> setLatE6 = GeneratedColumn<int>(
    'set_lat_e6',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _setLonE6Meta = const VerificationMeta(
    'setLonE6',
  );
  late final GeneratedColumn<int> setLonE6 = GeneratedColumn<int>(
    'set_lon_e6',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _setPositionSourceMeta = const VerificationMeta(
    'setPositionSource',
  );
  late final GeneratedColumn<String> setPositionSource =
      GeneratedColumn<String>(
        'set_position_source',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const VerificationMeta _setSeaAreaCodeMeta = const VerificationMeta(
    'setSeaAreaCode',
  );
  late final GeneratedColumn<String> setSeaAreaCode = GeneratedColumn<String>(
    'set_sea_area_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _haulEndTimeMsMeta = const VerificationMeta(
    'haulEndTimeMs',
  );
  late final GeneratedColumn<int> haulEndTimeMs = GeneratedColumn<int>(
    'haul_end_time_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _haulEndLatE6Meta = const VerificationMeta(
    'haulEndLatE6',
  );
  late final GeneratedColumn<int> haulEndLatE6 = GeneratedColumn<int>(
    'haul_end_lat_e6',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _haulEndLonE6Meta = const VerificationMeta(
    'haulEndLonE6',
  );
  late final GeneratedColumn<int> haulEndLonE6 = GeneratedColumn<int>(
    'haul_end_lon_e6',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _haulEndPositionSourceMeta =
      const VerificationMeta('haulEndPositionSource');
  late final GeneratedColumn<String> haulEndPositionSource =
      GeneratedColumn<String>(
        'haul_end_position_source',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const VerificationMeta _haulEndSeaAreaCodeMeta =
      const VerificationMeta('haulEndSeaAreaCode');
  late final GeneratedColumn<String> haulEndSeaAreaCode =
      GeneratedColumn<String>(
        'haul_end_sea_area_code',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    sequenceNo,
    gearCode,
    setTimeMs,
    setLatE6,
    setLonE6,
    setPositionSource,
    setSeaAreaCode,
    haulEndTimeMs,
    haulEndLatE6,
    haulEndLonE6,
    haulEndPositionSource,
    haulEndSeaAreaCode,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fishing_operation';
  @override
  VerificationContext validateIntegrity(
    Insertable<FishingOperationData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('sequence_no')) {
      context.handle(
        _sequenceNoMeta,
        sequenceNo.isAcceptableOrUnknown(data['sequence_no']!, _sequenceNoMeta),
      );
    }
    if (data.containsKey('gear_code')) {
      context.handle(
        _gearCodeMeta,
        gearCode.isAcceptableOrUnknown(data['gear_code']!, _gearCodeMeta),
      );
    }
    if (data.containsKey('set_time_ms')) {
      context.handle(
        _setTimeMsMeta,
        setTimeMs.isAcceptableOrUnknown(data['set_time_ms']!, _setTimeMsMeta),
      );
    }
    if (data.containsKey('set_lat_e6')) {
      context.handle(
        _setLatE6Meta,
        setLatE6.isAcceptableOrUnknown(data['set_lat_e6']!, _setLatE6Meta),
      );
    }
    if (data.containsKey('set_lon_e6')) {
      context.handle(
        _setLonE6Meta,
        setLonE6.isAcceptableOrUnknown(data['set_lon_e6']!, _setLonE6Meta),
      );
    }
    if (data.containsKey('set_position_source')) {
      context.handle(
        _setPositionSourceMeta,
        setPositionSource.isAcceptableOrUnknown(
          data['set_position_source']!,
          _setPositionSourceMeta,
        ),
      );
    }
    if (data.containsKey('set_sea_area_code')) {
      context.handle(
        _setSeaAreaCodeMeta,
        setSeaAreaCode.isAcceptableOrUnknown(
          data['set_sea_area_code']!,
          _setSeaAreaCodeMeta,
        ),
      );
    }
    if (data.containsKey('haul_end_time_ms')) {
      context.handle(
        _haulEndTimeMsMeta,
        haulEndTimeMs.isAcceptableOrUnknown(
          data['haul_end_time_ms']!,
          _haulEndTimeMsMeta,
        ),
      );
    }
    if (data.containsKey('haul_end_lat_e6')) {
      context.handle(
        _haulEndLatE6Meta,
        haulEndLatE6.isAcceptableOrUnknown(
          data['haul_end_lat_e6']!,
          _haulEndLatE6Meta,
        ),
      );
    }
    if (data.containsKey('haul_end_lon_e6')) {
      context.handle(
        _haulEndLonE6Meta,
        haulEndLonE6.isAcceptableOrUnknown(
          data['haul_end_lon_e6']!,
          _haulEndLonE6Meta,
        ),
      );
    }
    if (data.containsKey('haul_end_position_source')) {
      context.handle(
        _haulEndPositionSourceMeta,
        haulEndPositionSource.isAcceptableOrUnknown(
          data['haul_end_position_source']!,
          _haulEndPositionSourceMeta,
        ),
      );
    }
    if (data.containsKey('haul_end_sea_area_code')) {
      context.handle(
        _haulEndSeaAreaCodeMeta,
        haulEndSeaAreaCode.isAcceptableOrUnknown(
          data['haul_end_sea_area_code']!,
          _haulEndSeaAreaCodeMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FishingOperationData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FishingOperationData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      sequenceNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sequence_no'],
      ),
      gearCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gear_code'],
      ),
      setTimeMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}set_time_ms'],
      ),
      setLatE6: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}set_lat_e6'],
      ),
      setLonE6: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}set_lon_e6'],
      ),
      setPositionSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_position_source'],
      ),
      setSeaAreaCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_sea_area_code'],
      ),
      haulEndTimeMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}haul_end_time_ms'],
      ),
      haulEndLatE6: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}haul_end_lat_e6'],
      ),
      haulEndLonE6: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}haul_end_lon_e6'],
      ),
      haulEndPositionSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}haul_end_position_source'],
      ),
      haulEndSeaAreaCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}haul_end_sea_area_code'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  FishingOperation createAlias(String alias) {
    return FishingOperation(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class FishingOperationData extends DataClass
    implements Insertable<FishingOperationData> {
  final String id;
  final String tripId;
  final int? sequenceNo;
  final String? gearCode;
  final int? setTimeMs;
  final int? setLatE6;
  final int? setLonE6;
  final String? setPositionSource;
  final String? setSeaAreaCode;
  final int? haulEndTimeMs;
  final int? haulEndLatE6;
  final int? haulEndLonE6;
  final String? haulEndPositionSource;
  final String? haulEndSeaAreaCode;
  final String? notes;
  const FishingOperationData({
    required this.id,
    required this.tripId,
    this.sequenceNo,
    this.gearCode,
    this.setTimeMs,
    this.setLatE6,
    this.setLonE6,
    this.setPositionSource,
    this.setSeaAreaCode,
    this.haulEndTimeMs,
    this.haulEndLatE6,
    this.haulEndLonE6,
    this.haulEndPositionSource,
    this.haulEndSeaAreaCode,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['trip_id'] = Variable<String>(tripId);
    if (!nullToAbsent || sequenceNo != null) {
      map['sequence_no'] = Variable<int>(sequenceNo);
    }
    if (!nullToAbsent || gearCode != null) {
      map['gear_code'] = Variable<String>(gearCode);
    }
    if (!nullToAbsent || setTimeMs != null) {
      map['set_time_ms'] = Variable<int>(setTimeMs);
    }
    if (!nullToAbsent || setLatE6 != null) {
      map['set_lat_e6'] = Variable<int>(setLatE6);
    }
    if (!nullToAbsent || setLonE6 != null) {
      map['set_lon_e6'] = Variable<int>(setLonE6);
    }
    if (!nullToAbsent || setPositionSource != null) {
      map['set_position_source'] = Variable<String>(setPositionSource);
    }
    if (!nullToAbsent || setSeaAreaCode != null) {
      map['set_sea_area_code'] = Variable<String>(setSeaAreaCode);
    }
    if (!nullToAbsent || haulEndTimeMs != null) {
      map['haul_end_time_ms'] = Variable<int>(haulEndTimeMs);
    }
    if (!nullToAbsent || haulEndLatE6 != null) {
      map['haul_end_lat_e6'] = Variable<int>(haulEndLatE6);
    }
    if (!nullToAbsent || haulEndLonE6 != null) {
      map['haul_end_lon_e6'] = Variable<int>(haulEndLonE6);
    }
    if (!nullToAbsent || haulEndPositionSource != null) {
      map['haul_end_position_source'] = Variable<String>(haulEndPositionSource);
    }
    if (!nullToAbsent || haulEndSeaAreaCode != null) {
      map['haul_end_sea_area_code'] = Variable<String>(haulEndSeaAreaCode);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  FishingOperationCompanion toCompanion(bool nullToAbsent) {
    return FishingOperationCompanion(
      id: Value(id),
      tripId: Value(tripId),
      sequenceNo: sequenceNo == null && nullToAbsent
          ? const Value.absent()
          : Value(sequenceNo),
      gearCode: gearCode == null && nullToAbsent
          ? const Value.absent()
          : Value(gearCode),
      setTimeMs: setTimeMs == null && nullToAbsent
          ? const Value.absent()
          : Value(setTimeMs),
      setLatE6: setLatE6 == null && nullToAbsent
          ? const Value.absent()
          : Value(setLatE6),
      setLonE6: setLonE6 == null && nullToAbsent
          ? const Value.absent()
          : Value(setLonE6),
      setPositionSource: setPositionSource == null && nullToAbsent
          ? const Value.absent()
          : Value(setPositionSource),
      setSeaAreaCode: setSeaAreaCode == null && nullToAbsent
          ? const Value.absent()
          : Value(setSeaAreaCode),
      haulEndTimeMs: haulEndTimeMs == null && nullToAbsent
          ? const Value.absent()
          : Value(haulEndTimeMs),
      haulEndLatE6: haulEndLatE6 == null && nullToAbsent
          ? const Value.absent()
          : Value(haulEndLatE6),
      haulEndLonE6: haulEndLonE6 == null && nullToAbsent
          ? const Value.absent()
          : Value(haulEndLonE6),
      haulEndPositionSource: haulEndPositionSource == null && nullToAbsent
          ? const Value.absent()
          : Value(haulEndPositionSource),
      haulEndSeaAreaCode: haulEndSeaAreaCode == null && nullToAbsent
          ? const Value.absent()
          : Value(haulEndSeaAreaCode),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory FishingOperationData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FishingOperationData(
      id: serializer.fromJson<String>(json['id']),
      tripId: serializer.fromJson<String>(json['trip_id']),
      sequenceNo: serializer.fromJson<int?>(json['sequence_no']),
      gearCode: serializer.fromJson<String?>(json['gear_code']),
      setTimeMs: serializer.fromJson<int?>(json['set_time_ms']),
      setLatE6: serializer.fromJson<int?>(json['set_lat_e6']),
      setLonE6: serializer.fromJson<int?>(json['set_lon_e6']),
      setPositionSource: serializer.fromJson<String?>(
        json['set_position_source'],
      ),
      setSeaAreaCode: serializer.fromJson<String?>(json['set_sea_area_code']),
      haulEndTimeMs: serializer.fromJson<int?>(json['haul_end_time_ms']),
      haulEndLatE6: serializer.fromJson<int?>(json['haul_end_lat_e6']),
      haulEndLonE6: serializer.fromJson<int?>(json['haul_end_lon_e6']),
      haulEndPositionSource: serializer.fromJson<String?>(
        json['haul_end_position_source'],
      ),
      haulEndSeaAreaCode: serializer.fromJson<String?>(
        json['haul_end_sea_area_code'],
      ),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'trip_id': serializer.toJson<String>(tripId),
      'sequence_no': serializer.toJson<int?>(sequenceNo),
      'gear_code': serializer.toJson<String?>(gearCode),
      'set_time_ms': serializer.toJson<int?>(setTimeMs),
      'set_lat_e6': serializer.toJson<int?>(setLatE6),
      'set_lon_e6': serializer.toJson<int?>(setLonE6),
      'set_position_source': serializer.toJson<String?>(setPositionSource),
      'set_sea_area_code': serializer.toJson<String?>(setSeaAreaCode),
      'haul_end_time_ms': serializer.toJson<int?>(haulEndTimeMs),
      'haul_end_lat_e6': serializer.toJson<int?>(haulEndLatE6),
      'haul_end_lon_e6': serializer.toJson<int?>(haulEndLonE6),
      'haul_end_position_source': serializer.toJson<String?>(
        haulEndPositionSource,
      ),
      'haul_end_sea_area_code': serializer.toJson<String?>(haulEndSeaAreaCode),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  FishingOperationData copyWith({
    String? id,
    String? tripId,
    Value<int?> sequenceNo = const Value.absent(),
    Value<String?> gearCode = const Value.absent(),
    Value<int?> setTimeMs = const Value.absent(),
    Value<int?> setLatE6 = const Value.absent(),
    Value<int?> setLonE6 = const Value.absent(),
    Value<String?> setPositionSource = const Value.absent(),
    Value<String?> setSeaAreaCode = const Value.absent(),
    Value<int?> haulEndTimeMs = const Value.absent(),
    Value<int?> haulEndLatE6 = const Value.absent(),
    Value<int?> haulEndLonE6 = const Value.absent(),
    Value<String?> haulEndPositionSource = const Value.absent(),
    Value<String?> haulEndSeaAreaCode = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => FishingOperationData(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    sequenceNo: sequenceNo.present ? sequenceNo.value : this.sequenceNo,
    gearCode: gearCode.present ? gearCode.value : this.gearCode,
    setTimeMs: setTimeMs.present ? setTimeMs.value : this.setTimeMs,
    setLatE6: setLatE6.present ? setLatE6.value : this.setLatE6,
    setLonE6: setLonE6.present ? setLonE6.value : this.setLonE6,
    setPositionSource: setPositionSource.present
        ? setPositionSource.value
        : this.setPositionSource,
    setSeaAreaCode: setSeaAreaCode.present
        ? setSeaAreaCode.value
        : this.setSeaAreaCode,
    haulEndTimeMs: haulEndTimeMs.present
        ? haulEndTimeMs.value
        : this.haulEndTimeMs,
    haulEndLatE6: haulEndLatE6.present ? haulEndLatE6.value : this.haulEndLatE6,
    haulEndLonE6: haulEndLonE6.present ? haulEndLonE6.value : this.haulEndLonE6,
    haulEndPositionSource: haulEndPositionSource.present
        ? haulEndPositionSource.value
        : this.haulEndPositionSource,
    haulEndSeaAreaCode: haulEndSeaAreaCode.present
        ? haulEndSeaAreaCode.value
        : this.haulEndSeaAreaCode,
    notes: notes.present ? notes.value : this.notes,
  );
  FishingOperationData copyWithCompanion(FishingOperationCompanion data) {
    return FishingOperationData(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      sequenceNo: data.sequenceNo.present
          ? data.sequenceNo.value
          : this.sequenceNo,
      gearCode: data.gearCode.present ? data.gearCode.value : this.gearCode,
      setTimeMs: data.setTimeMs.present ? data.setTimeMs.value : this.setTimeMs,
      setLatE6: data.setLatE6.present ? data.setLatE6.value : this.setLatE6,
      setLonE6: data.setLonE6.present ? data.setLonE6.value : this.setLonE6,
      setPositionSource: data.setPositionSource.present
          ? data.setPositionSource.value
          : this.setPositionSource,
      setSeaAreaCode: data.setSeaAreaCode.present
          ? data.setSeaAreaCode.value
          : this.setSeaAreaCode,
      haulEndTimeMs: data.haulEndTimeMs.present
          ? data.haulEndTimeMs.value
          : this.haulEndTimeMs,
      haulEndLatE6: data.haulEndLatE6.present
          ? data.haulEndLatE6.value
          : this.haulEndLatE6,
      haulEndLonE6: data.haulEndLonE6.present
          ? data.haulEndLonE6.value
          : this.haulEndLonE6,
      haulEndPositionSource: data.haulEndPositionSource.present
          ? data.haulEndPositionSource.value
          : this.haulEndPositionSource,
      haulEndSeaAreaCode: data.haulEndSeaAreaCode.present
          ? data.haulEndSeaAreaCode.value
          : this.haulEndSeaAreaCode,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FishingOperationData(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('sequenceNo: $sequenceNo, ')
          ..write('gearCode: $gearCode, ')
          ..write('setTimeMs: $setTimeMs, ')
          ..write('setLatE6: $setLatE6, ')
          ..write('setLonE6: $setLonE6, ')
          ..write('setPositionSource: $setPositionSource, ')
          ..write('setSeaAreaCode: $setSeaAreaCode, ')
          ..write('haulEndTimeMs: $haulEndTimeMs, ')
          ..write('haulEndLatE6: $haulEndLatE6, ')
          ..write('haulEndLonE6: $haulEndLonE6, ')
          ..write('haulEndPositionSource: $haulEndPositionSource, ')
          ..write('haulEndSeaAreaCode: $haulEndSeaAreaCode, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tripId,
    sequenceNo,
    gearCode,
    setTimeMs,
    setLatE6,
    setLonE6,
    setPositionSource,
    setSeaAreaCode,
    haulEndTimeMs,
    haulEndLatE6,
    haulEndLonE6,
    haulEndPositionSource,
    haulEndSeaAreaCode,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FishingOperationData &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.sequenceNo == this.sequenceNo &&
          other.gearCode == this.gearCode &&
          other.setTimeMs == this.setTimeMs &&
          other.setLatE6 == this.setLatE6 &&
          other.setLonE6 == this.setLonE6 &&
          other.setPositionSource == this.setPositionSource &&
          other.setSeaAreaCode == this.setSeaAreaCode &&
          other.haulEndTimeMs == this.haulEndTimeMs &&
          other.haulEndLatE6 == this.haulEndLatE6 &&
          other.haulEndLonE6 == this.haulEndLonE6 &&
          other.haulEndPositionSource == this.haulEndPositionSource &&
          other.haulEndSeaAreaCode == this.haulEndSeaAreaCode &&
          other.notes == this.notes);
}

class FishingOperationCompanion extends UpdateCompanion<FishingOperationData> {
  final Value<String> id;
  final Value<String> tripId;
  final Value<int?> sequenceNo;
  final Value<String?> gearCode;
  final Value<int?> setTimeMs;
  final Value<int?> setLatE6;
  final Value<int?> setLonE6;
  final Value<String?> setPositionSource;
  final Value<String?> setSeaAreaCode;
  final Value<int?> haulEndTimeMs;
  final Value<int?> haulEndLatE6;
  final Value<int?> haulEndLonE6;
  final Value<String?> haulEndPositionSource;
  final Value<String?> haulEndSeaAreaCode;
  final Value<String?> notes;
  final Value<int> rowid;
  const FishingOperationCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.sequenceNo = const Value.absent(),
    this.gearCode = const Value.absent(),
    this.setTimeMs = const Value.absent(),
    this.setLatE6 = const Value.absent(),
    this.setLonE6 = const Value.absent(),
    this.setPositionSource = const Value.absent(),
    this.setSeaAreaCode = const Value.absent(),
    this.haulEndTimeMs = const Value.absent(),
    this.haulEndLatE6 = const Value.absent(),
    this.haulEndLonE6 = const Value.absent(),
    this.haulEndPositionSource = const Value.absent(),
    this.haulEndSeaAreaCode = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FishingOperationCompanion.insert({
    required String id,
    required String tripId,
    this.sequenceNo = const Value.absent(),
    this.gearCode = const Value.absent(),
    this.setTimeMs = const Value.absent(),
    this.setLatE6 = const Value.absent(),
    this.setLonE6 = const Value.absent(),
    this.setPositionSource = const Value.absent(),
    this.setSeaAreaCode = const Value.absent(),
    this.haulEndTimeMs = const Value.absent(),
    this.haulEndLatE6 = const Value.absent(),
    this.haulEndLonE6 = const Value.absent(),
    this.haulEndPositionSource = const Value.absent(),
    this.haulEndSeaAreaCode = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tripId = Value(tripId);
  static Insertable<FishingOperationData> custom({
    Expression<String>? id,
    Expression<String>? tripId,
    Expression<int>? sequenceNo,
    Expression<String>? gearCode,
    Expression<int>? setTimeMs,
    Expression<int>? setLatE6,
    Expression<int>? setLonE6,
    Expression<String>? setPositionSource,
    Expression<String>? setSeaAreaCode,
    Expression<int>? haulEndTimeMs,
    Expression<int>? haulEndLatE6,
    Expression<int>? haulEndLonE6,
    Expression<String>? haulEndPositionSource,
    Expression<String>? haulEndSeaAreaCode,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (sequenceNo != null) 'sequence_no': sequenceNo,
      if (gearCode != null) 'gear_code': gearCode,
      if (setTimeMs != null) 'set_time_ms': setTimeMs,
      if (setLatE6 != null) 'set_lat_e6': setLatE6,
      if (setLonE6 != null) 'set_lon_e6': setLonE6,
      if (setPositionSource != null) 'set_position_source': setPositionSource,
      if (setSeaAreaCode != null) 'set_sea_area_code': setSeaAreaCode,
      if (haulEndTimeMs != null) 'haul_end_time_ms': haulEndTimeMs,
      if (haulEndLatE6 != null) 'haul_end_lat_e6': haulEndLatE6,
      if (haulEndLonE6 != null) 'haul_end_lon_e6': haulEndLonE6,
      if (haulEndPositionSource != null)
        'haul_end_position_source': haulEndPositionSource,
      if (haulEndSeaAreaCode != null)
        'haul_end_sea_area_code': haulEndSeaAreaCode,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FishingOperationCompanion copyWith({
    Value<String>? id,
    Value<String>? tripId,
    Value<int?>? sequenceNo,
    Value<String?>? gearCode,
    Value<int?>? setTimeMs,
    Value<int?>? setLatE6,
    Value<int?>? setLonE6,
    Value<String?>? setPositionSource,
    Value<String?>? setSeaAreaCode,
    Value<int?>? haulEndTimeMs,
    Value<int?>? haulEndLatE6,
    Value<int?>? haulEndLonE6,
    Value<String?>? haulEndPositionSource,
    Value<String?>? haulEndSeaAreaCode,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return FishingOperationCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      sequenceNo: sequenceNo ?? this.sequenceNo,
      gearCode: gearCode ?? this.gearCode,
      setTimeMs: setTimeMs ?? this.setTimeMs,
      setLatE6: setLatE6 ?? this.setLatE6,
      setLonE6: setLonE6 ?? this.setLonE6,
      setPositionSource: setPositionSource ?? this.setPositionSource,
      setSeaAreaCode: setSeaAreaCode ?? this.setSeaAreaCode,
      haulEndTimeMs: haulEndTimeMs ?? this.haulEndTimeMs,
      haulEndLatE6: haulEndLatE6 ?? this.haulEndLatE6,
      haulEndLonE6: haulEndLonE6 ?? this.haulEndLonE6,
      haulEndPositionSource:
          haulEndPositionSource ?? this.haulEndPositionSource,
      haulEndSeaAreaCode: haulEndSeaAreaCode ?? this.haulEndSeaAreaCode,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (sequenceNo.present) {
      map['sequence_no'] = Variable<int>(sequenceNo.value);
    }
    if (gearCode.present) {
      map['gear_code'] = Variable<String>(gearCode.value);
    }
    if (setTimeMs.present) {
      map['set_time_ms'] = Variable<int>(setTimeMs.value);
    }
    if (setLatE6.present) {
      map['set_lat_e6'] = Variable<int>(setLatE6.value);
    }
    if (setLonE6.present) {
      map['set_lon_e6'] = Variable<int>(setLonE6.value);
    }
    if (setPositionSource.present) {
      map['set_position_source'] = Variable<String>(setPositionSource.value);
    }
    if (setSeaAreaCode.present) {
      map['set_sea_area_code'] = Variable<String>(setSeaAreaCode.value);
    }
    if (haulEndTimeMs.present) {
      map['haul_end_time_ms'] = Variable<int>(haulEndTimeMs.value);
    }
    if (haulEndLatE6.present) {
      map['haul_end_lat_e6'] = Variable<int>(haulEndLatE6.value);
    }
    if (haulEndLonE6.present) {
      map['haul_end_lon_e6'] = Variable<int>(haulEndLonE6.value);
    }
    if (haulEndPositionSource.present) {
      map['haul_end_position_source'] = Variable<String>(
        haulEndPositionSource.value,
      );
    }
    if (haulEndSeaAreaCode.present) {
      map['haul_end_sea_area_code'] = Variable<String>(
        haulEndSeaAreaCode.value,
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FishingOperationCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('sequenceNo: $sequenceNo, ')
          ..write('gearCode: $gearCode, ')
          ..write('setTimeMs: $setTimeMs, ')
          ..write('setLatE6: $setLatE6, ')
          ..write('setLonE6: $setLonE6, ')
          ..write('setPositionSource: $setPositionSource, ')
          ..write('setSeaAreaCode: $setSeaAreaCode, ')
          ..write('haulEndTimeMs: $haulEndTimeMs, ')
          ..write('haulEndLatE6: $haulEndLatE6, ')
          ..write('haulEndLonE6: $haulEndLonE6, ')
          ..write('haulEndPositionSource: $haulEndPositionSource, ')
          ..write('haulEndSeaAreaCode: $haulEndSeaAreaCode, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class CatchItem extends Table with TableInfo<CatchItem, CatchItemData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  CatchItem(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _operationIdMeta = const VerificationMeta(
    'operationId',
  );
  late final GeneratedColumn<String> operationId = GeneratedColumn<String>(
    'operation_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _speciesCodeMeta = const VerificationMeta(
    'speciesCode',
  );
  late final GeneratedColumn<String> speciesCode = GeneratedColumn<String>(
    'species_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _speciesNameEnteredMeta =
      const VerificationMeta('speciesNameEntered');
  late final GeneratedColumn<String> speciesNameEntered =
      GeneratedColumn<String>(
        'species_name_entered',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const VerificationMeta _speciesListVersionMeta =
      const VerificationMeta('speciesListVersion');
  late final GeneratedColumn<String> speciesListVersion =
      GeneratedColumn<String>(
        'species_list_version',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const VerificationMeta _weightGMeta = const VerificationMeta(
    'weightG',
  );
  late final GeneratedColumn<int> weightG = GeneratedColumn<int>(
    'weight_g',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isEstimateMeta = const VerificationMeta(
    'isEstimate',
  );
  late final GeneratedColumn<int> isEstimate = GeneratedColumn<int>(
    'is_estimate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _fateMeta = const VerificationMeta('fate');
  late final GeneratedColumn<String> fate = GeneratedColumn<String>(
    'fate',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    operationId,
    speciesCode,
    speciesNameEntered,
    speciesListVersion,
    weightG,
    isEstimate,
    fate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catch_item';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatchItemData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('operation_id')) {
      context.handle(
        _operationIdMeta,
        operationId.isAcceptableOrUnknown(
          data['operation_id']!,
          _operationIdMeta,
        ),
      );
    }
    if (data.containsKey('species_code')) {
      context.handle(
        _speciesCodeMeta,
        speciesCode.isAcceptableOrUnknown(
          data['species_code']!,
          _speciesCodeMeta,
        ),
      );
    }
    if (data.containsKey('species_name_entered')) {
      context.handle(
        _speciesNameEnteredMeta,
        speciesNameEntered.isAcceptableOrUnknown(
          data['species_name_entered']!,
          _speciesNameEnteredMeta,
        ),
      );
    }
    if (data.containsKey('species_list_version')) {
      context.handle(
        _speciesListVersionMeta,
        speciesListVersion.isAcceptableOrUnknown(
          data['species_list_version']!,
          _speciesListVersionMeta,
        ),
      );
    }
    if (data.containsKey('weight_g')) {
      context.handle(
        _weightGMeta,
        weightG.isAcceptableOrUnknown(data['weight_g']!, _weightGMeta),
      );
    }
    if (data.containsKey('is_estimate')) {
      context.handle(
        _isEstimateMeta,
        isEstimate.isAcceptableOrUnknown(data['is_estimate']!, _isEstimateMeta),
      );
    }
    if (data.containsKey('fate')) {
      context.handle(
        _fateMeta,
        fate.isAcceptableOrUnknown(data['fate']!, _fateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CatchItemData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatchItemData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      operationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_id'],
      ),
      speciesCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species_code'],
      ),
      speciesNameEntered: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species_name_entered'],
      ),
      speciesListVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species_list_version'],
      ),
      weightG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weight_g'],
      ),
      isEstimate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_estimate'],
      ),
      fate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fate'],
      ),
    );
  }

  @override
  CatchItem createAlias(String alias) {
    return CatchItem(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class CatchItemData extends DataClass implements Insertable<CatchItemData> {
  final String id;
  final String tripId;
  final String? operationId;
  final String? speciesCode;
  final String? speciesNameEntered;
  final String? speciesListVersion;
  final int? weightG;
  final int? isEstimate;
  final String? fate;
  const CatchItemData({
    required this.id,
    required this.tripId,
    this.operationId,
    this.speciesCode,
    this.speciesNameEntered,
    this.speciesListVersion,
    this.weightG,
    this.isEstimate,
    this.fate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['trip_id'] = Variable<String>(tripId);
    if (!nullToAbsent || operationId != null) {
      map['operation_id'] = Variable<String>(operationId);
    }
    if (!nullToAbsent || speciesCode != null) {
      map['species_code'] = Variable<String>(speciesCode);
    }
    if (!nullToAbsent || speciesNameEntered != null) {
      map['species_name_entered'] = Variable<String>(speciesNameEntered);
    }
    if (!nullToAbsent || speciesListVersion != null) {
      map['species_list_version'] = Variable<String>(speciesListVersion);
    }
    if (!nullToAbsent || weightG != null) {
      map['weight_g'] = Variable<int>(weightG);
    }
    if (!nullToAbsent || isEstimate != null) {
      map['is_estimate'] = Variable<int>(isEstimate);
    }
    if (!nullToAbsent || fate != null) {
      map['fate'] = Variable<String>(fate);
    }
    return map;
  }

  CatchItemCompanion toCompanion(bool nullToAbsent) {
    return CatchItemCompanion(
      id: Value(id),
      tripId: Value(tripId),
      operationId: operationId == null && nullToAbsent
          ? const Value.absent()
          : Value(operationId),
      speciesCode: speciesCode == null && nullToAbsent
          ? const Value.absent()
          : Value(speciesCode),
      speciesNameEntered: speciesNameEntered == null && nullToAbsent
          ? const Value.absent()
          : Value(speciesNameEntered),
      speciesListVersion: speciesListVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(speciesListVersion),
      weightG: weightG == null && nullToAbsent
          ? const Value.absent()
          : Value(weightG),
      isEstimate: isEstimate == null && nullToAbsent
          ? const Value.absent()
          : Value(isEstimate),
      fate: fate == null && nullToAbsent ? const Value.absent() : Value(fate),
    );
  }

  factory CatchItemData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatchItemData(
      id: serializer.fromJson<String>(json['id']),
      tripId: serializer.fromJson<String>(json['trip_id']),
      operationId: serializer.fromJson<String?>(json['operation_id']),
      speciesCode: serializer.fromJson<String?>(json['species_code']),
      speciesNameEntered: serializer.fromJson<String?>(
        json['species_name_entered'],
      ),
      speciesListVersion: serializer.fromJson<String?>(
        json['species_list_version'],
      ),
      weightG: serializer.fromJson<int?>(json['weight_g']),
      isEstimate: serializer.fromJson<int?>(json['is_estimate']),
      fate: serializer.fromJson<String?>(json['fate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'trip_id': serializer.toJson<String>(tripId),
      'operation_id': serializer.toJson<String?>(operationId),
      'species_code': serializer.toJson<String?>(speciesCode),
      'species_name_entered': serializer.toJson<String?>(speciesNameEntered),
      'species_list_version': serializer.toJson<String?>(speciesListVersion),
      'weight_g': serializer.toJson<int?>(weightG),
      'is_estimate': serializer.toJson<int?>(isEstimate),
      'fate': serializer.toJson<String?>(fate),
    };
  }

  CatchItemData copyWith({
    String? id,
    String? tripId,
    Value<String?> operationId = const Value.absent(),
    Value<String?> speciesCode = const Value.absent(),
    Value<String?> speciesNameEntered = const Value.absent(),
    Value<String?> speciesListVersion = const Value.absent(),
    Value<int?> weightG = const Value.absent(),
    Value<int?> isEstimate = const Value.absent(),
    Value<String?> fate = const Value.absent(),
  }) => CatchItemData(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    operationId: operationId.present ? operationId.value : this.operationId,
    speciesCode: speciesCode.present ? speciesCode.value : this.speciesCode,
    speciesNameEntered: speciesNameEntered.present
        ? speciesNameEntered.value
        : this.speciesNameEntered,
    speciesListVersion: speciesListVersion.present
        ? speciesListVersion.value
        : this.speciesListVersion,
    weightG: weightG.present ? weightG.value : this.weightG,
    isEstimate: isEstimate.present ? isEstimate.value : this.isEstimate,
    fate: fate.present ? fate.value : this.fate,
  );
  CatchItemData copyWithCompanion(CatchItemCompanion data) {
    return CatchItemData(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      operationId: data.operationId.present
          ? data.operationId.value
          : this.operationId,
      speciesCode: data.speciesCode.present
          ? data.speciesCode.value
          : this.speciesCode,
      speciesNameEntered: data.speciesNameEntered.present
          ? data.speciesNameEntered.value
          : this.speciesNameEntered,
      speciesListVersion: data.speciesListVersion.present
          ? data.speciesListVersion.value
          : this.speciesListVersion,
      weightG: data.weightG.present ? data.weightG.value : this.weightG,
      isEstimate: data.isEstimate.present
          ? data.isEstimate.value
          : this.isEstimate,
      fate: data.fate.present ? data.fate.value : this.fate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatchItemData(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('operationId: $operationId, ')
          ..write('speciesCode: $speciesCode, ')
          ..write('speciesNameEntered: $speciesNameEntered, ')
          ..write('speciesListVersion: $speciesListVersion, ')
          ..write('weightG: $weightG, ')
          ..write('isEstimate: $isEstimate, ')
          ..write('fate: $fate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tripId,
    operationId,
    speciesCode,
    speciesNameEntered,
    speciesListVersion,
    weightG,
    isEstimate,
    fate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatchItemData &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.operationId == this.operationId &&
          other.speciesCode == this.speciesCode &&
          other.speciesNameEntered == this.speciesNameEntered &&
          other.speciesListVersion == this.speciesListVersion &&
          other.weightG == this.weightG &&
          other.isEstimate == this.isEstimate &&
          other.fate == this.fate);
}

class CatchItemCompanion extends UpdateCompanion<CatchItemData> {
  final Value<String> id;
  final Value<String> tripId;
  final Value<String?> operationId;
  final Value<String?> speciesCode;
  final Value<String?> speciesNameEntered;
  final Value<String?> speciesListVersion;
  final Value<int?> weightG;
  final Value<int?> isEstimate;
  final Value<String?> fate;
  final Value<int> rowid;
  const CatchItemCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.operationId = const Value.absent(),
    this.speciesCode = const Value.absent(),
    this.speciesNameEntered = const Value.absent(),
    this.speciesListVersion = const Value.absent(),
    this.weightG = const Value.absent(),
    this.isEstimate = const Value.absent(),
    this.fate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CatchItemCompanion.insert({
    required String id,
    required String tripId,
    this.operationId = const Value.absent(),
    this.speciesCode = const Value.absent(),
    this.speciesNameEntered = const Value.absent(),
    this.speciesListVersion = const Value.absent(),
    this.weightG = const Value.absent(),
    this.isEstimate = const Value.absent(),
    this.fate = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tripId = Value(tripId);
  static Insertable<CatchItemData> custom({
    Expression<String>? id,
    Expression<String>? tripId,
    Expression<String>? operationId,
    Expression<String>? speciesCode,
    Expression<String>? speciesNameEntered,
    Expression<String>? speciesListVersion,
    Expression<int>? weightG,
    Expression<int>? isEstimate,
    Expression<String>? fate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (operationId != null) 'operation_id': operationId,
      if (speciesCode != null) 'species_code': speciesCode,
      if (speciesNameEntered != null)
        'species_name_entered': speciesNameEntered,
      if (speciesListVersion != null)
        'species_list_version': speciesListVersion,
      if (weightG != null) 'weight_g': weightG,
      if (isEstimate != null) 'is_estimate': isEstimate,
      if (fate != null) 'fate': fate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CatchItemCompanion copyWith({
    Value<String>? id,
    Value<String>? tripId,
    Value<String?>? operationId,
    Value<String?>? speciesCode,
    Value<String?>? speciesNameEntered,
    Value<String?>? speciesListVersion,
    Value<int?>? weightG,
    Value<int?>? isEstimate,
    Value<String?>? fate,
    Value<int>? rowid,
  }) {
    return CatchItemCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      operationId: operationId ?? this.operationId,
      speciesCode: speciesCode ?? this.speciesCode,
      speciesNameEntered: speciesNameEntered ?? this.speciesNameEntered,
      speciesListVersion: speciesListVersion ?? this.speciesListVersion,
      weightG: weightG ?? this.weightG,
      isEstimate: isEstimate ?? this.isEstimate,
      fate: fate ?? this.fate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (operationId.present) {
      map['operation_id'] = Variable<String>(operationId.value);
    }
    if (speciesCode.present) {
      map['species_code'] = Variable<String>(speciesCode.value);
    }
    if (speciesNameEntered.present) {
      map['species_name_entered'] = Variable<String>(speciesNameEntered.value);
    }
    if (speciesListVersion.present) {
      map['species_list_version'] = Variable<String>(speciesListVersion.value);
    }
    if (weightG.present) {
      map['weight_g'] = Variable<int>(weightG.value);
    }
    if (isEstimate.present) {
      map['is_estimate'] = Variable<int>(isEstimate.value);
    }
    if (fate.present) {
      map['fate'] = Variable<String>(fate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatchItemCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('operationId: $operationId, ')
          ..write('speciesCode: $speciesCode, ')
          ..write('speciesNameEntered: $speciesNameEntered, ')
          ..write('speciesListVersion: $speciesListVersion, ')
          ..write('weightG: $weightG, ')
          ..write('isEstimate: $isEstimate, ')
          ..write('fate: $fate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ProtectedSpeciesEvent extends Table
    with TableInfo<ProtectedSpeciesEvent, ProtectedSpeciesEventData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ProtectedSpeciesEvent(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _operationIdMeta = const VerificationMeta(
    'operationId',
  );
  late final GeneratedColumn<String> operationId = GeneratedColumn<String>(
    'operation_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _speciesCodeMeta = const VerificationMeta(
    'speciesCode',
  );
  late final GeneratedColumn<String> speciesCode = GeneratedColumn<String>(
    'species_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _observedAtMsMeta = const VerificationMeta(
    'observedAtMs',
  );
  late final GeneratedColumn<int> observedAtMs = GeneratedColumn<int>(
    'observed_at_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _latE6Meta = const VerificationMeta('latE6');
  late final GeneratedColumn<int> latE6 = GeneratedColumn<int>(
    'lat_e6',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _lonE6Meta = const VerificationMeta('lonE6');
  late final GeneratedColumn<int> lonE6 = GeneratedColumn<int>(
    'lon_e6',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _countEstMeta = const VerificationMeta(
    'countEst',
  );
  late final GeneratedColumn<int> countEst = GeneratedColumn<int>(
    'count_est',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _weightPerIndGMeta = const VerificationMeta(
    'weightPerIndG',
  );
  late final GeneratedColumn<int> weightPerIndG = GeneratedColumn<int>(
    'weight_per_ind_g',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _sizeEstMmMeta = const VerificationMeta(
    'sizeEstMm',
  );
  late final GeneratedColumn<int> sizeEstMm = GeneratedColumn<int>(
    'size_est_mm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _encounterTypeMeta = const VerificationMeta(
    'encounterType',
  );
  late final GeneratedColumn<String> encounterType = GeneratedColumn<String>(
    'encounter_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _conditionMeta = const VerificationMeta(
    'condition',
  );
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _photoSha256sMeta = const VerificationMeta(
    'photoSha256s',
  );
  late final GeneratedColumn<String> photoSha256s = GeneratedColumn<String>(
    'photo_sha256s',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    operationId,
    speciesCode,
    observedAtMs,
    latE6,
    lonE6,
    countEst,
    weightPerIndG,
    sizeEstMm,
    encounterType,
    condition,
    notes,
    photoSha256s,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'protected_species_event';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProtectedSpeciesEventData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('operation_id')) {
      context.handle(
        _operationIdMeta,
        operationId.isAcceptableOrUnknown(
          data['operation_id']!,
          _operationIdMeta,
        ),
      );
    }
    if (data.containsKey('species_code')) {
      context.handle(
        _speciesCodeMeta,
        speciesCode.isAcceptableOrUnknown(
          data['species_code']!,
          _speciesCodeMeta,
        ),
      );
    }
    if (data.containsKey('observed_at_ms')) {
      context.handle(
        _observedAtMsMeta,
        observedAtMs.isAcceptableOrUnknown(
          data['observed_at_ms']!,
          _observedAtMsMeta,
        ),
      );
    }
    if (data.containsKey('lat_e6')) {
      context.handle(
        _latE6Meta,
        latE6.isAcceptableOrUnknown(data['lat_e6']!, _latE6Meta),
      );
    }
    if (data.containsKey('lon_e6')) {
      context.handle(
        _lonE6Meta,
        lonE6.isAcceptableOrUnknown(data['lon_e6']!, _lonE6Meta),
      );
    }
    if (data.containsKey('count_est')) {
      context.handle(
        _countEstMeta,
        countEst.isAcceptableOrUnknown(data['count_est']!, _countEstMeta),
      );
    }
    if (data.containsKey('weight_per_ind_g')) {
      context.handle(
        _weightPerIndGMeta,
        weightPerIndG.isAcceptableOrUnknown(
          data['weight_per_ind_g']!,
          _weightPerIndGMeta,
        ),
      );
    }
    if (data.containsKey('size_est_mm')) {
      context.handle(
        _sizeEstMmMeta,
        sizeEstMm.isAcceptableOrUnknown(data['size_est_mm']!, _sizeEstMmMeta),
      );
    }
    if (data.containsKey('encounter_type')) {
      context.handle(
        _encounterTypeMeta,
        encounterType.isAcceptableOrUnknown(
          data['encounter_type']!,
          _encounterTypeMeta,
        ),
      );
    }
    if (data.containsKey('condition')) {
      context.handle(
        _conditionMeta,
        condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('photo_sha256s')) {
      context.handle(
        _photoSha256sMeta,
        photoSha256s.isAcceptableOrUnknown(
          data['photo_sha256s']!,
          _photoSha256sMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProtectedSpeciesEventData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProtectedSpeciesEventData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      operationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_id'],
      ),
      speciesCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species_code'],
      ),
      observedAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}observed_at_ms'],
      ),
      latE6: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lat_e6'],
      ),
      lonE6: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lon_e6'],
      ),
      countEst: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}count_est'],
      ),
      weightPerIndG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weight_per_ind_g'],
      ),
      sizeEstMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_est_mm'],
      ),
      encounterType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}encounter_type'],
      ),
      condition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      photoSha256s: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_sha256s'],
      ),
    );
  }

  @override
  ProtectedSpeciesEvent createAlias(String alias) {
    return ProtectedSpeciesEvent(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class ProtectedSpeciesEventData extends DataClass
    implements Insertable<ProtectedSpeciesEventData> {
  final String id;
  final String tripId;
  final String? operationId;
  final String? speciesCode;
  final int? observedAtMs;
  final int? latE6;
  final int? lonE6;
  final int? countEst;
  final int? weightPerIndG;
  final int? sizeEstMm;
  final String? encounterType;
  final String? condition;
  final String? notes;
  final String? photoSha256s;
  const ProtectedSpeciesEventData({
    required this.id,
    required this.tripId,
    this.operationId,
    this.speciesCode,
    this.observedAtMs,
    this.latE6,
    this.lonE6,
    this.countEst,
    this.weightPerIndG,
    this.sizeEstMm,
    this.encounterType,
    this.condition,
    this.notes,
    this.photoSha256s,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['trip_id'] = Variable<String>(tripId);
    if (!nullToAbsent || operationId != null) {
      map['operation_id'] = Variable<String>(operationId);
    }
    if (!nullToAbsent || speciesCode != null) {
      map['species_code'] = Variable<String>(speciesCode);
    }
    if (!nullToAbsent || observedAtMs != null) {
      map['observed_at_ms'] = Variable<int>(observedAtMs);
    }
    if (!nullToAbsent || latE6 != null) {
      map['lat_e6'] = Variable<int>(latE6);
    }
    if (!nullToAbsent || lonE6 != null) {
      map['lon_e6'] = Variable<int>(lonE6);
    }
    if (!nullToAbsent || countEst != null) {
      map['count_est'] = Variable<int>(countEst);
    }
    if (!nullToAbsent || weightPerIndG != null) {
      map['weight_per_ind_g'] = Variable<int>(weightPerIndG);
    }
    if (!nullToAbsent || sizeEstMm != null) {
      map['size_est_mm'] = Variable<int>(sizeEstMm);
    }
    if (!nullToAbsent || encounterType != null) {
      map['encounter_type'] = Variable<String>(encounterType);
    }
    if (!nullToAbsent || condition != null) {
      map['condition'] = Variable<String>(condition);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || photoSha256s != null) {
      map['photo_sha256s'] = Variable<String>(photoSha256s);
    }
    return map;
  }

  ProtectedSpeciesEventCompanion toCompanion(bool nullToAbsent) {
    return ProtectedSpeciesEventCompanion(
      id: Value(id),
      tripId: Value(tripId),
      operationId: operationId == null && nullToAbsent
          ? const Value.absent()
          : Value(operationId),
      speciesCode: speciesCode == null && nullToAbsent
          ? const Value.absent()
          : Value(speciesCode),
      observedAtMs: observedAtMs == null && nullToAbsent
          ? const Value.absent()
          : Value(observedAtMs),
      latE6: latE6 == null && nullToAbsent
          ? const Value.absent()
          : Value(latE6),
      lonE6: lonE6 == null && nullToAbsent
          ? const Value.absent()
          : Value(lonE6),
      countEst: countEst == null && nullToAbsent
          ? const Value.absent()
          : Value(countEst),
      weightPerIndG: weightPerIndG == null && nullToAbsent
          ? const Value.absent()
          : Value(weightPerIndG),
      sizeEstMm: sizeEstMm == null && nullToAbsent
          ? const Value.absent()
          : Value(sizeEstMm),
      encounterType: encounterType == null && nullToAbsent
          ? const Value.absent()
          : Value(encounterType),
      condition: condition == null && nullToAbsent
          ? const Value.absent()
          : Value(condition),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      photoSha256s: photoSha256s == null && nullToAbsent
          ? const Value.absent()
          : Value(photoSha256s),
    );
  }

  factory ProtectedSpeciesEventData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProtectedSpeciesEventData(
      id: serializer.fromJson<String>(json['id']),
      tripId: serializer.fromJson<String>(json['trip_id']),
      operationId: serializer.fromJson<String?>(json['operation_id']),
      speciesCode: serializer.fromJson<String?>(json['species_code']),
      observedAtMs: serializer.fromJson<int?>(json['observed_at_ms']),
      latE6: serializer.fromJson<int?>(json['lat_e6']),
      lonE6: serializer.fromJson<int?>(json['lon_e6']),
      countEst: serializer.fromJson<int?>(json['count_est']),
      weightPerIndG: serializer.fromJson<int?>(json['weight_per_ind_g']),
      sizeEstMm: serializer.fromJson<int?>(json['size_est_mm']),
      encounterType: serializer.fromJson<String?>(json['encounter_type']),
      condition: serializer.fromJson<String?>(json['condition']),
      notes: serializer.fromJson<String?>(json['notes']),
      photoSha256s: serializer.fromJson<String?>(json['photo_sha256s']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'trip_id': serializer.toJson<String>(tripId),
      'operation_id': serializer.toJson<String?>(operationId),
      'species_code': serializer.toJson<String?>(speciesCode),
      'observed_at_ms': serializer.toJson<int?>(observedAtMs),
      'lat_e6': serializer.toJson<int?>(latE6),
      'lon_e6': serializer.toJson<int?>(lonE6),
      'count_est': serializer.toJson<int?>(countEst),
      'weight_per_ind_g': serializer.toJson<int?>(weightPerIndG),
      'size_est_mm': serializer.toJson<int?>(sizeEstMm),
      'encounter_type': serializer.toJson<String?>(encounterType),
      'condition': serializer.toJson<String?>(condition),
      'notes': serializer.toJson<String?>(notes),
      'photo_sha256s': serializer.toJson<String?>(photoSha256s),
    };
  }

  ProtectedSpeciesEventData copyWith({
    String? id,
    String? tripId,
    Value<String?> operationId = const Value.absent(),
    Value<String?> speciesCode = const Value.absent(),
    Value<int?> observedAtMs = const Value.absent(),
    Value<int?> latE6 = const Value.absent(),
    Value<int?> lonE6 = const Value.absent(),
    Value<int?> countEst = const Value.absent(),
    Value<int?> weightPerIndG = const Value.absent(),
    Value<int?> sizeEstMm = const Value.absent(),
    Value<String?> encounterType = const Value.absent(),
    Value<String?> condition = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> photoSha256s = const Value.absent(),
  }) => ProtectedSpeciesEventData(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    operationId: operationId.present ? operationId.value : this.operationId,
    speciesCode: speciesCode.present ? speciesCode.value : this.speciesCode,
    observedAtMs: observedAtMs.present ? observedAtMs.value : this.observedAtMs,
    latE6: latE6.present ? latE6.value : this.latE6,
    lonE6: lonE6.present ? lonE6.value : this.lonE6,
    countEst: countEst.present ? countEst.value : this.countEst,
    weightPerIndG: weightPerIndG.present
        ? weightPerIndG.value
        : this.weightPerIndG,
    sizeEstMm: sizeEstMm.present ? sizeEstMm.value : this.sizeEstMm,
    encounterType: encounterType.present
        ? encounterType.value
        : this.encounterType,
    condition: condition.present ? condition.value : this.condition,
    notes: notes.present ? notes.value : this.notes,
    photoSha256s: photoSha256s.present ? photoSha256s.value : this.photoSha256s,
  );
  ProtectedSpeciesEventData copyWithCompanion(
    ProtectedSpeciesEventCompanion data,
  ) {
    return ProtectedSpeciesEventData(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      operationId: data.operationId.present
          ? data.operationId.value
          : this.operationId,
      speciesCode: data.speciesCode.present
          ? data.speciesCode.value
          : this.speciesCode,
      observedAtMs: data.observedAtMs.present
          ? data.observedAtMs.value
          : this.observedAtMs,
      latE6: data.latE6.present ? data.latE6.value : this.latE6,
      lonE6: data.lonE6.present ? data.lonE6.value : this.lonE6,
      countEst: data.countEst.present ? data.countEst.value : this.countEst,
      weightPerIndG: data.weightPerIndG.present
          ? data.weightPerIndG.value
          : this.weightPerIndG,
      sizeEstMm: data.sizeEstMm.present ? data.sizeEstMm.value : this.sizeEstMm,
      encounterType: data.encounterType.present
          ? data.encounterType.value
          : this.encounterType,
      condition: data.condition.present ? data.condition.value : this.condition,
      notes: data.notes.present ? data.notes.value : this.notes,
      photoSha256s: data.photoSha256s.present
          ? data.photoSha256s.value
          : this.photoSha256s,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProtectedSpeciesEventData(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('operationId: $operationId, ')
          ..write('speciesCode: $speciesCode, ')
          ..write('observedAtMs: $observedAtMs, ')
          ..write('latE6: $latE6, ')
          ..write('lonE6: $lonE6, ')
          ..write('countEst: $countEst, ')
          ..write('weightPerIndG: $weightPerIndG, ')
          ..write('sizeEstMm: $sizeEstMm, ')
          ..write('encounterType: $encounterType, ')
          ..write('condition: $condition, ')
          ..write('notes: $notes, ')
          ..write('photoSha256s: $photoSha256s')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tripId,
    operationId,
    speciesCode,
    observedAtMs,
    latE6,
    lonE6,
    countEst,
    weightPerIndG,
    sizeEstMm,
    encounterType,
    condition,
    notes,
    photoSha256s,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProtectedSpeciesEventData &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.operationId == this.operationId &&
          other.speciesCode == this.speciesCode &&
          other.observedAtMs == this.observedAtMs &&
          other.latE6 == this.latE6 &&
          other.lonE6 == this.lonE6 &&
          other.countEst == this.countEst &&
          other.weightPerIndG == this.weightPerIndG &&
          other.sizeEstMm == this.sizeEstMm &&
          other.encounterType == this.encounterType &&
          other.condition == this.condition &&
          other.notes == this.notes &&
          other.photoSha256s == this.photoSha256s);
}

class ProtectedSpeciesEventCompanion
    extends UpdateCompanion<ProtectedSpeciesEventData> {
  final Value<String> id;
  final Value<String> tripId;
  final Value<String?> operationId;
  final Value<String?> speciesCode;
  final Value<int?> observedAtMs;
  final Value<int?> latE6;
  final Value<int?> lonE6;
  final Value<int?> countEst;
  final Value<int?> weightPerIndG;
  final Value<int?> sizeEstMm;
  final Value<String?> encounterType;
  final Value<String?> condition;
  final Value<String?> notes;
  final Value<String?> photoSha256s;
  final Value<int> rowid;
  const ProtectedSpeciesEventCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.operationId = const Value.absent(),
    this.speciesCode = const Value.absent(),
    this.observedAtMs = const Value.absent(),
    this.latE6 = const Value.absent(),
    this.lonE6 = const Value.absent(),
    this.countEst = const Value.absent(),
    this.weightPerIndG = const Value.absent(),
    this.sizeEstMm = const Value.absent(),
    this.encounterType = const Value.absent(),
    this.condition = const Value.absent(),
    this.notes = const Value.absent(),
    this.photoSha256s = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProtectedSpeciesEventCompanion.insert({
    required String id,
    required String tripId,
    this.operationId = const Value.absent(),
    this.speciesCode = const Value.absent(),
    this.observedAtMs = const Value.absent(),
    this.latE6 = const Value.absent(),
    this.lonE6 = const Value.absent(),
    this.countEst = const Value.absent(),
    this.weightPerIndG = const Value.absent(),
    this.sizeEstMm = const Value.absent(),
    this.encounterType = const Value.absent(),
    this.condition = const Value.absent(),
    this.notes = const Value.absent(),
    this.photoSha256s = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tripId = Value(tripId);
  static Insertable<ProtectedSpeciesEventData> custom({
    Expression<String>? id,
    Expression<String>? tripId,
    Expression<String>? operationId,
    Expression<String>? speciesCode,
    Expression<int>? observedAtMs,
    Expression<int>? latE6,
    Expression<int>? lonE6,
    Expression<int>? countEst,
    Expression<int>? weightPerIndG,
    Expression<int>? sizeEstMm,
    Expression<String>? encounterType,
    Expression<String>? condition,
    Expression<String>? notes,
    Expression<String>? photoSha256s,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (operationId != null) 'operation_id': operationId,
      if (speciesCode != null) 'species_code': speciesCode,
      if (observedAtMs != null) 'observed_at_ms': observedAtMs,
      if (latE6 != null) 'lat_e6': latE6,
      if (lonE6 != null) 'lon_e6': lonE6,
      if (countEst != null) 'count_est': countEst,
      if (weightPerIndG != null) 'weight_per_ind_g': weightPerIndG,
      if (sizeEstMm != null) 'size_est_mm': sizeEstMm,
      if (encounterType != null) 'encounter_type': encounterType,
      if (condition != null) 'condition': condition,
      if (notes != null) 'notes': notes,
      if (photoSha256s != null) 'photo_sha256s': photoSha256s,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProtectedSpeciesEventCompanion copyWith({
    Value<String>? id,
    Value<String>? tripId,
    Value<String?>? operationId,
    Value<String?>? speciesCode,
    Value<int?>? observedAtMs,
    Value<int?>? latE6,
    Value<int?>? lonE6,
    Value<int?>? countEst,
    Value<int?>? weightPerIndG,
    Value<int?>? sizeEstMm,
    Value<String?>? encounterType,
    Value<String?>? condition,
    Value<String?>? notes,
    Value<String?>? photoSha256s,
    Value<int>? rowid,
  }) {
    return ProtectedSpeciesEventCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      operationId: operationId ?? this.operationId,
      speciesCode: speciesCode ?? this.speciesCode,
      observedAtMs: observedAtMs ?? this.observedAtMs,
      latE6: latE6 ?? this.latE6,
      lonE6: lonE6 ?? this.lonE6,
      countEst: countEst ?? this.countEst,
      weightPerIndG: weightPerIndG ?? this.weightPerIndG,
      sizeEstMm: sizeEstMm ?? this.sizeEstMm,
      encounterType: encounterType ?? this.encounterType,
      condition: condition ?? this.condition,
      notes: notes ?? this.notes,
      photoSha256s: photoSha256s ?? this.photoSha256s,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (operationId.present) {
      map['operation_id'] = Variable<String>(operationId.value);
    }
    if (speciesCode.present) {
      map['species_code'] = Variable<String>(speciesCode.value);
    }
    if (observedAtMs.present) {
      map['observed_at_ms'] = Variable<int>(observedAtMs.value);
    }
    if (latE6.present) {
      map['lat_e6'] = Variable<int>(latE6.value);
    }
    if (lonE6.present) {
      map['lon_e6'] = Variable<int>(lonE6.value);
    }
    if (countEst.present) {
      map['count_est'] = Variable<int>(countEst.value);
    }
    if (weightPerIndG.present) {
      map['weight_per_ind_g'] = Variable<int>(weightPerIndG.value);
    }
    if (sizeEstMm.present) {
      map['size_est_mm'] = Variable<int>(sizeEstMm.value);
    }
    if (encounterType.present) {
      map['encounter_type'] = Variable<String>(encounterType.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (photoSha256s.present) {
      map['photo_sha256s'] = Variable<String>(photoSha256s.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProtectedSpeciesEventCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('operationId: $operationId, ')
          ..write('speciesCode: $speciesCode, ')
          ..write('observedAtMs: $observedAtMs, ')
          ..write('latE6: $latE6, ')
          ..write('lonE6: $lonE6, ')
          ..write('countEst: $countEst, ')
          ..write('weightPerIndG: $weightPerIndG, ')
          ..write('sizeEstMm: $sizeEstMm, ')
          ..write('encounterType: $encounterType, ')
          ..write('condition: $condition, ')
          ..write('notes: $notes, ')
          ..write('photoSha256s: $photoSha256s, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Transshipment extends Table
    with TableInfo<Transshipment, TransshipmentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Transshipment(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _occurredAtMsMeta = const VerificationMeta(
    'occurredAtMs',
  );
  late final GeneratedColumn<int> occurredAtMs = GeneratedColumn<int>(
    'occurred_at_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _latE6Meta = const VerificationMeta('latE6');
  late final GeneratedColumn<int> latE6 = GeneratedColumn<int>(
    'lat_e6',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _lonE6Meta = const VerificationMeta('lonE6');
  late final GeneratedColumn<int> lonE6 = GeneratedColumn<int>(
    'lon_e6',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _receiverRegistrationMeta =
      const VerificationMeta('receiverRegistration');
  late final GeneratedColumn<String> receiverRegistration =
      GeneratedColumn<String>(
        'receiver_registration',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const VerificationMeta _receiverLicenseMeta = const VerificationMeta(
    'receiverLicense',
  );
  late final GeneratedColumn<String> receiverLicense = GeneratedColumn<String>(
    'receiver_license',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _receiverSignatureSha256Meta =
      const VerificationMeta('receiverSignatureSha256');
  late final GeneratedColumn<String> receiverSignatureSha256 =
      GeneratedColumn<String>(
        'receiver_signature_sha256',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    occurredAtMs,
    latE6,
    lonE6,
    receiverRegistration,
    receiverLicense,
    receiverSignatureSha256,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transshipment';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransshipmentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('occurred_at_ms')) {
      context.handle(
        _occurredAtMsMeta,
        occurredAtMs.isAcceptableOrUnknown(
          data['occurred_at_ms']!,
          _occurredAtMsMeta,
        ),
      );
    }
    if (data.containsKey('lat_e6')) {
      context.handle(
        _latE6Meta,
        latE6.isAcceptableOrUnknown(data['lat_e6']!, _latE6Meta),
      );
    }
    if (data.containsKey('lon_e6')) {
      context.handle(
        _lonE6Meta,
        lonE6.isAcceptableOrUnknown(data['lon_e6']!, _lonE6Meta),
      );
    }
    if (data.containsKey('receiver_registration')) {
      context.handle(
        _receiverRegistrationMeta,
        receiverRegistration.isAcceptableOrUnknown(
          data['receiver_registration']!,
          _receiverRegistrationMeta,
        ),
      );
    }
    if (data.containsKey('receiver_license')) {
      context.handle(
        _receiverLicenseMeta,
        receiverLicense.isAcceptableOrUnknown(
          data['receiver_license']!,
          _receiverLicenseMeta,
        ),
      );
    }
    if (data.containsKey('receiver_signature_sha256')) {
      context.handle(
        _receiverSignatureSha256Meta,
        receiverSignatureSha256.isAcceptableOrUnknown(
          data['receiver_signature_sha256']!,
          _receiverSignatureSha256Meta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransshipmentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransshipmentData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      occurredAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}occurred_at_ms'],
      ),
      latE6: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lat_e6'],
      ),
      lonE6: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lon_e6'],
      ),
      receiverRegistration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receiver_registration'],
      ),
      receiverLicense: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receiver_license'],
      ),
      receiverSignatureSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receiver_signature_sha256'],
      ),
    );
  }

  @override
  Transshipment createAlias(String alias) {
    return Transshipment(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class TransshipmentData extends DataClass
    implements Insertable<TransshipmentData> {
  final String id;
  final String tripId;
  final int? occurredAtMs;
  final int? latE6;
  final int? lonE6;
  final String? receiverRegistration;
  final String? receiverLicense;
  final String? receiverSignatureSha256;
  const TransshipmentData({
    required this.id,
    required this.tripId,
    this.occurredAtMs,
    this.latE6,
    this.lonE6,
    this.receiverRegistration,
    this.receiverLicense,
    this.receiverSignatureSha256,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['trip_id'] = Variable<String>(tripId);
    if (!nullToAbsent || occurredAtMs != null) {
      map['occurred_at_ms'] = Variable<int>(occurredAtMs);
    }
    if (!nullToAbsent || latE6 != null) {
      map['lat_e6'] = Variable<int>(latE6);
    }
    if (!nullToAbsent || lonE6 != null) {
      map['lon_e6'] = Variable<int>(lonE6);
    }
    if (!nullToAbsent || receiverRegistration != null) {
      map['receiver_registration'] = Variable<String>(receiverRegistration);
    }
    if (!nullToAbsent || receiverLicense != null) {
      map['receiver_license'] = Variable<String>(receiverLicense);
    }
    if (!nullToAbsent || receiverSignatureSha256 != null) {
      map['receiver_signature_sha256'] = Variable<String>(
        receiverSignatureSha256,
      );
    }
    return map;
  }

  TransshipmentCompanion toCompanion(bool nullToAbsent) {
    return TransshipmentCompanion(
      id: Value(id),
      tripId: Value(tripId),
      occurredAtMs: occurredAtMs == null && nullToAbsent
          ? const Value.absent()
          : Value(occurredAtMs),
      latE6: latE6 == null && nullToAbsent
          ? const Value.absent()
          : Value(latE6),
      lonE6: lonE6 == null && nullToAbsent
          ? const Value.absent()
          : Value(lonE6),
      receiverRegistration: receiverRegistration == null && nullToAbsent
          ? const Value.absent()
          : Value(receiverRegistration),
      receiverLicense: receiverLicense == null && nullToAbsent
          ? const Value.absent()
          : Value(receiverLicense),
      receiverSignatureSha256: receiverSignatureSha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(receiverSignatureSha256),
    );
  }

  factory TransshipmentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransshipmentData(
      id: serializer.fromJson<String>(json['id']),
      tripId: serializer.fromJson<String>(json['trip_id']),
      occurredAtMs: serializer.fromJson<int?>(json['occurred_at_ms']),
      latE6: serializer.fromJson<int?>(json['lat_e6']),
      lonE6: serializer.fromJson<int?>(json['lon_e6']),
      receiverRegistration: serializer.fromJson<String?>(
        json['receiver_registration'],
      ),
      receiverLicense: serializer.fromJson<String?>(json['receiver_license']),
      receiverSignatureSha256: serializer.fromJson<String?>(
        json['receiver_signature_sha256'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'trip_id': serializer.toJson<String>(tripId),
      'occurred_at_ms': serializer.toJson<int?>(occurredAtMs),
      'lat_e6': serializer.toJson<int?>(latE6),
      'lon_e6': serializer.toJson<int?>(lonE6),
      'receiver_registration': serializer.toJson<String?>(receiverRegistration),
      'receiver_license': serializer.toJson<String?>(receiverLicense),
      'receiver_signature_sha256': serializer.toJson<String?>(
        receiverSignatureSha256,
      ),
    };
  }

  TransshipmentData copyWith({
    String? id,
    String? tripId,
    Value<int?> occurredAtMs = const Value.absent(),
    Value<int?> latE6 = const Value.absent(),
    Value<int?> lonE6 = const Value.absent(),
    Value<String?> receiverRegistration = const Value.absent(),
    Value<String?> receiverLicense = const Value.absent(),
    Value<String?> receiverSignatureSha256 = const Value.absent(),
  }) => TransshipmentData(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    occurredAtMs: occurredAtMs.present ? occurredAtMs.value : this.occurredAtMs,
    latE6: latE6.present ? latE6.value : this.latE6,
    lonE6: lonE6.present ? lonE6.value : this.lonE6,
    receiverRegistration: receiverRegistration.present
        ? receiverRegistration.value
        : this.receiverRegistration,
    receiverLicense: receiverLicense.present
        ? receiverLicense.value
        : this.receiverLicense,
    receiverSignatureSha256: receiverSignatureSha256.present
        ? receiverSignatureSha256.value
        : this.receiverSignatureSha256,
  );
  TransshipmentData copyWithCompanion(TransshipmentCompanion data) {
    return TransshipmentData(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      occurredAtMs: data.occurredAtMs.present
          ? data.occurredAtMs.value
          : this.occurredAtMs,
      latE6: data.latE6.present ? data.latE6.value : this.latE6,
      lonE6: data.lonE6.present ? data.lonE6.value : this.lonE6,
      receiverRegistration: data.receiverRegistration.present
          ? data.receiverRegistration.value
          : this.receiverRegistration,
      receiverLicense: data.receiverLicense.present
          ? data.receiverLicense.value
          : this.receiverLicense,
      receiverSignatureSha256: data.receiverSignatureSha256.present
          ? data.receiverSignatureSha256.value
          : this.receiverSignatureSha256,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransshipmentData(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('occurredAtMs: $occurredAtMs, ')
          ..write('latE6: $latE6, ')
          ..write('lonE6: $lonE6, ')
          ..write('receiverRegistration: $receiverRegistration, ')
          ..write('receiverLicense: $receiverLicense, ')
          ..write('receiverSignatureSha256: $receiverSignatureSha256')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tripId,
    occurredAtMs,
    latE6,
    lonE6,
    receiverRegistration,
    receiverLicense,
    receiverSignatureSha256,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransshipmentData &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.occurredAtMs == this.occurredAtMs &&
          other.latE6 == this.latE6 &&
          other.lonE6 == this.lonE6 &&
          other.receiverRegistration == this.receiverRegistration &&
          other.receiverLicense == this.receiverLicense &&
          other.receiverSignatureSha256 == this.receiverSignatureSha256);
}

class TransshipmentCompanion extends UpdateCompanion<TransshipmentData> {
  final Value<String> id;
  final Value<String> tripId;
  final Value<int?> occurredAtMs;
  final Value<int?> latE6;
  final Value<int?> lonE6;
  final Value<String?> receiverRegistration;
  final Value<String?> receiverLicense;
  final Value<String?> receiverSignatureSha256;
  final Value<int> rowid;
  const TransshipmentCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.occurredAtMs = const Value.absent(),
    this.latE6 = const Value.absent(),
    this.lonE6 = const Value.absent(),
    this.receiverRegistration = const Value.absent(),
    this.receiverLicense = const Value.absent(),
    this.receiverSignatureSha256 = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransshipmentCompanion.insert({
    required String id,
    required String tripId,
    this.occurredAtMs = const Value.absent(),
    this.latE6 = const Value.absent(),
    this.lonE6 = const Value.absent(),
    this.receiverRegistration = const Value.absent(),
    this.receiverLicense = const Value.absent(),
    this.receiverSignatureSha256 = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tripId = Value(tripId);
  static Insertable<TransshipmentData> custom({
    Expression<String>? id,
    Expression<String>? tripId,
    Expression<int>? occurredAtMs,
    Expression<int>? latE6,
    Expression<int>? lonE6,
    Expression<String>? receiverRegistration,
    Expression<String>? receiverLicense,
    Expression<String>? receiverSignatureSha256,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (occurredAtMs != null) 'occurred_at_ms': occurredAtMs,
      if (latE6 != null) 'lat_e6': latE6,
      if (lonE6 != null) 'lon_e6': lonE6,
      if (receiverRegistration != null)
        'receiver_registration': receiverRegistration,
      if (receiverLicense != null) 'receiver_license': receiverLicense,
      if (receiverSignatureSha256 != null)
        'receiver_signature_sha256': receiverSignatureSha256,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransshipmentCompanion copyWith({
    Value<String>? id,
    Value<String>? tripId,
    Value<int?>? occurredAtMs,
    Value<int?>? latE6,
    Value<int?>? lonE6,
    Value<String?>? receiverRegistration,
    Value<String?>? receiverLicense,
    Value<String?>? receiverSignatureSha256,
    Value<int>? rowid,
  }) {
    return TransshipmentCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      occurredAtMs: occurredAtMs ?? this.occurredAtMs,
      latE6: latE6 ?? this.latE6,
      lonE6: lonE6 ?? this.lonE6,
      receiverRegistration: receiverRegistration ?? this.receiverRegistration,
      receiverLicense: receiverLicense ?? this.receiverLicense,
      receiverSignatureSha256:
          receiverSignatureSha256 ?? this.receiverSignatureSha256,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (occurredAtMs.present) {
      map['occurred_at_ms'] = Variable<int>(occurredAtMs.value);
    }
    if (latE6.present) {
      map['lat_e6'] = Variable<int>(latE6.value);
    }
    if (lonE6.present) {
      map['lon_e6'] = Variable<int>(lonE6.value);
    }
    if (receiverRegistration.present) {
      map['receiver_registration'] = Variable<String>(
        receiverRegistration.value,
      );
    }
    if (receiverLicense.present) {
      map['receiver_license'] = Variable<String>(receiverLicense.value);
    }
    if (receiverSignatureSha256.present) {
      map['receiver_signature_sha256'] = Variable<String>(
        receiverSignatureSha256.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransshipmentCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('occurredAtMs: $occurredAtMs, ')
          ..write('latE6: $latE6, ')
          ..write('lonE6: $lonE6, ')
          ..write('receiverRegistration: $receiverRegistration, ')
          ..write('receiverLicense: $receiverLicense, ')
          ..write('receiverSignatureSha256: $receiverSignatureSha256, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class TransshipmentItem extends Table
    with TableInfo<TransshipmentItem, TransshipmentItemData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  TransshipmentItem(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _transshipmentIdMeta = const VerificationMeta(
    'transshipmentId',
  );
  late final GeneratedColumn<String> transshipmentId = GeneratedColumn<String>(
    'transshipment_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _speciesCodeMeta = const VerificationMeta(
    'speciesCode',
  );
  late final GeneratedColumn<String> speciesCode = GeneratedColumn<String>(
    'species_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _weightGMeta = const VerificationMeta(
    'weightG',
  );
  late final GeneratedColumn<int> weightG = GeneratedColumn<int>(
    'weight_g',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    transshipmentId,
    speciesCode,
    weightG,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transshipment_item';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransshipmentItemData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('transshipment_id')) {
      context.handle(
        _transshipmentIdMeta,
        transshipmentId.isAcceptableOrUnknown(
          data['transshipment_id']!,
          _transshipmentIdMeta,
        ),
      );
    }
    if (data.containsKey('species_code')) {
      context.handle(
        _speciesCodeMeta,
        speciesCode.isAcceptableOrUnknown(
          data['species_code']!,
          _speciesCodeMeta,
        ),
      );
    }
    if (data.containsKey('weight_g')) {
      context.handle(
        _weightGMeta,
        weightG.isAcceptableOrUnknown(data['weight_g']!, _weightGMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransshipmentItemData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransshipmentItemData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      transshipmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transshipment_id'],
      ),
      speciesCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species_code'],
      ),
      weightG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weight_g'],
      ),
    );
  }

  @override
  TransshipmentItem createAlias(String alias) {
    return TransshipmentItem(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class TransshipmentItemData extends DataClass
    implements Insertable<TransshipmentItemData> {
  final String id;
  final String tripId;
  final String? transshipmentId;
  final String? speciesCode;
  final int? weightG;
  const TransshipmentItemData({
    required this.id,
    required this.tripId,
    this.transshipmentId,
    this.speciesCode,
    this.weightG,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['trip_id'] = Variable<String>(tripId);
    if (!nullToAbsent || transshipmentId != null) {
      map['transshipment_id'] = Variable<String>(transshipmentId);
    }
    if (!nullToAbsent || speciesCode != null) {
      map['species_code'] = Variable<String>(speciesCode);
    }
    if (!nullToAbsent || weightG != null) {
      map['weight_g'] = Variable<int>(weightG);
    }
    return map;
  }

  TransshipmentItemCompanion toCompanion(bool nullToAbsent) {
    return TransshipmentItemCompanion(
      id: Value(id),
      tripId: Value(tripId),
      transshipmentId: transshipmentId == null && nullToAbsent
          ? const Value.absent()
          : Value(transshipmentId),
      speciesCode: speciesCode == null && nullToAbsent
          ? const Value.absent()
          : Value(speciesCode),
      weightG: weightG == null && nullToAbsent
          ? const Value.absent()
          : Value(weightG),
    );
  }

  factory TransshipmentItemData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransshipmentItemData(
      id: serializer.fromJson<String>(json['id']),
      tripId: serializer.fromJson<String>(json['trip_id']),
      transshipmentId: serializer.fromJson<String?>(json['transshipment_id']),
      speciesCode: serializer.fromJson<String?>(json['species_code']),
      weightG: serializer.fromJson<int?>(json['weight_g']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'trip_id': serializer.toJson<String>(tripId),
      'transshipment_id': serializer.toJson<String?>(transshipmentId),
      'species_code': serializer.toJson<String?>(speciesCode),
      'weight_g': serializer.toJson<int?>(weightG),
    };
  }

  TransshipmentItemData copyWith({
    String? id,
    String? tripId,
    Value<String?> transshipmentId = const Value.absent(),
    Value<String?> speciesCode = const Value.absent(),
    Value<int?> weightG = const Value.absent(),
  }) => TransshipmentItemData(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    transshipmentId: transshipmentId.present
        ? transshipmentId.value
        : this.transshipmentId,
    speciesCode: speciesCode.present ? speciesCode.value : this.speciesCode,
    weightG: weightG.present ? weightG.value : this.weightG,
  );
  TransshipmentItemData copyWithCompanion(TransshipmentItemCompanion data) {
    return TransshipmentItemData(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      transshipmentId: data.transshipmentId.present
          ? data.transshipmentId.value
          : this.transshipmentId,
      speciesCode: data.speciesCode.present
          ? data.speciesCode.value
          : this.speciesCode,
      weightG: data.weightG.present ? data.weightG.value : this.weightG,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransshipmentItemData(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('transshipmentId: $transshipmentId, ')
          ..write('speciesCode: $speciesCode, ')
          ..write('weightG: $weightG')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, tripId, transshipmentId, speciesCode, weightG);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransshipmentItemData &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.transshipmentId == this.transshipmentId &&
          other.speciesCode == this.speciesCode &&
          other.weightG == this.weightG);
}

class TransshipmentItemCompanion
    extends UpdateCompanion<TransshipmentItemData> {
  final Value<String> id;
  final Value<String> tripId;
  final Value<String?> transshipmentId;
  final Value<String?> speciesCode;
  final Value<int?> weightG;
  final Value<int> rowid;
  const TransshipmentItemCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.transshipmentId = const Value.absent(),
    this.speciesCode = const Value.absent(),
    this.weightG = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransshipmentItemCompanion.insert({
    required String id,
    required String tripId,
    this.transshipmentId = const Value.absent(),
    this.speciesCode = const Value.absent(),
    this.weightG = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tripId = Value(tripId);
  static Insertable<TransshipmentItemData> custom({
    Expression<String>? id,
    Expression<String>? tripId,
    Expression<String>? transshipmentId,
    Expression<String>? speciesCode,
    Expression<int>? weightG,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (transshipmentId != null) 'transshipment_id': transshipmentId,
      if (speciesCode != null) 'species_code': speciesCode,
      if (weightG != null) 'weight_g': weightG,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransshipmentItemCompanion copyWith({
    Value<String>? id,
    Value<String>? tripId,
    Value<String?>? transshipmentId,
    Value<String?>? speciesCode,
    Value<int?>? weightG,
    Value<int>? rowid,
  }) {
    return TransshipmentItemCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      transshipmentId: transshipmentId ?? this.transshipmentId,
      speciesCode: speciesCode ?? this.speciesCode,
      weightG: weightG ?? this.weightG,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (transshipmentId.present) {
      map['transshipment_id'] = Variable<String>(transshipmentId.value);
    }
    if (speciesCode.present) {
      map['species_code'] = Variable<String>(speciesCode.value);
    }
    if (weightG.present) {
      map['weight_g'] = Variable<int>(weightG.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransshipmentItemCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('transshipmentId: $transshipmentId, ')
          ..write('speciesCode: $speciesCode, ')
          ..write('weightG: $weightG, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Note extends Table with TableInfo<Note, NoteData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Note(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _occurredAtMsMeta = const VerificationMeta(
    'occurredAtMs',
  );
  late final GeneratedColumn<int> occurredAtMs = GeneratedColumn<int>(
    'occurred_at_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _latE6Meta = const VerificationMeta('latE6');
  late final GeneratedColumn<int> latE6 = GeneratedColumn<int>(
    'lat_e6',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _lonE6Meta = const VerificationMeta('lonE6');
  late final GeneratedColumn<int> lonE6 = GeneratedColumn<int>(
    'lon_e6',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _noteTextMeta = const VerificationMeta(
    'noteText',
  );
  late final GeneratedColumn<String> noteText = GeneratedColumn<String>(
    'text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _photoSha256sMeta = const VerificationMeta(
    'photoSha256s',
  );
  late final GeneratedColumn<String> photoSha256s = GeneratedColumn<String>(
    'photo_sha256s',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tripId,
    occurredAtMs,
    latE6,
    lonE6,
    noteText,
    photoSha256s,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'note';
  @override
  VerificationContext validateIntegrity(
    Insertable<NoteData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('occurred_at_ms')) {
      context.handle(
        _occurredAtMsMeta,
        occurredAtMs.isAcceptableOrUnknown(
          data['occurred_at_ms']!,
          _occurredAtMsMeta,
        ),
      );
    }
    if (data.containsKey('lat_e6')) {
      context.handle(
        _latE6Meta,
        latE6.isAcceptableOrUnknown(data['lat_e6']!, _latE6Meta),
      );
    }
    if (data.containsKey('lon_e6')) {
      context.handle(
        _lonE6Meta,
        lonE6.isAcceptableOrUnknown(data['lon_e6']!, _lonE6Meta),
      );
    }
    if (data.containsKey('text')) {
      context.handle(
        _noteTextMeta,
        noteText.isAcceptableOrUnknown(data['text']!, _noteTextMeta),
      );
    }
    if (data.containsKey('photo_sha256s')) {
      context.handle(
        _photoSha256sMeta,
        photoSha256s.isAcceptableOrUnknown(
          data['photo_sha256s']!,
          _photoSha256sMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NoteData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NoteData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      occurredAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}occurred_at_ms'],
      ),
      latE6: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lat_e6'],
      ),
      lonE6: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lon_e6'],
      ),
      noteText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text'],
      ),
      photoSha256s: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_sha256s'],
      ),
    );
  }

  @override
  Note createAlias(String alias) {
    return Note(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class NoteData extends DataClass implements Insertable<NoteData> {
  final String id;
  final String tripId;
  final int? occurredAtMs;
  final int? latE6;
  final int? lonE6;
  final String? noteText;
  final String? photoSha256s;
  const NoteData({
    required this.id,
    required this.tripId,
    this.occurredAtMs,
    this.latE6,
    this.lonE6,
    this.noteText,
    this.photoSha256s,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['trip_id'] = Variable<String>(tripId);
    if (!nullToAbsent || occurredAtMs != null) {
      map['occurred_at_ms'] = Variable<int>(occurredAtMs);
    }
    if (!nullToAbsent || latE6 != null) {
      map['lat_e6'] = Variable<int>(latE6);
    }
    if (!nullToAbsent || lonE6 != null) {
      map['lon_e6'] = Variable<int>(lonE6);
    }
    if (!nullToAbsent || noteText != null) {
      map['text'] = Variable<String>(noteText);
    }
    if (!nullToAbsent || photoSha256s != null) {
      map['photo_sha256s'] = Variable<String>(photoSha256s);
    }
    return map;
  }

  NoteCompanion toCompanion(bool nullToAbsent) {
    return NoteCompanion(
      id: Value(id),
      tripId: Value(tripId),
      occurredAtMs: occurredAtMs == null && nullToAbsent
          ? const Value.absent()
          : Value(occurredAtMs),
      latE6: latE6 == null && nullToAbsent
          ? const Value.absent()
          : Value(latE6),
      lonE6: lonE6 == null && nullToAbsent
          ? const Value.absent()
          : Value(lonE6),
      noteText: noteText == null && nullToAbsent
          ? const Value.absent()
          : Value(noteText),
      photoSha256s: photoSha256s == null && nullToAbsent
          ? const Value.absent()
          : Value(photoSha256s),
    );
  }

  factory NoteData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NoteData(
      id: serializer.fromJson<String>(json['id']),
      tripId: serializer.fromJson<String>(json['trip_id']),
      occurredAtMs: serializer.fromJson<int?>(json['occurred_at_ms']),
      latE6: serializer.fromJson<int?>(json['lat_e6']),
      lonE6: serializer.fromJson<int?>(json['lon_e6']),
      noteText: serializer.fromJson<String?>(json['text']),
      photoSha256s: serializer.fromJson<String?>(json['photo_sha256s']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'trip_id': serializer.toJson<String>(tripId),
      'occurred_at_ms': serializer.toJson<int?>(occurredAtMs),
      'lat_e6': serializer.toJson<int?>(latE6),
      'lon_e6': serializer.toJson<int?>(lonE6),
      'text': serializer.toJson<String?>(noteText),
      'photo_sha256s': serializer.toJson<String?>(photoSha256s),
    };
  }

  NoteData copyWith({
    String? id,
    String? tripId,
    Value<int?> occurredAtMs = const Value.absent(),
    Value<int?> latE6 = const Value.absent(),
    Value<int?> lonE6 = const Value.absent(),
    Value<String?> noteText = const Value.absent(),
    Value<String?> photoSha256s = const Value.absent(),
  }) => NoteData(
    id: id ?? this.id,
    tripId: tripId ?? this.tripId,
    occurredAtMs: occurredAtMs.present ? occurredAtMs.value : this.occurredAtMs,
    latE6: latE6.present ? latE6.value : this.latE6,
    lonE6: lonE6.present ? lonE6.value : this.lonE6,
    noteText: noteText.present ? noteText.value : this.noteText,
    photoSha256s: photoSha256s.present ? photoSha256s.value : this.photoSha256s,
  );
  NoteData copyWithCompanion(NoteCompanion data) {
    return NoteData(
      id: data.id.present ? data.id.value : this.id,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      occurredAtMs: data.occurredAtMs.present
          ? data.occurredAtMs.value
          : this.occurredAtMs,
      latE6: data.latE6.present ? data.latE6.value : this.latE6,
      lonE6: data.lonE6.present ? data.lonE6.value : this.lonE6,
      noteText: data.noteText.present ? data.noteText.value : this.noteText,
      photoSha256s: data.photoSha256s.present
          ? data.photoSha256s.value
          : this.photoSha256s,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NoteData(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('occurredAtMs: $occurredAtMs, ')
          ..write('latE6: $latE6, ')
          ..write('lonE6: $lonE6, ')
          ..write('noteText: $noteText, ')
          ..write('photoSha256s: $photoSha256s')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tripId,
    occurredAtMs,
    latE6,
    lonE6,
    noteText,
    photoSha256s,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NoteData &&
          other.id == this.id &&
          other.tripId == this.tripId &&
          other.occurredAtMs == this.occurredAtMs &&
          other.latE6 == this.latE6 &&
          other.lonE6 == this.lonE6 &&
          other.noteText == this.noteText &&
          other.photoSha256s == this.photoSha256s);
}

class NoteCompanion extends UpdateCompanion<NoteData> {
  final Value<String> id;
  final Value<String> tripId;
  final Value<int?> occurredAtMs;
  final Value<int?> latE6;
  final Value<int?> lonE6;
  final Value<String?> noteText;
  final Value<String?> photoSha256s;
  final Value<int> rowid;
  const NoteCompanion({
    this.id = const Value.absent(),
    this.tripId = const Value.absent(),
    this.occurredAtMs = const Value.absent(),
    this.latE6 = const Value.absent(),
    this.lonE6 = const Value.absent(),
    this.noteText = const Value.absent(),
    this.photoSha256s = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NoteCompanion.insert({
    required String id,
    required String tripId,
    this.occurredAtMs = const Value.absent(),
    this.latE6 = const Value.absent(),
    this.lonE6 = const Value.absent(),
    this.noteText = const Value.absent(),
    this.photoSha256s = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tripId = Value(tripId);
  static Insertable<NoteData> custom({
    Expression<String>? id,
    Expression<String>? tripId,
    Expression<int>? occurredAtMs,
    Expression<int>? latE6,
    Expression<int>? lonE6,
    Expression<String>? noteText,
    Expression<String>? photoSha256s,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tripId != null) 'trip_id': tripId,
      if (occurredAtMs != null) 'occurred_at_ms': occurredAtMs,
      if (latE6 != null) 'lat_e6': latE6,
      if (lonE6 != null) 'lon_e6': lonE6,
      if (noteText != null) 'text': noteText,
      if (photoSha256s != null) 'photo_sha256s': photoSha256s,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NoteCompanion copyWith({
    Value<String>? id,
    Value<String>? tripId,
    Value<int?>? occurredAtMs,
    Value<int?>? latE6,
    Value<int?>? lonE6,
    Value<String?>? noteText,
    Value<String?>? photoSha256s,
    Value<int>? rowid,
  }) {
    return NoteCompanion(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      occurredAtMs: occurredAtMs ?? this.occurredAtMs,
      latE6: latE6 ?? this.latE6,
      lonE6: lonE6 ?? this.lonE6,
      noteText: noteText ?? this.noteText,
      photoSha256s: photoSha256s ?? this.photoSha256s,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (occurredAtMs.present) {
      map['occurred_at_ms'] = Variable<int>(occurredAtMs.value);
    }
    if (latE6.present) {
      map['lat_e6'] = Variable<int>(latE6.value);
    }
    if (lonE6.present) {
      map['lon_e6'] = Variable<int>(lonE6.value);
    }
    if (noteText.present) {
      map['text'] = Variable<String>(noteText.value);
    }
    if (photoSha256s.present) {
      map['photo_sha256s'] = Variable<String>(photoSha256s.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NoteCompanion(')
          ..write('id: $id, ')
          ..write('tripId: $tripId, ')
          ..write('occurredAtMs: $occurredAtMs, ')
          ..write('latE6: $latE6, ')
          ..write('lonE6: $lonE6, ')
          ..write('noteText: $noteText, ')
          ..write('photoSha256s: $photoSha256s, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Person extends Table with TableInfo<Person, PersonData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Person(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _dateOfBirthMeta = const VerificationMeta(
    'dateOfBirth',
  );
  late final GeneratedColumn<String> dateOfBirth = GeneratedColumn<String>(
    'date_of_birth',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    role,
    fullName,
    dateOfBirth,
    address,
    phone,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'person';
  @override
  VerificationContext validateIntegrity(
    Insertable<PersonData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    }
    if (data.containsKey('date_of_birth')) {
      context.handle(
        _dateOfBirthMeta,
        dateOfBirth.isAcceptableOrUnknown(
          data['date_of_birth']!,
          _dateOfBirthMeta,
        ),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PersonData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PersonData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      ),
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      ),
      dateOfBirth: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_of_birth'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
    );
  }

  @override
  Person createAlias(String alias) {
    return Person(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class PersonData extends DataClass implements Insertable<PersonData> {
  final String id;
  final String? role;
  final String? fullName;
  final String? dateOfBirth;
  final String? address;
  final String? phone;
  const PersonData({
    required this.id,
    this.role,
    this.fullName,
    this.dateOfBirth,
    this.address,
    this.phone,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || role != null) {
      map['role'] = Variable<String>(role);
    }
    if (!nullToAbsent || fullName != null) {
      map['full_name'] = Variable<String>(fullName);
    }
    if (!nullToAbsent || dateOfBirth != null) {
      map['date_of_birth'] = Variable<String>(dateOfBirth);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    return map;
  }

  PersonCompanion toCompanion(bool nullToAbsent) {
    return PersonCompanion(
      id: Value(id),
      role: role == null && nullToAbsent ? const Value.absent() : Value(role),
      fullName: fullName == null && nullToAbsent
          ? const Value.absent()
          : Value(fullName),
      dateOfBirth: dateOfBirth == null && nullToAbsent
          ? const Value.absent()
          : Value(dateOfBirth),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
    );
  }

  factory PersonData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PersonData(
      id: serializer.fromJson<String>(json['id']),
      role: serializer.fromJson<String?>(json['role']),
      fullName: serializer.fromJson<String?>(json['full_name']),
      dateOfBirth: serializer.fromJson<String?>(json['date_of_birth']),
      address: serializer.fromJson<String?>(json['address']),
      phone: serializer.fromJson<String?>(json['phone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'role': serializer.toJson<String?>(role),
      'full_name': serializer.toJson<String?>(fullName),
      'date_of_birth': serializer.toJson<String?>(dateOfBirth),
      'address': serializer.toJson<String?>(address),
      'phone': serializer.toJson<String?>(phone),
    };
  }

  PersonData copyWith({
    String? id,
    Value<String?> role = const Value.absent(),
    Value<String?> fullName = const Value.absent(),
    Value<String?> dateOfBirth = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> phone = const Value.absent(),
  }) => PersonData(
    id: id ?? this.id,
    role: role.present ? role.value : this.role,
    fullName: fullName.present ? fullName.value : this.fullName,
    dateOfBirth: dateOfBirth.present ? dateOfBirth.value : this.dateOfBirth,
    address: address.present ? address.value : this.address,
    phone: phone.present ? phone.value : this.phone,
  );
  PersonData copyWithCompanion(PersonCompanion data) {
    return PersonData(
      id: data.id.present ? data.id.value : this.id,
      role: data.role.present ? data.role.value : this.role,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      dateOfBirth: data.dateOfBirth.present
          ? data.dateOfBirth.value
          : this.dateOfBirth,
      address: data.address.present ? data.address.value : this.address,
      phone: data.phone.present ? data.phone.value : this.phone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PersonData(')
          ..write('id: $id, ')
          ..write('role: $role, ')
          ..write('fullName: $fullName, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('address: $address, ')
          ..write('phone: $phone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, role, fullName, dateOfBirth, address, phone);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PersonData &&
          other.id == this.id &&
          other.role == this.role &&
          other.fullName == this.fullName &&
          other.dateOfBirth == this.dateOfBirth &&
          other.address == this.address &&
          other.phone == this.phone);
}

class PersonCompanion extends UpdateCompanion<PersonData> {
  final Value<String> id;
  final Value<String?> role;
  final Value<String?> fullName;
  final Value<String?> dateOfBirth;
  final Value<String?> address;
  final Value<String?> phone;
  final Value<int> rowid;
  const PersonCompanion({
    this.id = const Value.absent(),
    this.role = const Value.absent(),
    this.fullName = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.address = const Value.absent(),
    this.phone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PersonCompanion.insert({
    required String id,
    this.role = const Value.absent(),
    this.fullName = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.address = const Value.absent(),
    this.phone = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<PersonData> custom({
    Expression<String>? id,
    Expression<String>? role,
    Expression<String>? fullName,
    Expression<String>? dateOfBirth,
    Expression<String>? address,
    Expression<String>? phone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (role != null) 'role': role,
      if (fullName != null) 'full_name': fullName,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (address != null) 'address': address,
      if (phone != null) 'phone': phone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PersonCompanion copyWith({
    Value<String>? id,
    Value<String?>? role,
    Value<String?>? fullName,
    Value<String?>? dateOfBirth,
    Value<String?>? address,
    Value<String?>? phone,
    Value<int>? rowid,
  }) {
    return PersonCompanion(
      id: id ?? this.id,
      role: role ?? this.role,
      fullName: fullName ?? this.fullName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<String>(dateOfBirth.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersonCompanion(')
          ..write('id: $id, ')
          ..write('role: $role, ')
          ..write('fullName: $fullName, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('address: $address, ')
          ..write('phone: $phone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Vessel extends Table with TableInfo<Vessel, VesselData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Vessel(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _registrationNumberMeta =
      const VerificationMeta('registrationNumber');
  late final GeneratedColumn<String> registrationNumber =
      GeneratedColumn<String>(
        'registration_number',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const VerificationMeta _vesselNameMeta = const VerificationMeta(
    'vesselName',
  );
  late final GeneratedColumn<String> vesselName = GeneratedColumn<String>(
    'vessel_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _flagCountryMeta = const VerificationMeta(
    'flagCountry',
  );
  late final GeneratedColumn<String> flagCountry = GeneratedColumn<String>(
    'flag_country',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _lengthOverallMmMeta = const VerificationMeta(
    'lengthOverallMm',
  );
  late final GeneratedColumn<int> lengthOverallMm = GeneratedColumn<int>(
    'length_overall_mm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _enginePowerWMeta = const VerificationMeta(
    'enginePowerW',
  );
  late final GeneratedColumn<int> enginePowerW = GeneratedColumn<int>(
    'engine_power_w',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _licenseNumberMeta = const VerificationMeta(
    'licenseNumber',
  );
  late final GeneratedColumn<String> licenseNumber = GeneratedColumn<String>(
    'license_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _licenseExpiryMeta = const VerificationMeta(
    'licenseExpiry',
  );
  late final GeneratedColumn<String> licenseExpiry = GeneratedColumn<String>(
    'license_expiry',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _mainGearCodeMeta = const VerificationMeta(
    'mainGearCode',
  );
  late final GeneratedColumn<String> mainGearCode = GeneratedColumn<String>(
    'main_gear_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _secondaryGearCodesMeta =
      const VerificationMeta('secondaryGearCodes');
  late final GeneratedColumn<String> secondaryGearCodes =
      GeneratedColumn<String>(
        'secondary_gear_codes',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const VerificationMeta _homePortMeta = const VerificationMeta(
    'homePort',
  );
  late final GeneratedColumn<String> homePort = GeneratedColumn<String>(
    'home_port',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _hasGpsMeta = const VerificationMeta('hasGps');
  late final GeneratedColumn<int> hasGps = GeneratedColumn<int>(
    'has_gps',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    registrationNumber,
    vesselName,
    flagCountry,
    lengthOverallMm,
    enginePowerW,
    ownerId,
    licenseNumber,
    licenseExpiry,
    mainGearCode,
    secondaryGearCodes,
    homePort,
    hasGps,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vessel';
  @override
  VerificationContext validateIntegrity(
    Insertable<VesselData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('registration_number')) {
      context.handle(
        _registrationNumberMeta,
        registrationNumber.isAcceptableOrUnknown(
          data['registration_number']!,
          _registrationNumberMeta,
        ),
      );
    }
    if (data.containsKey('vessel_name')) {
      context.handle(
        _vesselNameMeta,
        vesselName.isAcceptableOrUnknown(data['vessel_name']!, _vesselNameMeta),
      );
    }
    if (data.containsKey('flag_country')) {
      context.handle(
        _flagCountryMeta,
        flagCountry.isAcceptableOrUnknown(
          data['flag_country']!,
          _flagCountryMeta,
        ),
      );
    }
    if (data.containsKey('length_overall_mm')) {
      context.handle(
        _lengthOverallMmMeta,
        lengthOverallMm.isAcceptableOrUnknown(
          data['length_overall_mm']!,
          _lengthOverallMmMeta,
        ),
      );
    }
    if (data.containsKey('engine_power_w')) {
      context.handle(
        _enginePowerWMeta,
        enginePowerW.isAcceptableOrUnknown(
          data['engine_power_w']!,
          _enginePowerWMeta,
        ),
      );
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    }
    if (data.containsKey('license_number')) {
      context.handle(
        _licenseNumberMeta,
        licenseNumber.isAcceptableOrUnknown(
          data['license_number']!,
          _licenseNumberMeta,
        ),
      );
    }
    if (data.containsKey('license_expiry')) {
      context.handle(
        _licenseExpiryMeta,
        licenseExpiry.isAcceptableOrUnknown(
          data['license_expiry']!,
          _licenseExpiryMeta,
        ),
      );
    }
    if (data.containsKey('main_gear_code')) {
      context.handle(
        _mainGearCodeMeta,
        mainGearCode.isAcceptableOrUnknown(
          data['main_gear_code']!,
          _mainGearCodeMeta,
        ),
      );
    }
    if (data.containsKey('secondary_gear_codes')) {
      context.handle(
        _secondaryGearCodesMeta,
        secondaryGearCodes.isAcceptableOrUnknown(
          data['secondary_gear_codes']!,
          _secondaryGearCodesMeta,
        ),
      );
    }
    if (data.containsKey('home_port')) {
      context.handle(
        _homePortMeta,
        homePort.isAcceptableOrUnknown(data['home_port']!, _homePortMeta),
      );
    }
    if (data.containsKey('has_gps')) {
      context.handle(
        _hasGpsMeta,
        hasGps.isAcceptableOrUnknown(data['has_gps']!, _hasGpsMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VesselData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VesselData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      registrationNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}registration_number'],
      ),
      vesselName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vessel_name'],
      ),
      flagCountry: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flag_country'],
      ),
      lengthOverallMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}length_overall_mm'],
      ),
      enginePowerW: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}engine_power_w'],
      ),
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      ),
      licenseNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_number'],
      ),
      licenseExpiry: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_expiry'],
      ),
      mainGearCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}main_gear_code'],
      ),
      secondaryGearCodes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}secondary_gear_codes'],
      ),
      homePort: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}home_port'],
      ),
      hasGps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}has_gps'],
      ),
    );
  }

  @override
  Vessel createAlias(String alias) {
    return Vessel(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class VesselData extends DataClass implements Insertable<VesselData> {
  final String id;
  final String? registrationNumber;
  final String? vesselName;
  final String? flagCountry;
  final int? lengthOverallMm;
  final int? enginePowerW;
  final String? ownerId;
  final String? licenseNumber;
  final String? licenseExpiry;
  final String? mainGearCode;
  final String? secondaryGearCodes;
  final String? homePort;
  final int? hasGps;
  const VesselData({
    required this.id,
    this.registrationNumber,
    this.vesselName,
    this.flagCountry,
    this.lengthOverallMm,
    this.enginePowerW,
    this.ownerId,
    this.licenseNumber,
    this.licenseExpiry,
    this.mainGearCode,
    this.secondaryGearCodes,
    this.homePort,
    this.hasGps,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || registrationNumber != null) {
      map['registration_number'] = Variable<String>(registrationNumber);
    }
    if (!nullToAbsent || vesselName != null) {
      map['vessel_name'] = Variable<String>(vesselName);
    }
    if (!nullToAbsent || flagCountry != null) {
      map['flag_country'] = Variable<String>(flagCountry);
    }
    if (!nullToAbsent || lengthOverallMm != null) {
      map['length_overall_mm'] = Variable<int>(lengthOverallMm);
    }
    if (!nullToAbsent || enginePowerW != null) {
      map['engine_power_w'] = Variable<int>(enginePowerW);
    }
    if (!nullToAbsent || ownerId != null) {
      map['owner_id'] = Variable<String>(ownerId);
    }
    if (!nullToAbsent || licenseNumber != null) {
      map['license_number'] = Variable<String>(licenseNumber);
    }
    if (!nullToAbsent || licenseExpiry != null) {
      map['license_expiry'] = Variable<String>(licenseExpiry);
    }
    if (!nullToAbsent || mainGearCode != null) {
      map['main_gear_code'] = Variable<String>(mainGearCode);
    }
    if (!nullToAbsent || secondaryGearCodes != null) {
      map['secondary_gear_codes'] = Variable<String>(secondaryGearCodes);
    }
    if (!nullToAbsent || homePort != null) {
      map['home_port'] = Variable<String>(homePort);
    }
    if (!nullToAbsent || hasGps != null) {
      map['has_gps'] = Variable<int>(hasGps);
    }
    return map;
  }

  VesselCompanion toCompanion(bool nullToAbsent) {
    return VesselCompanion(
      id: Value(id),
      registrationNumber: registrationNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(registrationNumber),
      vesselName: vesselName == null && nullToAbsent
          ? const Value.absent()
          : Value(vesselName),
      flagCountry: flagCountry == null && nullToAbsent
          ? const Value.absent()
          : Value(flagCountry),
      lengthOverallMm: lengthOverallMm == null && nullToAbsent
          ? const Value.absent()
          : Value(lengthOverallMm),
      enginePowerW: enginePowerW == null && nullToAbsent
          ? const Value.absent()
          : Value(enginePowerW),
      ownerId: ownerId == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerId),
      licenseNumber: licenseNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(licenseNumber),
      licenseExpiry: licenseExpiry == null && nullToAbsent
          ? const Value.absent()
          : Value(licenseExpiry),
      mainGearCode: mainGearCode == null && nullToAbsent
          ? const Value.absent()
          : Value(mainGearCode),
      secondaryGearCodes: secondaryGearCodes == null && nullToAbsent
          ? const Value.absent()
          : Value(secondaryGearCodes),
      homePort: homePort == null && nullToAbsent
          ? const Value.absent()
          : Value(homePort),
      hasGps: hasGps == null && nullToAbsent
          ? const Value.absent()
          : Value(hasGps),
    );
  }

  factory VesselData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VesselData(
      id: serializer.fromJson<String>(json['id']),
      registrationNumber: serializer.fromJson<String?>(
        json['registration_number'],
      ),
      vesselName: serializer.fromJson<String?>(json['vessel_name']),
      flagCountry: serializer.fromJson<String?>(json['flag_country']),
      lengthOverallMm: serializer.fromJson<int?>(json['length_overall_mm']),
      enginePowerW: serializer.fromJson<int?>(json['engine_power_w']),
      ownerId: serializer.fromJson<String?>(json['owner_id']),
      licenseNumber: serializer.fromJson<String?>(json['license_number']),
      licenseExpiry: serializer.fromJson<String?>(json['license_expiry']),
      mainGearCode: serializer.fromJson<String?>(json['main_gear_code']),
      secondaryGearCodes: serializer.fromJson<String?>(
        json['secondary_gear_codes'],
      ),
      homePort: serializer.fromJson<String?>(json['home_port']),
      hasGps: serializer.fromJson<int?>(json['has_gps']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'registration_number': serializer.toJson<String?>(registrationNumber),
      'vessel_name': serializer.toJson<String?>(vesselName),
      'flag_country': serializer.toJson<String?>(flagCountry),
      'length_overall_mm': serializer.toJson<int?>(lengthOverallMm),
      'engine_power_w': serializer.toJson<int?>(enginePowerW),
      'owner_id': serializer.toJson<String?>(ownerId),
      'license_number': serializer.toJson<String?>(licenseNumber),
      'license_expiry': serializer.toJson<String?>(licenseExpiry),
      'main_gear_code': serializer.toJson<String?>(mainGearCode),
      'secondary_gear_codes': serializer.toJson<String?>(secondaryGearCodes),
      'home_port': serializer.toJson<String?>(homePort),
      'has_gps': serializer.toJson<int?>(hasGps),
    };
  }

  VesselData copyWith({
    String? id,
    Value<String?> registrationNumber = const Value.absent(),
    Value<String?> vesselName = const Value.absent(),
    Value<String?> flagCountry = const Value.absent(),
    Value<int?> lengthOverallMm = const Value.absent(),
    Value<int?> enginePowerW = const Value.absent(),
    Value<String?> ownerId = const Value.absent(),
    Value<String?> licenseNumber = const Value.absent(),
    Value<String?> licenseExpiry = const Value.absent(),
    Value<String?> mainGearCode = const Value.absent(),
    Value<String?> secondaryGearCodes = const Value.absent(),
    Value<String?> homePort = const Value.absent(),
    Value<int?> hasGps = const Value.absent(),
  }) => VesselData(
    id: id ?? this.id,
    registrationNumber: registrationNumber.present
        ? registrationNumber.value
        : this.registrationNumber,
    vesselName: vesselName.present ? vesselName.value : this.vesselName,
    flagCountry: flagCountry.present ? flagCountry.value : this.flagCountry,
    lengthOverallMm: lengthOverallMm.present
        ? lengthOverallMm.value
        : this.lengthOverallMm,
    enginePowerW: enginePowerW.present ? enginePowerW.value : this.enginePowerW,
    ownerId: ownerId.present ? ownerId.value : this.ownerId,
    licenseNumber: licenseNumber.present
        ? licenseNumber.value
        : this.licenseNumber,
    licenseExpiry: licenseExpiry.present
        ? licenseExpiry.value
        : this.licenseExpiry,
    mainGearCode: mainGearCode.present ? mainGearCode.value : this.mainGearCode,
    secondaryGearCodes: secondaryGearCodes.present
        ? secondaryGearCodes.value
        : this.secondaryGearCodes,
    homePort: homePort.present ? homePort.value : this.homePort,
    hasGps: hasGps.present ? hasGps.value : this.hasGps,
  );
  VesselData copyWithCompanion(VesselCompanion data) {
    return VesselData(
      id: data.id.present ? data.id.value : this.id,
      registrationNumber: data.registrationNumber.present
          ? data.registrationNumber.value
          : this.registrationNumber,
      vesselName: data.vesselName.present
          ? data.vesselName.value
          : this.vesselName,
      flagCountry: data.flagCountry.present
          ? data.flagCountry.value
          : this.flagCountry,
      lengthOverallMm: data.lengthOverallMm.present
          ? data.lengthOverallMm.value
          : this.lengthOverallMm,
      enginePowerW: data.enginePowerW.present
          ? data.enginePowerW.value
          : this.enginePowerW,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      licenseNumber: data.licenseNumber.present
          ? data.licenseNumber.value
          : this.licenseNumber,
      licenseExpiry: data.licenseExpiry.present
          ? data.licenseExpiry.value
          : this.licenseExpiry,
      mainGearCode: data.mainGearCode.present
          ? data.mainGearCode.value
          : this.mainGearCode,
      secondaryGearCodes: data.secondaryGearCodes.present
          ? data.secondaryGearCodes.value
          : this.secondaryGearCodes,
      homePort: data.homePort.present ? data.homePort.value : this.homePort,
      hasGps: data.hasGps.present ? data.hasGps.value : this.hasGps,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VesselData(')
          ..write('id: $id, ')
          ..write('registrationNumber: $registrationNumber, ')
          ..write('vesselName: $vesselName, ')
          ..write('flagCountry: $flagCountry, ')
          ..write('lengthOverallMm: $lengthOverallMm, ')
          ..write('enginePowerW: $enginePowerW, ')
          ..write('ownerId: $ownerId, ')
          ..write('licenseNumber: $licenseNumber, ')
          ..write('licenseExpiry: $licenseExpiry, ')
          ..write('mainGearCode: $mainGearCode, ')
          ..write('secondaryGearCodes: $secondaryGearCodes, ')
          ..write('homePort: $homePort, ')
          ..write('hasGps: $hasGps')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    registrationNumber,
    vesselName,
    flagCountry,
    lengthOverallMm,
    enginePowerW,
    ownerId,
    licenseNumber,
    licenseExpiry,
    mainGearCode,
    secondaryGearCodes,
    homePort,
    hasGps,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VesselData &&
          other.id == this.id &&
          other.registrationNumber == this.registrationNumber &&
          other.vesselName == this.vesselName &&
          other.flagCountry == this.flagCountry &&
          other.lengthOverallMm == this.lengthOverallMm &&
          other.enginePowerW == this.enginePowerW &&
          other.ownerId == this.ownerId &&
          other.licenseNumber == this.licenseNumber &&
          other.licenseExpiry == this.licenseExpiry &&
          other.mainGearCode == this.mainGearCode &&
          other.secondaryGearCodes == this.secondaryGearCodes &&
          other.homePort == this.homePort &&
          other.hasGps == this.hasGps);
}

class VesselCompanion extends UpdateCompanion<VesselData> {
  final Value<String> id;
  final Value<String?> registrationNumber;
  final Value<String?> vesselName;
  final Value<String?> flagCountry;
  final Value<int?> lengthOverallMm;
  final Value<int?> enginePowerW;
  final Value<String?> ownerId;
  final Value<String?> licenseNumber;
  final Value<String?> licenseExpiry;
  final Value<String?> mainGearCode;
  final Value<String?> secondaryGearCodes;
  final Value<String?> homePort;
  final Value<int?> hasGps;
  final Value<int> rowid;
  const VesselCompanion({
    this.id = const Value.absent(),
    this.registrationNumber = const Value.absent(),
    this.vesselName = const Value.absent(),
    this.flagCountry = const Value.absent(),
    this.lengthOverallMm = const Value.absent(),
    this.enginePowerW = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.licenseNumber = const Value.absent(),
    this.licenseExpiry = const Value.absent(),
    this.mainGearCode = const Value.absent(),
    this.secondaryGearCodes = const Value.absent(),
    this.homePort = const Value.absent(),
    this.hasGps = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VesselCompanion.insert({
    required String id,
    this.registrationNumber = const Value.absent(),
    this.vesselName = const Value.absent(),
    this.flagCountry = const Value.absent(),
    this.lengthOverallMm = const Value.absent(),
    this.enginePowerW = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.licenseNumber = const Value.absent(),
    this.licenseExpiry = const Value.absent(),
    this.mainGearCode = const Value.absent(),
    this.secondaryGearCodes = const Value.absent(),
    this.homePort = const Value.absent(),
    this.hasGps = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<VesselData> custom({
    Expression<String>? id,
    Expression<String>? registrationNumber,
    Expression<String>? vesselName,
    Expression<String>? flagCountry,
    Expression<int>? lengthOverallMm,
    Expression<int>? enginePowerW,
    Expression<String>? ownerId,
    Expression<String>? licenseNumber,
    Expression<String>? licenseExpiry,
    Expression<String>? mainGearCode,
    Expression<String>? secondaryGearCodes,
    Expression<String>? homePort,
    Expression<int>? hasGps,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (registrationNumber != null) 'registration_number': registrationNumber,
      if (vesselName != null) 'vessel_name': vesselName,
      if (flagCountry != null) 'flag_country': flagCountry,
      if (lengthOverallMm != null) 'length_overall_mm': lengthOverallMm,
      if (enginePowerW != null) 'engine_power_w': enginePowerW,
      if (ownerId != null) 'owner_id': ownerId,
      if (licenseNumber != null) 'license_number': licenseNumber,
      if (licenseExpiry != null) 'license_expiry': licenseExpiry,
      if (mainGearCode != null) 'main_gear_code': mainGearCode,
      if (secondaryGearCodes != null)
        'secondary_gear_codes': secondaryGearCodes,
      if (homePort != null) 'home_port': homePort,
      if (hasGps != null) 'has_gps': hasGps,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VesselCompanion copyWith({
    Value<String>? id,
    Value<String?>? registrationNumber,
    Value<String?>? vesselName,
    Value<String?>? flagCountry,
    Value<int?>? lengthOverallMm,
    Value<int?>? enginePowerW,
    Value<String?>? ownerId,
    Value<String?>? licenseNumber,
    Value<String?>? licenseExpiry,
    Value<String?>? mainGearCode,
    Value<String?>? secondaryGearCodes,
    Value<String?>? homePort,
    Value<int?>? hasGps,
    Value<int>? rowid,
  }) {
    return VesselCompanion(
      id: id ?? this.id,
      registrationNumber: registrationNumber ?? this.registrationNumber,
      vesselName: vesselName ?? this.vesselName,
      flagCountry: flagCountry ?? this.flagCountry,
      lengthOverallMm: lengthOverallMm ?? this.lengthOverallMm,
      enginePowerW: enginePowerW ?? this.enginePowerW,
      ownerId: ownerId ?? this.ownerId,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      licenseExpiry: licenseExpiry ?? this.licenseExpiry,
      mainGearCode: mainGearCode ?? this.mainGearCode,
      secondaryGearCodes: secondaryGearCodes ?? this.secondaryGearCodes,
      homePort: homePort ?? this.homePort,
      hasGps: hasGps ?? this.hasGps,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (registrationNumber.present) {
      map['registration_number'] = Variable<String>(registrationNumber.value);
    }
    if (vesselName.present) {
      map['vessel_name'] = Variable<String>(vesselName.value);
    }
    if (flagCountry.present) {
      map['flag_country'] = Variable<String>(flagCountry.value);
    }
    if (lengthOverallMm.present) {
      map['length_overall_mm'] = Variable<int>(lengthOverallMm.value);
    }
    if (enginePowerW.present) {
      map['engine_power_w'] = Variable<int>(enginePowerW.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (licenseNumber.present) {
      map['license_number'] = Variable<String>(licenseNumber.value);
    }
    if (licenseExpiry.present) {
      map['license_expiry'] = Variable<String>(licenseExpiry.value);
    }
    if (mainGearCode.present) {
      map['main_gear_code'] = Variable<String>(mainGearCode.value);
    }
    if (secondaryGearCodes.present) {
      map['secondary_gear_codes'] = Variable<String>(secondaryGearCodes.value);
    }
    if (homePort.present) {
      map['home_port'] = Variable<String>(homePort.value);
    }
    if (hasGps.present) {
      map['has_gps'] = Variable<int>(hasGps.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VesselCompanion(')
          ..write('id: $id, ')
          ..write('registrationNumber: $registrationNumber, ')
          ..write('vesselName: $vesselName, ')
          ..write('flagCountry: $flagCountry, ')
          ..write('lengthOverallMm: $lengthOverallMm, ')
          ..write('enginePowerW: $enginePowerW, ')
          ..write('ownerId: $ownerId, ')
          ..write('licenseNumber: $licenseNumber, ')
          ..write('licenseExpiry: $licenseExpiry, ')
          ..write('mainGearCode: $mainGearCode, ')
          ..write('secondaryGearCodes: $secondaryGearCodes, ')
          ..write('homePort: $homePort, ')
          ..write('hasGps: $hasGps, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class GearSpec extends Table with TableInfo<GearSpec, GearSpecData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  GearSpec(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _vesselIdMeta = const VerificationMeta(
    'vesselId',
  );
  late final GeneratedColumn<String> vesselId = GeneratedColumn<String>(
    'vessel_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _gearCodeMeta = const VerificationMeta(
    'gearCode',
  );
  late final GeneratedColumn<String> gearCode = GeneratedColumn<String>(
    'gear_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _lineLengthMmMeta = const VerificationMeta(
    'lineLengthMm',
  );
  late final GeneratedColumn<int> lineLengthMm = GeneratedColumn<int>(
    'line_length_mm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _hookCountMeta = const VerificationMeta(
    'hookCount',
  );
  late final GeneratedColumn<int> hookCount = GeneratedColumn<int>(
    'hook_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _netLengthMmMeta = const VerificationMeta(
    'netLengthMm',
  );
  late final GeneratedColumn<int> netLengthMm = GeneratedColumn<int>(
    'net_length_mm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _netHeightMmMeta = const VerificationMeta(
    'netHeightMm',
  );
  late final GeneratedColumn<int> netHeightMm = GeneratedColumn<int>(
    'net_height_mm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _mouthCircumferenceMmMeta =
      const VerificationMeta('mouthCircumferenceMm');
  late final GeneratedColumn<int> mouthCircumferenceMm = GeneratedColumn<int>(
    'mouth_circumference_mm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _headlineLengthMmMeta = const VerificationMeta(
    'headlineLengthMm',
  );
  late final GeneratedColumn<int> headlineLengthMm = GeneratedColumn<int>(
    'headline_length_mm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _meshSizeUmMeta = const VerificationMeta(
    'meshSizeUm',
  );
  late final GeneratedColumn<int> meshSizeUm = GeneratedColumn<int>(
    'mesh_size_um',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _lightPowerMwMeta = const VerificationMeta(
    'lightPowerMw',
  );
  late final GeneratedColumn<int> lightPowerMw = GeneratedColumn<int>(
    'light_power_mw',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _otherSpecMeta = const VerificationMeta(
    'otherSpec',
  );
  late final GeneratedColumn<String> otherSpec = GeneratedColumn<String>(
    'other_spec',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vesselId,
    gearCode,
    lineLengthMm,
    hookCount,
    netLengthMm,
    netHeightMm,
    mouthCircumferenceMm,
    headlineLengthMm,
    meshSizeUm,
    lightPowerMw,
    otherSpec,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'gear_spec';
  @override
  VerificationContext validateIntegrity(
    Insertable<GearSpecData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vessel_id')) {
      context.handle(
        _vesselIdMeta,
        vesselId.isAcceptableOrUnknown(data['vessel_id']!, _vesselIdMeta),
      );
    }
    if (data.containsKey('gear_code')) {
      context.handle(
        _gearCodeMeta,
        gearCode.isAcceptableOrUnknown(data['gear_code']!, _gearCodeMeta),
      );
    }
    if (data.containsKey('line_length_mm')) {
      context.handle(
        _lineLengthMmMeta,
        lineLengthMm.isAcceptableOrUnknown(
          data['line_length_mm']!,
          _lineLengthMmMeta,
        ),
      );
    }
    if (data.containsKey('hook_count')) {
      context.handle(
        _hookCountMeta,
        hookCount.isAcceptableOrUnknown(data['hook_count']!, _hookCountMeta),
      );
    }
    if (data.containsKey('net_length_mm')) {
      context.handle(
        _netLengthMmMeta,
        netLengthMm.isAcceptableOrUnknown(
          data['net_length_mm']!,
          _netLengthMmMeta,
        ),
      );
    }
    if (data.containsKey('net_height_mm')) {
      context.handle(
        _netHeightMmMeta,
        netHeightMm.isAcceptableOrUnknown(
          data['net_height_mm']!,
          _netHeightMmMeta,
        ),
      );
    }
    if (data.containsKey('mouth_circumference_mm')) {
      context.handle(
        _mouthCircumferenceMmMeta,
        mouthCircumferenceMm.isAcceptableOrUnknown(
          data['mouth_circumference_mm']!,
          _mouthCircumferenceMmMeta,
        ),
      );
    }
    if (data.containsKey('headline_length_mm')) {
      context.handle(
        _headlineLengthMmMeta,
        headlineLengthMm.isAcceptableOrUnknown(
          data['headline_length_mm']!,
          _headlineLengthMmMeta,
        ),
      );
    }
    if (data.containsKey('mesh_size_um')) {
      context.handle(
        _meshSizeUmMeta,
        meshSizeUm.isAcceptableOrUnknown(
          data['mesh_size_um']!,
          _meshSizeUmMeta,
        ),
      );
    }
    if (data.containsKey('light_power_mw')) {
      context.handle(
        _lightPowerMwMeta,
        lightPowerMw.isAcceptableOrUnknown(
          data['light_power_mw']!,
          _lightPowerMwMeta,
        ),
      );
    }
    if (data.containsKey('other_spec')) {
      context.handle(
        _otherSpecMeta,
        otherSpec.isAcceptableOrUnknown(data['other_spec']!, _otherSpecMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GearSpecData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GearSpecData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vesselId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vessel_id'],
      ),
      gearCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gear_code'],
      ),
      lineLengthMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}line_length_mm'],
      ),
      hookCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hook_count'],
      ),
      netLengthMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}net_length_mm'],
      ),
      netHeightMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}net_height_mm'],
      ),
      mouthCircumferenceMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mouth_circumference_mm'],
      ),
      headlineLengthMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}headline_length_mm'],
      ),
      meshSizeUm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mesh_size_um'],
      ),
      lightPowerMw: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}light_power_mw'],
      ),
      otherSpec: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}other_spec'],
      ),
    );
  }

  @override
  GearSpec createAlias(String alias) {
    return GearSpec(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class GearSpecData extends DataClass implements Insertable<GearSpecData> {
  final String id;
  final String? vesselId;
  final String? gearCode;
  final int? lineLengthMm;
  final int? hookCount;
  final int? netLengthMm;
  final int? netHeightMm;
  final int? mouthCircumferenceMm;
  final int? headlineLengthMm;
  final int? meshSizeUm;
  final int? lightPowerMw;
  final String? otherSpec;
  const GearSpecData({
    required this.id,
    this.vesselId,
    this.gearCode,
    this.lineLengthMm,
    this.hookCount,
    this.netLengthMm,
    this.netHeightMm,
    this.mouthCircumferenceMm,
    this.headlineLengthMm,
    this.meshSizeUm,
    this.lightPowerMw,
    this.otherSpec,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || vesselId != null) {
      map['vessel_id'] = Variable<String>(vesselId);
    }
    if (!nullToAbsent || gearCode != null) {
      map['gear_code'] = Variable<String>(gearCode);
    }
    if (!nullToAbsent || lineLengthMm != null) {
      map['line_length_mm'] = Variable<int>(lineLengthMm);
    }
    if (!nullToAbsent || hookCount != null) {
      map['hook_count'] = Variable<int>(hookCount);
    }
    if (!nullToAbsent || netLengthMm != null) {
      map['net_length_mm'] = Variable<int>(netLengthMm);
    }
    if (!nullToAbsent || netHeightMm != null) {
      map['net_height_mm'] = Variable<int>(netHeightMm);
    }
    if (!nullToAbsent || mouthCircumferenceMm != null) {
      map['mouth_circumference_mm'] = Variable<int>(mouthCircumferenceMm);
    }
    if (!nullToAbsent || headlineLengthMm != null) {
      map['headline_length_mm'] = Variable<int>(headlineLengthMm);
    }
    if (!nullToAbsent || meshSizeUm != null) {
      map['mesh_size_um'] = Variable<int>(meshSizeUm);
    }
    if (!nullToAbsent || lightPowerMw != null) {
      map['light_power_mw'] = Variable<int>(lightPowerMw);
    }
    if (!nullToAbsent || otherSpec != null) {
      map['other_spec'] = Variable<String>(otherSpec);
    }
    return map;
  }

  GearSpecCompanion toCompanion(bool nullToAbsent) {
    return GearSpecCompanion(
      id: Value(id),
      vesselId: vesselId == null && nullToAbsent
          ? const Value.absent()
          : Value(vesselId),
      gearCode: gearCode == null && nullToAbsent
          ? const Value.absent()
          : Value(gearCode),
      lineLengthMm: lineLengthMm == null && nullToAbsent
          ? const Value.absent()
          : Value(lineLengthMm),
      hookCount: hookCount == null && nullToAbsent
          ? const Value.absent()
          : Value(hookCount),
      netLengthMm: netLengthMm == null && nullToAbsent
          ? const Value.absent()
          : Value(netLengthMm),
      netHeightMm: netHeightMm == null && nullToAbsent
          ? const Value.absent()
          : Value(netHeightMm),
      mouthCircumferenceMm: mouthCircumferenceMm == null && nullToAbsent
          ? const Value.absent()
          : Value(mouthCircumferenceMm),
      headlineLengthMm: headlineLengthMm == null && nullToAbsent
          ? const Value.absent()
          : Value(headlineLengthMm),
      meshSizeUm: meshSizeUm == null && nullToAbsent
          ? const Value.absent()
          : Value(meshSizeUm),
      lightPowerMw: lightPowerMw == null && nullToAbsent
          ? const Value.absent()
          : Value(lightPowerMw),
      otherSpec: otherSpec == null && nullToAbsent
          ? const Value.absent()
          : Value(otherSpec),
    );
  }

  factory GearSpecData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GearSpecData(
      id: serializer.fromJson<String>(json['id']),
      vesselId: serializer.fromJson<String?>(json['vessel_id']),
      gearCode: serializer.fromJson<String?>(json['gear_code']),
      lineLengthMm: serializer.fromJson<int?>(json['line_length_mm']),
      hookCount: serializer.fromJson<int?>(json['hook_count']),
      netLengthMm: serializer.fromJson<int?>(json['net_length_mm']),
      netHeightMm: serializer.fromJson<int?>(json['net_height_mm']),
      mouthCircumferenceMm: serializer.fromJson<int?>(
        json['mouth_circumference_mm'],
      ),
      headlineLengthMm: serializer.fromJson<int?>(json['headline_length_mm']),
      meshSizeUm: serializer.fromJson<int?>(json['mesh_size_um']),
      lightPowerMw: serializer.fromJson<int?>(json['light_power_mw']),
      otherSpec: serializer.fromJson<String?>(json['other_spec']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vessel_id': serializer.toJson<String?>(vesselId),
      'gear_code': serializer.toJson<String?>(gearCode),
      'line_length_mm': serializer.toJson<int?>(lineLengthMm),
      'hook_count': serializer.toJson<int?>(hookCount),
      'net_length_mm': serializer.toJson<int?>(netLengthMm),
      'net_height_mm': serializer.toJson<int?>(netHeightMm),
      'mouth_circumference_mm': serializer.toJson<int?>(mouthCircumferenceMm),
      'headline_length_mm': serializer.toJson<int?>(headlineLengthMm),
      'mesh_size_um': serializer.toJson<int?>(meshSizeUm),
      'light_power_mw': serializer.toJson<int?>(lightPowerMw),
      'other_spec': serializer.toJson<String?>(otherSpec),
    };
  }

  GearSpecData copyWith({
    String? id,
    Value<String?> vesselId = const Value.absent(),
    Value<String?> gearCode = const Value.absent(),
    Value<int?> lineLengthMm = const Value.absent(),
    Value<int?> hookCount = const Value.absent(),
    Value<int?> netLengthMm = const Value.absent(),
    Value<int?> netHeightMm = const Value.absent(),
    Value<int?> mouthCircumferenceMm = const Value.absent(),
    Value<int?> headlineLengthMm = const Value.absent(),
    Value<int?> meshSizeUm = const Value.absent(),
    Value<int?> lightPowerMw = const Value.absent(),
    Value<String?> otherSpec = const Value.absent(),
  }) => GearSpecData(
    id: id ?? this.id,
    vesselId: vesselId.present ? vesselId.value : this.vesselId,
    gearCode: gearCode.present ? gearCode.value : this.gearCode,
    lineLengthMm: lineLengthMm.present ? lineLengthMm.value : this.lineLengthMm,
    hookCount: hookCount.present ? hookCount.value : this.hookCount,
    netLengthMm: netLengthMm.present ? netLengthMm.value : this.netLengthMm,
    netHeightMm: netHeightMm.present ? netHeightMm.value : this.netHeightMm,
    mouthCircumferenceMm: mouthCircumferenceMm.present
        ? mouthCircumferenceMm.value
        : this.mouthCircumferenceMm,
    headlineLengthMm: headlineLengthMm.present
        ? headlineLengthMm.value
        : this.headlineLengthMm,
    meshSizeUm: meshSizeUm.present ? meshSizeUm.value : this.meshSizeUm,
    lightPowerMw: lightPowerMw.present ? lightPowerMw.value : this.lightPowerMw,
    otherSpec: otherSpec.present ? otherSpec.value : this.otherSpec,
  );
  GearSpecData copyWithCompanion(GearSpecCompanion data) {
    return GearSpecData(
      id: data.id.present ? data.id.value : this.id,
      vesselId: data.vesselId.present ? data.vesselId.value : this.vesselId,
      gearCode: data.gearCode.present ? data.gearCode.value : this.gearCode,
      lineLengthMm: data.lineLengthMm.present
          ? data.lineLengthMm.value
          : this.lineLengthMm,
      hookCount: data.hookCount.present ? data.hookCount.value : this.hookCount,
      netLengthMm: data.netLengthMm.present
          ? data.netLengthMm.value
          : this.netLengthMm,
      netHeightMm: data.netHeightMm.present
          ? data.netHeightMm.value
          : this.netHeightMm,
      mouthCircumferenceMm: data.mouthCircumferenceMm.present
          ? data.mouthCircumferenceMm.value
          : this.mouthCircumferenceMm,
      headlineLengthMm: data.headlineLengthMm.present
          ? data.headlineLengthMm.value
          : this.headlineLengthMm,
      meshSizeUm: data.meshSizeUm.present
          ? data.meshSizeUm.value
          : this.meshSizeUm,
      lightPowerMw: data.lightPowerMw.present
          ? data.lightPowerMw.value
          : this.lightPowerMw,
      otherSpec: data.otherSpec.present ? data.otherSpec.value : this.otherSpec,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GearSpecData(')
          ..write('id: $id, ')
          ..write('vesselId: $vesselId, ')
          ..write('gearCode: $gearCode, ')
          ..write('lineLengthMm: $lineLengthMm, ')
          ..write('hookCount: $hookCount, ')
          ..write('netLengthMm: $netLengthMm, ')
          ..write('netHeightMm: $netHeightMm, ')
          ..write('mouthCircumferenceMm: $mouthCircumferenceMm, ')
          ..write('headlineLengthMm: $headlineLengthMm, ')
          ..write('meshSizeUm: $meshSizeUm, ')
          ..write('lightPowerMw: $lightPowerMw, ')
          ..write('otherSpec: $otherSpec')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vesselId,
    gearCode,
    lineLengthMm,
    hookCount,
    netLengthMm,
    netHeightMm,
    mouthCircumferenceMm,
    headlineLengthMm,
    meshSizeUm,
    lightPowerMw,
    otherSpec,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GearSpecData &&
          other.id == this.id &&
          other.vesselId == this.vesselId &&
          other.gearCode == this.gearCode &&
          other.lineLengthMm == this.lineLengthMm &&
          other.hookCount == this.hookCount &&
          other.netLengthMm == this.netLengthMm &&
          other.netHeightMm == this.netHeightMm &&
          other.mouthCircumferenceMm == this.mouthCircumferenceMm &&
          other.headlineLengthMm == this.headlineLengthMm &&
          other.meshSizeUm == this.meshSizeUm &&
          other.lightPowerMw == this.lightPowerMw &&
          other.otherSpec == this.otherSpec);
}

class GearSpecCompanion extends UpdateCompanion<GearSpecData> {
  final Value<String> id;
  final Value<String?> vesselId;
  final Value<String?> gearCode;
  final Value<int?> lineLengthMm;
  final Value<int?> hookCount;
  final Value<int?> netLengthMm;
  final Value<int?> netHeightMm;
  final Value<int?> mouthCircumferenceMm;
  final Value<int?> headlineLengthMm;
  final Value<int?> meshSizeUm;
  final Value<int?> lightPowerMw;
  final Value<String?> otherSpec;
  final Value<int> rowid;
  const GearSpecCompanion({
    this.id = const Value.absent(),
    this.vesselId = const Value.absent(),
    this.gearCode = const Value.absent(),
    this.lineLengthMm = const Value.absent(),
    this.hookCount = const Value.absent(),
    this.netLengthMm = const Value.absent(),
    this.netHeightMm = const Value.absent(),
    this.mouthCircumferenceMm = const Value.absent(),
    this.headlineLengthMm = const Value.absent(),
    this.meshSizeUm = const Value.absent(),
    this.lightPowerMw = const Value.absent(),
    this.otherSpec = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GearSpecCompanion.insert({
    required String id,
    this.vesselId = const Value.absent(),
    this.gearCode = const Value.absent(),
    this.lineLengthMm = const Value.absent(),
    this.hookCount = const Value.absent(),
    this.netLengthMm = const Value.absent(),
    this.netHeightMm = const Value.absent(),
    this.mouthCircumferenceMm = const Value.absent(),
    this.headlineLengthMm = const Value.absent(),
    this.meshSizeUm = const Value.absent(),
    this.lightPowerMw = const Value.absent(),
    this.otherSpec = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<GearSpecData> custom({
    Expression<String>? id,
    Expression<String>? vesselId,
    Expression<String>? gearCode,
    Expression<int>? lineLengthMm,
    Expression<int>? hookCount,
    Expression<int>? netLengthMm,
    Expression<int>? netHeightMm,
    Expression<int>? mouthCircumferenceMm,
    Expression<int>? headlineLengthMm,
    Expression<int>? meshSizeUm,
    Expression<int>? lightPowerMw,
    Expression<String>? otherSpec,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vesselId != null) 'vessel_id': vesselId,
      if (gearCode != null) 'gear_code': gearCode,
      if (lineLengthMm != null) 'line_length_mm': lineLengthMm,
      if (hookCount != null) 'hook_count': hookCount,
      if (netLengthMm != null) 'net_length_mm': netLengthMm,
      if (netHeightMm != null) 'net_height_mm': netHeightMm,
      if (mouthCircumferenceMm != null)
        'mouth_circumference_mm': mouthCircumferenceMm,
      if (headlineLengthMm != null) 'headline_length_mm': headlineLengthMm,
      if (meshSizeUm != null) 'mesh_size_um': meshSizeUm,
      if (lightPowerMw != null) 'light_power_mw': lightPowerMw,
      if (otherSpec != null) 'other_spec': otherSpec,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GearSpecCompanion copyWith({
    Value<String>? id,
    Value<String?>? vesselId,
    Value<String?>? gearCode,
    Value<int?>? lineLengthMm,
    Value<int?>? hookCount,
    Value<int?>? netLengthMm,
    Value<int?>? netHeightMm,
    Value<int?>? mouthCircumferenceMm,
    Value<int?>? headlineLengthMm,
    Value<int?>? meshSizeUm,
    Value<int?>? lightPowerMw,
    Value<String?>? otherSpec,
    Value<int>? rowid,
  }) {
    return GearSpecCompanion(
      id: id ?? this.id,
      vesselId: vesselId ?? this.vesselId,
      gearCode: gearCode ?? this.gearCode,
      lineLengthMm: lineLengthMm ?? this.lineLengthMm,
      hookCount: hookCount ?? this.hookCount,
      netLengthMm: netLengthMm ?? this.netLengthMm,
      netHeightMm: netHeightMm ?? this.netHeightMm,
      mouthCircumferenceMm: mouthCircumferenceMm ?? this.mouthCircumferenceMm,
      headlineLengthMm: headlineLengthMm ?? this.headlineLengthMm,
      meshSizeUm: meshSizeUm ?? this.meshSizeUm,
      lightPowerMw: lightPowerMw ?? this.lightPowerMw,
      otherSpec: otherSpec ?? this.otherSpec,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vesselId.present) {
      map['vessel_id'] = Variable<String>(vesselId.value);
    }
    if (gearCode.present) {
      map['gear_code'] = Variable<String>(gearCode.value);
    }
    if (lineLengthMm.present) {
      map['line_length_mm'] = Variable<int>(lineLengthMm.value);
    }
    if (hookCount.present) {
      map['hook_count'] = Variable<int>(hookCount.value);
    }
    if (netLengthMm.present) {
      map['net_length_mm'] = Variable<int>(netLengthMm.value);
    }
    if (netHeightMm.present) {
      map['net_height_mm'] = Variable<int>(netHeightMm.value);
    }
    if (mouthCircumferenceMm.present) {
      map['mouth_circumference_mm'] = Variable<int>(mouthCircumferenceMm.value);
    }
    if (headlineLengthMm.present) {
      map['headline_length_mm'] = Variable<int>(headlineLengthMm.value);
    }
    if (meshSizeUm.present) {
      map['mesh_size_um'] = Variable<int>(meshSizeUm.value);
    }
    if (lightPowerMw.present) {
      map['light_power_mw'] = Variable<int>(lightPowerMw.value);
    }
    if (otherSpec.present) {
      map['other_spec'] = Variable<String>(otherSpec.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GearSpecCompanion(')
          ..write('id: $id, ')
          ..write('vesselId: $vesselId, ')
          ..write('gearCode: $gearCode, ')
          ..write('lineLengthMm: $lineLengthMm, ')
          ..write('hookCount: $hookCount, ')
          ..write('netLengthMm: $netLengthMm, ')
          ..write('netHeightMm: $netHeightMm, ')
          ..write('mouthCircumferenceMm: $mouthCircumferenceMm, ')
          ..write('headlineLengthMm: $headlineLengthMm, ')
          ..write('meshSizeUm: $meshSizeUm, ')
          ..write('lightPowerMw: $lightPowerMw, ')
          ..write('otherSpec: $otherSpec, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Ledger extends Table with TableInfo<Ledger, LedgerRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Ledger(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _supersedesIdMeta = const VerificationMeta(
    'supersedesId',
  );
  late final GeneratedColumn<String> supersedesId = GeneratedColumn<String>(
    'supersedes_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  late final GeneratedColumn<int> isDeleted = GeneratedColumn<int>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _prevHashMeta = const VerificationMeta(
    'prevHash',
  );
  late final GeneratedColumn<String> prevHash = GeneratedColumn<String>(
    'prev_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _recordHashMeta = const VerificationMeta(
    'recordHash',
  );
  late final GeneratedColumn<String> recordHash = GeneratedColumn<String>(
    'record_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    entryId,
    tripId,
    seq,
    entityType,
    entityId,
    version,
    supersedesId,
    isDeleted,
    body,
    prevHash,
    recordHash,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ledger';
  @override
  VerificationContext validateIntegrity(
    Insertable<LedgerRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('supersedes_id')) {
      context.handle(
        _supersedesIdMeta,
        supersedesId.isAcceptableOrUnknown(
          data['supersedes_id']!,
          _supersedesIdMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    } else if (isInserting) {
      context.missing(_isDeletedMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('prev_hash')) {
      context.handle(
        _prevHashMeta,
        prevHash.isAcceptableOrUnknown(data['prev_hash']!, _prevHashMeta),
      );
    } else if (isInserting) {
      context.missing(_prevHashMeta);
    }
    if (data.containsKey('record_hash')) {
      context.handle(
        _recordHashMeta,
        recordHash.isAcceptableOrUnknown(data['record_hash']!, _recordHashMeta),
      );
    } else if (isInserting) {
      context.missing(_recordHashMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entryId};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {tripId, seq},
  ];
  @override
  LedgerRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LedgerRow(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      supersedesId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supersedes_id'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_deleted'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      prevHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prev_hash'],
      )!,
      recordHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_hash'],
      )!,
    );
  }

  @override
  Ledger createAlias(String alias) {
    return Ledger(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE (trip_id, seq)'];
  @override
  bool get dontWriteConstraints => true;
}

class LedgerRow extends DataClass implements Insertable<LedgerRow> {
  final String entryId;
  final String tripId;
  final int seq;
  final String entityType;
  final String entityId;
  final int version;
  final String? supersedesId;
  final int isDeleted;
  final String body;
  final String prevHash;
  final String recordHash;
  const LedgerRow({
    required this.entryId,
    required this.tripId,
    required this.seq,
    required this.entityType,
    required this.entityId,
    required this.version,
    this.supersedesId,
    required this.isDeleted,
    required this.body,
    required this.prevHash,
    required this.recordHash,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    map['trip_id'] = Variable<String>(tripId);
    map['seq'] = Variable<int>(seq);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['version'] = Variable<int>(version);
    if (!nullToAbsent || supersedesId != null) {
      map['supersedes_id'] = Variable<String>(supersedesId);
    }
    map['is_deleted'] = Variable<int>(isDeleted);
    map['body'] = Variable<String>(body);
    map['prev_hash'] = Variable<String>(prevHash);
    map['record_hash'] = Variable<String>(recordHash);
    return map;
  }

  LedgerCompanion toCompanion(bool nullToAbsent) {
    return LedgerCompanion(
      entryId: Value(entryId),
      tripId: Value(tripId),
      seq: Value(seq),
      entityType: Value(entityType),
      entityId: Value(entityId),
      version: Value(version),
      supersedesId: supersedesId == null && nullToAbsent
          ? const Value.absent()
          : Value(supersedesId),
      isDeleted: Value(isDeleted),
      body: Value(body),
      prevHash: Value(prevHash),
      recordHash: Value(recordHash),
    );
  }

  factory LedgerRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LedgerRow(
      entryId: serializer.fromJson<String>(json['entry_id']),
      tripId: serializer.fromJson<String>(json['trip_id']),
      seq: serializer.fromJson<int>(json['seq']),
      entityType: serializer.fromJson<String>(json['entity_type']),
      entityId: serializer.fromJson<String>(json['entity_id']),
      version: serializer.fromJson<int>(json['version']),
      supersedesId: serializer.fromJson<String?>(json['supersedes_id']),
      isDeleted: serializer.fromJson<int>(json['is_deleted']),
      body: serializer.fromJson<String>(json['body']),
      prevHash: serializer.fromJson<String>(json['prev_hash']),
      recordHash: serializer.fromJson<String>(json['record_hash']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entry_id': serializer.toJson<String>(entryId),
      'trip_id': serializer.toJson<String>(tripId),
      'seq': serializer.toJson<int>(seq),
      'entity_type': serializer.toJson<String>(entityType),
      'entity_id': serializer.toJson<String>(entityId),
      'version': serializer.toJson<int>(version),
      'supersedes_id': serializer.toJson<String?>(supersedesId),
      'is_deleted': serializer.toJson<int>(isDeleted),
      'body': serializer.toJson<String>(body),
      'prev_hash': serializer.toJson<String>(prevHash),
      'record_hash': serializer.toJson<String>(recordHash),
    };
  }

  LedgerRow copyWith({
    String? entryId,
    String? tripId,
    int? seq,
    String? entityType,
    String? entityId,
    int? version,
    Value<String?> supersedesId = const Value.absent(),
    int? isDeleted,
    String? body,
    String? prevHash,
    String? recordHash,
  }) => LedgerRow(
    entryId: entryId ?? this.entryId,
    tripId: tripId ?? this.tripId,
    seq: seq ?? this.seq,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    version: version ?? this.version,
    supersedesId: supersedesId.present ? supersedesId.value : this.supersedesId,
    isDeleted: isDeleted ?? this.isDeleted,
    body: body ?? this.body,
    prevHash: prevHash ?? this.prevHash,
    recordHash: recordHash ?? this.recordHash,
  );
  LedgerRow copyWithCompanion(LedgerCompanion data) {
    return LedgerRow(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      seq: data.seq.present ? data.seq.value : this.seq,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      version: data.version.present ? data.version.value : this.version,
      supersedesId: data.supersedesId.present
          ? data.supersedesId.value
          : this.supersedesId,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      body: data.body.present ? data.body.value : this.body,
      prevHash: data.prevHash.present ? data.prevHash.value : this.prevHash,
      recordHash: data.recordHash.present
          ? data.recordHash.value
          : this.recordHash,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LedgerRow(')
          ..write('entryId: $entryId, ')
          ..write('tripId: $tripId, ')
          ..write('seq: $seq, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('version: $version, ')
          ..write('supersedesId: $supersedesId, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('body: $body, ')
          ..write('prevHash: $prevHash, ')
          ..write('recordHash: $recordHash')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    entryId,
    tripId,
    seq,
    entityType,
    entityId,
    version,
    supersedesId,
    isDeleted,
    body,
    prevHash,
    recordHash,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LedgerRow &&
          other.entryId == this.entryId &&
          other.tripId == this.tripId &&
          other.seq == this.seq &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.version == this.version &&
          other.supersedesId == this.supersedesId &&
          other.isDeleted == this.isDeleted &&
          other.body == this.body &&
          other.prevHash == this.prevHash &&
          other.recordHash == this.recordHash);
}

class LedgerCompanion extends UpdateCompanion<LedgerRow> {
  final Value<String> entryId;
  final Value<String> tripId;
  final Value<int> seq;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<int> version;
  final Value<String?> supersedesId;
  final Value<int> isDeleted;
  final Value<String> body;
  final Value<String> prevHash;
  final Value<String> recordHash;
  final Value<int> rowid;
  const LedgerCompanion({
    this.entryId = const Value.absent(),
    this.tripId = const Value.absent(),
    this.seq = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.version = const Value.absent(),
    this.supersedesId = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.body = const Value.absent(),
    this.prevHash = const Value.absent(),
    this.recordHash = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LedgerCompanion.insert({
    required String entryId,
    required String tripId,
    required int seq,
    required String entityType,
    required String entityId,
    required int version,
    this.supersedesId = const Value.absent(),
    required int isDeleted,
    required String body,
    required String prevHash,
    required String recordHash,
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       tripId = Value(tripId),
       seq = Value(seq),
       entityType = Value(entityType),
       entityId = Value(entityId),
       version = Value(version),
       isDeleted = Value(isDeleted),
       body = Value(body),
       prevHash = Value(prevHash),
       recordHash = Value(recordHash);
  static Insertable<LedgerRow> custom({
    Expression<String>? entryId,
    Expression<String>? tripId,
    Expression<int>? seq,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<int>? version,
    Expression<String>? supersedesId,
    Expression<int>? isDeleted,
    Expression<String>? body,
    Expression<String>? prevHash,
    Expression<String>? recordHash,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (tripId != null) 'trip_id': tripId,
      if (seq != null) 'seq': seq,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (version != null) 'version': version,
      if (supersedesId != null) 'supersedes_id': supersedesId,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (body != null) 'body': body,
      if (prevHash != null) 'prev_hash': prevHash,
      if (recordHash != null) 'record_hash': recordHash,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LedgerCompanion copyWith({
    Value<String>? entryId,
    Value<String>? tripId,
    Value<int>? seq,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<int>? version,
    Value<String?>? supersedesId,
    Value<int>? isDeleted,
    Value<String>? body,
    Value<String>? prevHash,
    Value<String>? recordHash,
    Value<int>? rowid,
  }) {
    return LedgerCompanion(
      entryId: entryId ?? this.entryId,
      tripId: tripId ?? this.tripId,
      seq: seq ?? this.seq,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      version: version ?? this.version,
      supersedesId: supersedesId ?? this.supersedesId,
      isDeleted: isDeleted ?? this.isDeleted,
      body: body ?? this.body,
      prevHash: prevHash ?? this.prevHash,
      recordHash: recordHash ?? this.recordHash,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (supersedesId.present) {
      map['supersedes_id'] = Variable<String>(supersedesId.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<int>(isDeleted.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (prevHash.present) {
      map['prev_hash'] = Variable<String>(prevHash.value);
    }
    if (recordHash.present) {
      map['record_hash'] = Variable<String>(recordHash.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LedgerCompanion(')
          ..write('entryId: $entryId, ')
          ..write('tripId: $tripId, ')
          ..write('seq: $seq, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('version: $version, ')
          ..write('supersedesId: $supersedesId, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('body: $body, ')
          ..write('prevHash: $prevHash, ')
          ..write('recordHash: $recordHash, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ChainHead extends Table with TableInfo<ChainHead, ChainHeadData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ChainHead(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _keyIdMeta = const VerificationMeta('keyId');
  late final GeneratedColumn<String> keyId = GeneratedColumn<String>(
    'key_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _hashMeta = const VerificationMeta('hash');
  late final GeneratedColumn<String> hash = GeneratedColumn<String>(
    'hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _macMeta = const VerificationMeta('mac');
  late final GeneratedColumn<String> mac = GeneratedColumn<String>(
    'mac',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [tripId, keyId, seq, hash, mac];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chain_head';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChainHeadData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('key_id')) {
      context.handle(
        _keyIdMeta,
        keyId.isAcceptableOrUnknown(data['key_id']!, _keyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_keyIdMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('hash')) {
      context.handle(
        _hashMeta,
        hash.isAcceptableOrUnknown(data['hash']!, _hashMeta),
      );
    } else if (isInserting) {
      context.missing(_hashMeta);
    }
    if (data.containsKey('mac')) {
      context.handle(
        _macMeta,
        mac.isAcceptableOrUnknown(data['mac']!, _macMeta),
      );
    } else if (isInserting) {
      context.missing(_macMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tripId, keyId};
  @override
  ChainHeadData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChainHeadData(
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      keyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key_id'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      hash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hash'],
      )!,
      mac: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mac'],
      )!,
    );
  }

  @override
  ChainHead createAlias(String alias) {
    return ChainHead(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['PRIMARY KEY (trip_id, key_id)'];
  @override
  bool get dontWriteConstraints => true;
}

class ChainHeadData extends DataClass implements Insertable<ChainHeadData> {
  final String tripId;
  final String keyId;
  final int seq;
  final String hash;
  final String mac;
  const ChainHeadData({
    required this.tripId,
    required this.keyId,
    required this.seq,
    required this.hash,
    required this.mac,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['trip_id'] = Variable<String>(tripId);
    map['key_id'] = Variable<String>(keyId);
    map['seq'] = Variable<int>(seq);
    map['hash'] = Variable<String>(hash);
    map['mac'] = Variable<String>(mac);
    return map;
  }

  ChainHeadCompanion toCompanion(bool nullToAbsent) {
    return ChainHeadCompanion(
      tripId: Value(tripId),
      keyId: Value(keyId),
      seq: Value(seq),
      hash: Value(hash),
      mac: Value(mac),
    );
  }

  factory ChainHeadData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChainHeadData(
      tripId: serializer.fromJson<String>(json['trip_id']),
      keyId: serializer.fromJson<String>(json['key_id']),
      seq: serializer.fromJson<int>(json['seq']),
      hash: serializer.fromJson<String>(json['hash']),
      mac: serializer.fromJson<String>(json['mac']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'trip_id': serializer.toJson<String>(tripId),
      'key_id': serializer.toJson<String>(keyId),
      'seq': serializer.toJson<int>(seq),
      'hash': serializer.toJson<String>(hash),
      'mac': serializer.toJson<String>(mac),
    };
  }

  ChainHeadData copyWith({
    String? tripId,
    String? keyId,
    int? seq,
    String? hash,
    String? mac,
  }) => ChainHeadData(
    tripId: tripId ?? this.tripId,
    keyId: keyId ?? this.keyId,
    seq: seq ?? this.seq,
    hash: hash ?? this.hash,
    mac: mac ?? this.mac,
  );
  ChainHeadData copyWithCompanion(ChainHeadCompanion data) {
    return ChainHeadData(
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      keyId: data.keyId.present ? data.keyId.value : this.keyId,
      seq: data.seq.present ? data.seq.value : this.seq,
      hash: data.hash.present ? data.hash.value : this.hash,
      mac: data.mac.present ? data.mac.value : this.mac,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChainHeadData(')
          ..write('tripId: $tripId, ')
          ..write('keyId: $keyId, ')
          ..write('seq: $seq, ')
          ..write('hash: $hash, ')
          ..write('mac: $mac')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(tripId, keyId, seq, hash, mac);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChainHeadData &&
          other.tripId == this.tripId &&
          other.keyId == this.keyId &&
          other.seq == this.seq &&
          other.hash == this.hash &&
          other.mac == this.mac);
}

class ChainHeadCompanion extends UpdateCompanion<ChainHeadData> {
  final Value<String> tripId;
  final Value<String> keyId;
  final Value<int> seq;
  final Value<String> hash;
  final Value<String> mac;
  final Value<int> rowid;
  const ChainHeadCompanion({
    this.tripId = const Value.absent(),
    this.keyId = const Value.absent(),
    this.seq = const Value.absent(),
    this.hash = const Value.absent(),
    this.mac = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChainHeadCompanion.insert({
    required String tripId,
    required String keyId,
    required int seq,
    required String hash,
    required String mac,
    this.rowid = const Value.absent(),
  }) : tripId = Value(tripId),
       keyId = Value(keyId),
       seq = Value(seq),
       hash = Value(hash),
       mac = Value(mac);
  static Insertable<ChainHeadData> custom({
    Expression<String>? tripId,
    Expression<String>? keyId,
    Expression<int>? seq,
    Expression<String>? hash,
    Expression<String>? mac,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (tripId != null) 'trip_id': tripId,
      if (keyId != null) 'key_id': keyId,
      if (seq != null) 'seq': seq,
      if (hash != null) 'hash': hash,
      if (mac != null) 'mac': mac,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChainHeadCompanion copyWith({
    Value<String>? tripId,
    Value<String>? keyId,
    Value<int>? seq,
    Value<String>? hash,
    Value<String>? mac,
    Value<int>? rowid,
  }) {
    return ChainHeadCompanion(
      tripId: tripId ?? this.tripId,
      keyId: keyId ?? this.keyId,
      seq: seq ?? this.seq,
      hash: hash ?? this.hash,
      mac: mac ?? this.mac,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (keyId.present) {
      map['key_id'] = Variable<String>(keyId.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (hash.present) {
      map['hash'] = Variable<String>(hash.value);
    }
    if (mac.present) {
      map['mac'] = Variable<String>(mac.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChainHeadCompanion(')
          ..write('tripId: $tripId, ')
          ..write('keyId: $keyId, ')
          ..write('seq: $seq, ')
          ..write('hash: $hash, ')
          ..write('mac: $mac, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class PendingWrite extends Table
    with TableInfo<PendingWrite, PendingWriteData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  PendingWrite(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  late final GeneratedColumn<int> batchId = GeneratedColumn<int>(
    'batch_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  late final GeneratedColumn<String> tripId = GeneratedColumn<String>(
    'trip_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _changeJsonMeta = const VerificationMeta(
    'changeJson',
  );
  late final GeneratedColumn<String> changeJson = GeneratedColumn<String>(
    'change_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _metaJsonMeta = const VerificationMeta(
    'metaJson',
  );
  late final GeneratedColumn<String> metaJson = GeneratedColumn<String>(
    'meta_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _positionSlotMeta = const VerificationMeta(
    'positionSlot',
  );
  late final GeneratedColumn<String> positionSlot = GeneratedColumn<String>(
    'position_slot',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMsMeta = const VerificationMeta(
    'createdAtMs',
  );
  late final GeneratedColumn<int> createdAtMs = GeneratedColumn<int>(
    'created_at_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _errorMeta = const VerificationMeta('error');
  late final GeneratedColumn<String> error = GeneratedColumn<String>(
    'error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    batchId,
    tripId,
    changeJson,
    metaJson,
    positionSlot,
    createdAtMs,
    error,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_write';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingWriteData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_batchIdMeta);
    }
    if (data.containsKey('trip_id')) {
      context.handle(
        _tripIdMeta,
        tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tripIdMeta);
    }
    if (data.containsKey('change_json')) {
      context.handle(
        _changeJsonMeta,
        changeJson.isAcceptableOrUnknown(data['change_json']!, _changeJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_changeJsonMeta);
    }
    if (data.containsKey('meta_json')) {
      context.handle(
        _metaJsonMeta,
        metaJson.isAcceptableOrUnknown(data['meta_json']!, _metaJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_metaJsonMeta);
    }
    if (data.containsKey('position_slot')) {
      context.handle(
        _positionSlotMeta,
        positionSlot.isAcceptableOrUnknown(
          data['position_slot']!,
          _positionSlotMeta,
        ),
      );
    }
    if (data.containsKey('created_at_ms')) {
      context.handle(
        _createdAtMsMeta,
        createdAtMs.isAcceptableOrUnknown(
          data['created_at_ms']!,
          _createdAtMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtMsMeta);
    }
    if (data.containsKey('error')) {
      context.handle(
        _errorMeta,
        error.isAcceptableOrUnknown(data['error']!, _errorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PendingWriteData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingWriteData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}batch_id'],
      )!,
      tripId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trip_id'],
      )!,
      changeJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}change_json'],
      )!,
      metaJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meta_json'],
      )!,
      positionSlot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}position_slot'],
      ),
      createdAtMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_ms'],
      )!,
      error: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error'],
      ),
    );
  }

  @override
  PendingWrite createAlias(String alias) {
    return PendingWrite(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class PendingWriteData extends DataClass
    implements Insertable<PendingWriteData> {
  final int id;
  final int batchId;
  final String tripId;
  final String changeJson;
  final String metaJson;
  final String? positionSlot;
  final int createdAtMs;
  final String? error;
  const PendingWriteData({
    required this.id,
    required this.batchId,
    required this.tripId,
    required this.changeJson,
    required this.metaJson,
    this.positionSlot,
    required this.createdAtMs,
    this.error,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['batch_id'] = Variable<int>(batchId);
    map['trip_id'] = Variable<String>(tripId);
    map['change_json'] = Variable<String>(changeJson);
    map['meta_json'] = Variable<String>(metaJson);
    if (!nullToAbsent || positionSlot != null) {
      map['position_slot'] = Variable<String>(positionSlot);
    }
    map['created_at_ms'] = Variable<int>(createdAtMs);
    if (!nullToAbsent || error != null) {
      map['error'] = Variable<String>(error);
    }
    return map;
  }

  PendingWriteCompanion toCompanion(bool nullToAbsent) {
    return PendingWriteCompanion(
      id: Value(id),
      batchId: Value(batchId),
      tripId: Value(tripId),
      changeJson: Value(changeJson),
      metaJson: Value(metaJson),
      positionSlot: positionSlot == null && nullToAbsent
          ? const Value.absent()
          : Value(positionSlot),
      createdAtMs: Value(createdAtMs),
      error: error == null && nullToAbsent
          ? const Value.absent()
          : Value(error),
    );
  }

  factory PendingWriteData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingWriteData(
      id: serializer.fromJson<int>(json['id']),
      batchId: serializer.fromJson<int>(json['batch_id']),
      tripId: serializer.fromJson<String>(json['trip_id']),
      changeJson: serializer.fromJson<String>(json['change_json']),
      metaJson: serializer.fromJson<String>(json['meta_json']),
      positionSlot: serializer.fromJson<String?>(json['position_slot']),
      createdAtMs: serializer.fromJson<int>(json['created_at_ms']),
      error: serializer.fromJson<String?>(json['error']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'batch_id': serializer.toJson<int>(batchId),
      'trip_id': serializer.toJson<String>(tripId),
      'change_json': serializer.toJson<String>(changeJson),
      'meta_json': serializer.toJson<String>(metaJson),
      'position_slot': serializer.toJson<String?>(positionSlot),
      'created_at_ms': serializer.toJson<int>(createdAtMs),
      'error': serializer.toJson<String?>(error),
    };
  }

  PendingWriteData copyWith({
    int? id,
    int? batchId,
    String? tripId,
    String? changeJson,
    String? metaJson,
    Value<String?> positionSlot = const Value.absent(),
    int? createdAtMs,
    Value<String?> error = const Value.absent(),
  }) => PendingWriteData(
    id: id ?? this.id,
    batchId: batchId ?? this.batchId,
    tripId: tripId ?? this.tripId,
    changeJson: changeJson ?? this.changeJson,
    metaJson: metaJson ?? this.metaJson,
    positionSlot: positionSlot.present ? positionSlot.value : this.positionSlot,
    createdAtMs: createdAtMs ?? this.createdAtMs,
    error: error.present ? error.value : this.error,
  );
  PendingWriteData copyWithCompanion(PendingWriteCompanion data) {
    return PendingWriteData(
      id: data.id.present ? data.id.value : this.id,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      changeJson: data.changeJson.present
          ? data.changeJson.value
          : this.changeJson,
      metaJson: data.metaJson.present ? data.metaJson.value : this.metaJson,
      positionSlot: data.positionSlot.present
          ? data.positionSlot.value
          : this.positionSlot,
      createdAtMs: data.createdAtMs.present
          ? data.createdAtMs.value
          : this.createdAtMs,
      error: data.error.present ? data.error.value : this.error,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingWriteData(')
          ..write('id: $id, ')
          ..write('batchId: $batchId, ')
          ..write('tripId: $tripId, ')
          ..write('changeJson: $changeJson, ')
          ..write('metaJson: $metaJson, ')
          ..write('positionSlot: $positionSlot, ')
          ..write('createdAtMs: $createdAtMs, ')
          ..write('error: $error')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    batchId,
    tripId,
    changeJson,
    metaJson,
    positionSlot,
    createdAtMs,
    error,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingWriteData &&
          other.id == this.id &&
          other.batchId == this.batchId &&
          other.tripId == this.tripId &&
          other.changeJson == this.changeJson &&
          other.metaJson == this.metaJson &&
          other.positionSlot == this.positionSlot &&
          other.createdAtMs == this.createdAtMs &&
          other.error == this.error);
}

class PendingWriteCompanion extends UpdateCompanion<PendingWriteData> {
  final Value<int> id;
  final Value<int> batchId;
  final Value<String> tripId;
  final Value<String> changeJson;
  final Value<String> metaJson;
  final Value<String?> positionSlot;
  final Value<int> createdAtMs;
  final Value<String?> error;
  const PendingWriteCompanion({
    this.id = const Value.absent(),
    this.batchId = const Value.absent(),
    this.tripId = const Value.absent(),
    this.changeJson = const Value.absent(),
    this.metaJson = const Value.absent(),
    this.positionSlot = const Value.absent(),
    this.createdAtMs = const Value.absent(),
    this.error = const Value.absent(),
  });
  PendingWriteCompanion.insert({
    this.id = const Value.absent(),
    required int batchId,
    required String tripId,
    required String changeJson,
    required String metaJson,
    this.positionSlot = const Value.absent(),
    required int createdAtMs,
    this.error = const Value.absent(),
  }) : batchId = Value(batchId),
       tripId = Value(tripId),
       changeJson = Value(changeJson),
       metaJson = Value(metaJson),
       createdAtMs = Value(createdAtMs);
  static Insertable<PendingWriteData> custom({
    Expression<int>? id,
    Expression<int>? batchId,
    Expression<String>? tripId,
    Expression<String>? changeJson,
    Expression<String>? metaJson,
    Expression<String>? positionSlot,
    Expression<int>? createdAtMs,
    Expression<String>? error,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (batchId != null) 'batch_id': batchId,
      if (tripId != null) 'trip_id': tripId,
      if (changeJson != null) 'change_json': changeJson,
      if (metaJson != null) 'meta_json': metaJson,
      if (positionSlot != null) 'position_slot': positionSlot,
      if (createdAtMs != null) 'created_at_ms': createdAtMs,
      if (error != null) 'error': error,
    });
  }

  PendingWriteCompanion copyWith({
    Value<int>? id,
    Value<int>? batchId,
    Value<String>? tripId,
    Value<String>? changeJson,
    Value<String>? metaJson,
    Value<String?>? positionSlot,
    Value<int>? createdAtMs,
    Value<String?>? error,
  }) {
    return PendingWriteCompanion(
      id: id ?? this.id,
      batchId: batchId ?? this.batchId,
      tripId: tripId ?? this.tripId,
      changeJson: changeJson ?? this.changeJson,
      metaJson: metaJson ?? this.metaJson,
      positionSlot: positionSlot ?? this.positionSlot,
      createdAtMs: createdAtMs ?? this.createdAtMs,
      error: error ?? this.error,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<int>(batchId.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<String>(tripId.value);
    }
    if (changeJson.present) {
      map['change_json'] = Variable<String>(changeJson.value);
    }
    if (metaJson.present) {
      map['meta_json'] = Variable<String>(metaJson.value);
    }
    if (positionSlot.present) {
      map['position_slot'] = Variable<String>(positionSlot.value);
    }
    if (createdAtMs.present) {
      map['created_at_ms'] = Variable<int>(createdAtMs.value);
    }
    if (error.present) {
      map['error'] = Variable<String>(error.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingWriteCompanion(')
          ..write('id: $id, ')
          ..write('batchId: $batchId, ')
          ..write('tripId: $tripId, ')
          ..write('changeJson: $changeJson, ')
          ..write('metaJson: $metaJson, ')
          ..write('positionSlot: $positionSlot, ')
          ..write('createdAtMs: $createdAtMs, ')
          ..write('error: $error')
          ..write(')'))
        .toString();
  }
}

abstract class _$LogbookDatabase extends GeneratedDatabase {
  _$LogbookDatabase(QueryExecutor e) : super(e);
  $LogbookDatabaseManager get managers => $LogbookDatabaseManager(this);
  late final Trip trip = Trip(this);
  late final FishingOperation fishingOperation = FishingOperation(this);
  late final CatchItem catchItem = CatchItem(this);
  late final ProtectedSpeciesEvent protectedSpeciesEvent =
      ProtectedSpeciesEvent(this);
  late final Transshipment transshipment = Transshipment(this);
  late final TransshipmentItem transshipmentItem = TransshipmentItem(this);
  late final Note note = Note(this);
  late final Person person = Person(this);
  late final Vessel vessel = Vessel(this);
  late final GearSpec gearSpec = GearSpec(this);
  late final Ledger ledger = Ledger(this);
  late final Index ledgerEntity = Index(
    'ledger_entity',
    'CREATE INDEX ledger_entity ON ledger (entity_type, entity_id, version)',
  );
  late final Trigger ledgerNoUpdate = Trigger(
    'CREATE TRIGGER ledger_no_update BEFORE UPDATE ON ledger BEGIN SELECT RAISE (ABORT, \'ledger chỉ được ghi thêm\'); END',
    'ledger_no_update',
  );
  late final Trigger ledgerNoDelete = Trigger(
    'CREATE TRIGGER ledger_no_delete BEFORE DELETE ON ledger BEGIN SELECT RAISE (ABORT, \'ledger chỉ được ghi thêm\'); END',
    'ledger_no_delete',
  );
  late final ChainHead chainHead = ChainHead(this);
  late final PendingWrite pendingWrite = PendingWrite(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    trip,
    fishingOperation,
    catchItem,
    protectedSpeciesEvent,
    transshipment,
    transshipmentItem,
    note,
    person,
    vessel,
    gearSpec,
    ledger,
    ledgerEntity,
    ledgerNoUpdate,
    ledgerNoDelete,
    chainHead,
    pendingWrite,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'ledger',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'ledger',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [],
    ),
  ]);
}

typedef $TripCreateCompanionBuilder = TripCompanion Function({
  required String id,
  required String tripId,
  Value<String?> vesselId,
  Value<String?> masterId,
  Value<int?> tripNoInYear,
  Value<String?> logbookCode,
  Value<String?> logbookBookNo,
  Value<String?> mainGearCode,
  Value<int?> crewCount,
  Value<String?> departurePort,
  Value<int?> departureTimeMs,
  Value<String?> arrivalPort,
  Value<int?> arrivalTimeMs,
  Value<String?> mainFishingGrounds,
  Value<String?> status,
  Value<int?> submittedAtMs,
  Value<String?> masterSignatureSha256,
  Value<int> rowid,
});
typedef $TripUpdateCompanionBuilder = TripCompanion Function({
  Value<String> id,
  Value<String> tripId,
  Value<String?> vesselId,
  Value<String?> masterId,
  Value<int?> tripNoInYear,
  Value<String?> logbookCode,
  Value<String?> logbookBookNo,
  Value<String?> mainGearCode,
  Value<int?> crewCount,
  Value<String?> departurePort,
  Value<int?> departureTimeMs,
  Value<String?> arrivalPort,
  Value<int?> arrivalTimeMs,
  Value<String?> mainFishingGrounds,
  Value<String?> status,
  Value<int?> submittedAtMs,
  Value<String?> masterSignatureSha256,
  Value<int> rowid,
});

class $TripFilterComposer extends Composer<_$LogbookDatabase, Trip> {
  $TripFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vesselId => $composableBuilder(
    column: $table.vesselId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get masterId => $composableBuilder(
    column: $table.masterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tripNoInYear => $composableBuilder(
    column: $table.tripNoInYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logbookCode => $composableBuilder(
    column: $table.logbookCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logbookBookNo => $composableBuilder(
    column: $table.logbookBookNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mainGearCode => $composableBuilder(
    column: $table.mainGearCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get crewCount => $composableBuilder(
    column: $table.crewCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get departurePort => $composableBuilder(
    column: $table.departurePort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get departureTimeMs => $composableBuilder(
    column: $table.departureTimeMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get arrivalPort => $composableBuilder(
    column: $table.arrivalPort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get arrivalTimeMs => $composableBuilder(
    column: $table.arrivalTimeMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mainFishingGrounds => $composableBuilder(
    column: $table.mainFishingGrounds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get submittedAtMs => $composableBuilder(
    column: $table.submittedAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get masterSignatureSha256 => $composableBuilder(
    column: $table.masterSignatureSha256,
    builder: (column) => ColumnFilters(column),
  );
}

class $TripOrderingComposer extends Composer<_$LogbookDatabase, Trip> {
  $TripOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vesselId => $composableBuilder(
    column: $table.vesselId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get masterId => $composableBuilder(
    column: $table.masterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tripNoInYear => $composableBuilder(
    column: $table.tripNoInYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logbookCode => $composableBuilder(
    column: $table.logbookCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logbookBookNo => $composableBuilder(
    column: $table.logbookBookNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mainGearCode => $composableBuilder(
    column: $table.mainGearCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get crewCount => $composableBuilder(
    column: $table.crewCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get departurePort => $composableBuilder(
    column: $table.departurePort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get departureTimeMs => $composableBuilder(
    column: $table.departureTimeMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get arrivalPort => $composableBuilder(
    column: $table.arrivalPort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get arrivalTimeMs => $composableBuilder(
    column: $table.arrivalTimeMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mainFishingGrounds => $composableBuilder(
    column: $table.mainFishingGrounds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get submittedAtMs => $composableBuilder(
    column: $table.submittedAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get masterSignatureSha256 => $composableBuilder(
    column: $table.masterSignatureSha256,
    builder: (column) => ColumnOrderings(column),
  );
}

class $TripAnnotationComposer extends Composer<_$LogbookDatabase, Trip> {
  $TripAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get vesselId =>
      $composableBuilder(column: $table.vesselId, builder: (column) => column);

  GeneratedColumn<String> get masterId =>
      $composableBuilder(column: $table.masterId, builder: (column) => column);

  GeneratedColumn<int> get tripNoInYear => $composableBuilder(
    column: $table.tripNoInYear,
    builder: (column) => column,
  );

  GeneratedColumn<String> get logbookCode => $composableBuilder(
    column: $table.logbookCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get logbookBookNo => $composableBuilder(
    column: $table.logbookBookNo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mainGearCode => $composableBuilder(
    column: $table.mainGearCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get crewCount =>
      $composableBuilder(column: $table.crewCount, builder: (column) => column);

  GeneratedColumn<String> get departurePort => $composableBuilder(
    column: $table.departurePort,
    builder: (column) => column,
  );

  GeneratedColumn<int> get departureTimeMs => $composableBuilder(
    column: $table.departureTimeMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get arrivalPort => $composableBuilder(
    column: $table.arrivalPort,
    builder: (column) => column,
  );

  GeneratedColumn<int> get arrivalTimeMs => $composableBuilder(
    column: $table.arrivalTimeMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mainFishingGrounds => $composableBuilder(
    column: $table.mainFishingGrounds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get submittedAtMs => $composableBuilder(
    column: $table.submittedAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get masterSignatureSha256 => $composableBuilder(
    column: $table.masterSignatureSha256,
    builder: (column) => column,
  );
}

class $TripTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          Trip,
          TripData,
          $TripFilterComposer,
          $TripOrderingComposer,
          $TripAnnotationComposer,
          $TripCreateCompanionBuilder,
          $TripUpdateCompanionBuilder,
          (TripData, BaseReferences<_$LogbookDatabase, Trip, TripData>),
          TripData,
          PrefetchHooks Function()
        > {
  $TripTableManager(_$LogbookDatabase db, Trip table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $TripFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $TripOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $TripAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<String?> vesselId = const Value.absent(),
                Value<String?> masterId = const Value.absent(),
                Value<int?> tripNoInYear = const Value.absent(),
                Value<String?> logbookCode = const Value.absent(),
                Value<String?> logbookBookNo = const Value.absent(),
                Value<String?> mainGearCode = const Value.absent(),
                Value<int?> crewCount = const Value.absent(),
                Value<String?> departurePort = const Value.absent(),
                Value<int?> departureTimeMs = const Value.absent(),
                Value<String?> arrivalPort = const Value.absent(),
                Value<int?> arrivalTimeMs = const Value.absent(),
                Value<String?> mainFishingGrounds = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<int?> submittedAtMs = const Value.absent(),
                Value<String?> masterSignatureSha256 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripCompanion(
                id: id,
                tripId: tripId,
                vesselId: vesselId,
                masterId: masterId,
                tripNoInYear: tripNoInYear,
                logbookCode: logbookCode,
                logbookBookNo: logbookBookNo,
                mainGearCode: mainGearCode,
                crewCount: crewCount,
                departurePort: departurePort,
                departureTimeMs: departureTimeMs,
                arrivalPort: arrivalPort,
                arrivalTimeMs: arrivalTimeMs,
                mainFishingGrounds: mainFishingGrounds,
                status: status,
                submittedAtMs: submittedAtMs,
                masterSignatureSha256: masterSignatureSha256,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tripId,
                Value<String?> vesselId = const Value.absent(),
                Value<String?> masterId = const Value.absent(),
                Value<int?> tripNoInYear = const Value.absent(),
                Value<String?> logbookCode = const Value.absent(),
                Value<String?> logbookBookNo = const Value.absent(),
                Value<String?> mainGearCode = const Value.absent(),
                Value<int?> crewCount = const Value.absent(),
                Value<String?> departurePort = const Value.absent(),
                Value<int?> departureTimeMs = const Value.absent(),
                Value<String?> arrivalPort = const Value.absent(),
                Value<int?> arrivalTimeMs = const Value.absent(),
                Value<String?> mainFishingGrounds = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<int?> submittedAtMs = const Value.absent(),
                Value<String?> masterSignatureSha256 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripCompanion.insert(
                id: id,
                tripId: tripId,
                vesselId: vesselId,
                masterId: masterId,
                tripNoInYear: tripNoInYear,
                logbookCode: logbookCode,
                logbookBookNo: logbookBookNo,
                mainGearCode: mainGearCode,
                crewCount: crewCount,
                departurePort: departurePort,
                departureTimeMs: departureTimeMs,
                arrivalPort: arrivalPort,
                arrivalTimeMs: arrivalTimeMs,
                mainFishingGrounds: mainFishingGrounds,
                status: status,
                submittedAtMs: submittedAtMs,
                masterSignatureSha256: masterSignatureSha256,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Trip, TripData>(table),
                  BaseReferences<_$LogbookDatabase, Trip, TripData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $TripProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      Trip,
      TripData,
      $TripFilterComposer,
      $TripOrderingComposer,
      $TripAnnotationComposer,
      $TripCreateCompanionBuilder,
      $TripUpdateCompanionBuilder,
      (TripData, BaseReferences<_$LogbookDatabase, Trip, TripData>),
      TripData,
      PrefetchHooks Function()
    >;
typedef $FishingOperationCreateCompanionBuilder =
    FishingOperationCompanion Function({
      required String id,
      required String tripId,
      Value<int?> sequenceNo,
      Value<String?> gearCode,
      Value<int?> setTimeMs,
      Value<int?> setLatE6,
      Value<int?> setLonE6,
      Value<String?> setPositionSource,
      Value<String?> setSeaAreaCode,
      Value<int?> haulEndTimeMs,
      Value<int?> haulEndLatE6,
      Value<int?> haulEndLonE6,
      Value<String?> haulEndPositionSource,
      Value<String?> haulEndSeaAreaCode,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $FishingOperationUpdateCompanionBuilder =
    FishingOperationCompanion Function({
      Value<String> id,
      Value<String> tripId,
      Value<int?> sequenceNo,
      Value<String?> gearCode,
      Value<int?> setTimeMs,
      Value<int?> setLatE6,
      Value<int?> setLonE6,
      Value<String?> setPositionSource,
      Value<String?> setSeaAreaCode,
      Value<int?> haulEndTimeMs,
      Value<int?> haulEndLatE6,
      Value<int?> haulEndLonE6,
      Value<String?> haulEndPositionSource,
      Value<String?> haulEndSeaAreaCode,
      Value<String?> notes,
      Value<int> rowid,
    });

class $FishingOperationFilterComposer
    extends Composer<_$LogbookDatabase, FishingOperation> {
  $FishingOperationFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sequenceNo => $composableBuilder(
    column: $table.sequenceNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gearCode => $composableBuilder(
    column: $table.gearCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get setTimeMs => $composableBuilder(
    column: $table.setTimeMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get setLatE6 => $composableBuilder(
    column: $table.setLatE6,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get setLonE6 => $composableBuilder(
    column: $table.setLonE6,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setPositionSource => $composableBuilder(
    column: $table.setPositionSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setSeaAreaCode => $composableBuilder(
    column: $table.setSeaAreaCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get haulEndTimeMs => $composableBuilder(
    column: $table.haulEndTimeMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get haulEndLatE6 => $composableBuilder(
    column: $table.haulEndLatE6,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get haulEndLonE6 => $composableBuilder(
    column: $table.haulEndLonE6,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get haulEndPositionSource => $composableBuilder(
    column: $table.haulEndPositionSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get haulEndSeaAreaCode => $composableBuilder(
    column: $table.haulEndSeaAreaCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $FishingOperationOrderingComposer
    extends Composer<_$LogbookDatabase, FishingOperation> {
  $FishingOperationOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sequenceNo => $composableBuilder(
    column: $table.sequenceNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gearCode => $composableBuilder(
    column: $table.gearCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get setTimeMs => $composableBuilder(
    column: $table.setTimeMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get setLatE6 => $composableBuilder(
    column: $table.setLatE6,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get setLonE6 => $composableBuilder(
    column: $table.setLonE6,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setPositionSource => $composableBuilder(
    column: $table.setPositionSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setSeaAreaCode => $composableBuilder(
    column: $table.setSeaAreaCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get haulEndTimeMs => $composableBuilder(
    column: $table.haulEndTimeMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get haulEndLatE6 => $composableBuilder(
    column: $table.haulEndLatE6,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get haulEndLonE6 => $composableBuilder(
    column: $table.haulEndLonE6,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get haulEndPositionSource => $composableBuilder(
    column: $table.haulEndPositionSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get haulEndSeaAreaCode => $composableBuilder(
    column: $table.haulEndSeaAreaCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $FishingOperationAnnotationComposer
    extends Composer<_$LogbookDatabase, FishingOperation> {
  $FishingOperationAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<int> get sequenceNo => $composableBuilder(
    column: $table.sequenceNo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gearCode =>
      $composableBuilder(column: $table.gearCode, builder: (column) => column);

  GeneratedColumn<int> get setTimeMs =>
      $composableBuilder(column: $table.setTimeMs, builder: (column) => column);

  GeneratedColumn<int> get setLatE6 =>
      $composableBuilder(column: $table.setLatE6, builder: (column) => column);

  GeneratedColumn<int> get setLonE6 =>
      $composableBuilder(column: $table.setLonE6, builder: (column) => column);

  GeneratedColumn<String> get setPositionSource => $composableBuilder(
    column: $table.setPositionSource,
    builder: (column) => column,
  );

  GeneratedColumn<String> get setSeaAreaCode => $composableBuilder(
    column: $table.setSeaAreaCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get haulEndTimeMs => $composableBuilder(
    column: $table.haulEndTimeMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get haulEndLatE6 => $composableBuilder(
    column: $table.haulEndLatE6,
    builder: (column) => column,
  );

  GeneratedColumn<int> get haulEndLonE6 => $composableBuilder(
    column: $table.haulEndLonE6,
    builder: (column) => column,
  );

  GeneratedColumn<String> get haulEndPositionSource => $composableBuilder(
    column: $table.haulEndPositionSource,
    builder: (column) => column,
  );

  GeneratedColumn<String> get haulEndSeaAreaCode => $composableBuilder(
    column: $table.haulEndSeaAreaCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $FishingOperationTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          FishingOperation,
          FishingOperationData,
          $FishingOperationFilterComposer,
          $FishingOperationOrderingComposer,
          $FishingOperationAnnotationComposer,
          $FishingOperationCreateCompanionBuilder,
          $FishingOperationUpdateCompanionBuilder,
          (
            FishingOperationData,
            BaseReferences<
              _$LogbookDatabase,
              FishingOperation,
              FishingOperationData
            >,
          ),
          FishingOperationData,
          PrefetchHooks Function()
        > {
  $FishingOperationTableManager(_$LogbookDatabase db, FishingOperation table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $FishingOperationFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $FishingOperationOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $FishingOperationAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<int?> sequenceNo = const Value.absent(),
                Value<String?> gearCode = const Value.absent(),
                Value<int?> setTimeMs = const Value.absent(),
                Value<int?> setLatE6 = const Value.absent(),
                Value<int?> setLonE6 = const Value.absent(),
                Value<String?> setPositionSource = const Value.absent(),
                Value<String?> setSeaAreaCode = const Value.absent(),
                Value<int?> haulEndTimeMs = const Value.absent(),
                Value<int?> haulEndLatE6 = const Value.absent(),
                Value<int?> haulEndLonE6 = const Value.absent(),
                Value<String?> haulEndPositionSource = const Value.absent(),
                Value<String?> haulEndSeaAreaCode = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FishingOperationCompanion(
                id: id,
                tripId: tripId,
                sequenceNo: sequenceNo,
                gearCode: gearCode,
                setTimeMs: setTimeMs,
                setLatE6: setLatE6,
                setLonE6: setLonE6,
                setPositionSource: setPositionSource,
                setSeaAreaCode: setSeaAreaCode,
                haulEndTimeMs: haulEndTimeMs,
                haulEndLatE6: haulEndLatE6,
                haulEndLonE6: haulEndLonE6,
                haulEndPositionSource: haulEndPositionSource,
                haulEndSeaAreaCode: haulEndSeaAreaCode,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tripId,
                Value<int?> sequenceNo = const Value.absent(),
                Value<String?> gearCode = const Value.absent(),
                Value<int?> setTimeMs = const Value.absent(),
                Value<int?> setLatE6 = const Value.absent(),
                Value<int?> setLonE6 = const Value.absent(),
                Value<String?> setPositionSource = const Value.absent(),
                Value<String?> setSeaAreaCode = const Value.absent(),
                Value<int?> haulEndTimeMs = const Value.absent(),
                Value<int?> haulEndLatE6 = const Value.absent(),
                Value<int?> haulEndLonE6 = const Value.absent(),
                Value<String?> haulEndPositionSource = const Value.absent(),
                Value<String?> haulEndSeaAreaCode = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FishingOperationCompanion.insert(
                id: id,
                tripId: tripId,
                sequenceNo: sequenceNo,
                gearCode: gearCode,
                setTimeMs: setTimeMs,
                setLatE6: setLatE6,
                setLonE6: setLonE6,
                setPositionSource: setPositionSource,
                setSeaAreaCode: setSeaAreaCode,
                haulEndTimeMs: haulEndTimeMs,
                haulEndLatE6: haulEndLatE6,
                haulEndLonE6: haulEndLonE6,
                haulEndPositionSource: haulEndPositionSource,
                haulEndSeaAreaCode: haulEndSeaAreaCode,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<FishingOperation, FishingOperationData>(table),
                  BaseReferences<
                    _$LogbookDatabase,
                    FishingOperation,
                    FishingOperationData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $FishingOperationProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      FishingOperation,
      FishingOperationData,
      $FishingOperationFilterComposer,
      $FishingOperationOrderingComposer,
      $FishingOperationAnnotationComposer,
      $FishingOperationCreateCompanionBuilder,
      $FishingOperationUpdateCompanionBuilder,
      (
        FishingOperationData,
        BaseReferences<
          _$LogbookDatabase,
          FishingOperation,
          FishingOperationData
        >,
      ),
      FishingOperationData,
      PrefetchHooks Function()
    >;
typedef $CatchItemCreateCompanionBuilder = CatchItemCompanion Function({
  required String id,
  required String tripId,
  Value<String?> operationId,
  Value<String?> speciesCode,
  Value<String?> speciesNameEntered,
  Value<String?> speciesListVersion,
  Value<int?> weightG,
  Value<int?> isEstimate,
  Value<String?> fate,
  Value<int> rowid,
});
typedef $CatchItemUpdateCompanionBuilder = CatchItemCompanion Function({
  Value<String> id,
  Value<String> tripId,
  Value<String?> operationId,
  Value<String?> speciesCode,
  Value<String?> speciesNameEntered,
  Value<String?> speciesListVersion,
  Value<int?> weightG,
  Value<int?> isEstimate,
  Value<String?> fate,
  Value<int> rowid,
});

class $CatchItemFilterComposer extends Composer<_$LogbookDatabase, CatchItem> {
  $CatchItemFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speciesCode => $composableBuilder(
    column: $table.speciesCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speciesNameEntered => $composableBuilder(
    column: $table.speciesNameEntered,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speciesListVersion => $composableBuilder(
    column: $table.speciesListVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weightG => $composableBuilder(
    column: $table.weightG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isEstimate => $composableBuilder(
    column: $table.isEstimate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fate => $composableBuilder(
    column: $table.fate,
    builder: (column) => ColumnFilters(column),
  );
}

class $CatchItemOrderingComposer
    extends Composer<_$LogbookDatabase, CatchItem> {
  $CatchItemOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speciesCode => $composableBuilder(
    column: $table.speciesCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speciesNameEntered => $composableBuilder(
    column: $table.speciesNameEntered,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speciesListVersion => $composableBuilder(
    column: $table.speciesListVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weightG => $composableBuilder(
    column: $table.weightG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isEstimate => $composableBuilder(
    column: $table.isEstimate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fate => $composableBuilder(
    column: $table.fate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $CatchItemAnnotationComposer
    extends Composer<_$LogbookDatabase, CatchItem> {
  $CatchItemAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get speciesCode => $composableBuilder(
    column: $table.speciesCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get speciesNameEntered => $composableBuilder(
    column: $table.speciesNameEntered,
    builder: (column) => column,
  );

  GeneratedColumn<String> get speciesListVersion => $composableBuilder(
    column: $table.speciesListVersion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weightG =>
      $composableBuilder(column: $table.weightG, builder: (column) => column);

  GeneratedColumn<int> get isEstimate => $composableBuilder(
    column: $table.isEstimate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fate =>
      $composableBuilder(column: $table.fate, builder: (column) => column);
}

class $CatchItemTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          CatchItem,
          CatchItemData,
          $CatchItemFilterComposer,
          $CatchItemOrderingComposer,
          $CatchItemAnnotationComposer,
          $CatchItemCreateCompanionBuilder,
          $CatchItemUpdateCompanionBuilder,
          (
            CatchItemData,
            BaseReferences<_$LogbookDatabase, CatchItem, CatchItemData>,
          ),
          CatchItemData,
          PrefetchHooks Function()
        > {
  $CatchItemTableManager(_$LogbookDatabase db, CatchItem table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $CatchItemFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $CatchItemOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $CatchItemAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<String?> operationId = const Value.absent(),
                Value<String?> speciesCode = const Value.absent(),
                Value<String?> speciesNameEntered = const Value.absent(),
                Value<String?> speciesListVersion = const Value.absent(),
                Value<int?> weightG = const Value.absent(),
                Value<int?> isEstimate = const Value.absent(),
                Value<String?> fate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatchItemCompanion(
                id: id,
                tripId: tripId,
                operationId: operationId,
                speciesCode: speciesCode,
                speciesNameEntered: speciesNameEntered,
                speciesListVersion: speciesListVersion,
                weightG: weightG,
                isEstimate: isEstimate,
                fate: fate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tripId,
                Value<String?> operationId = const Value.absent(),
                Value<String?> speciesCode = const Value.absent(),
                Value<String?> speciesNameEntered = const Value.absent(),
                Value<String?> speciesListVersion = const Value.absent(),
                Value<int?> weightG = const Value.absent(),
                Value<int?> isEstimate = const Value.absent(),
                Value<String?> fate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatchItemCompanion.insert(
                id: id,
                tripId: tripId,
                operationId: operationId,
                speciesCode: speciesCode,
                speciesNameEntered: speciesNameEntered,
                speciesListVersion: speciesListVersion,
                weightG: weightG,
                isEstimate: isEstimate,
                fate: fate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<CatchItem, CatchItemData>(table),
                  BaseReferences<_$LogbookDatabase, CatchItem, CatchItemData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $CatchItemProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      CatchItem,
      CatchItemData,
      $CatchItemFilterComposer,
      $CatchItemOrderingComposer,
      $CatchItemAnnotationComposer,
      $CatchItemCreateCompanionBuilder,
      $CatchItemUpdateCompanionBuilder,
      (
        CatchItemData,
        BaseReferences<_$LogbookDatabase, CatchItem, CatchItemData>,
      ),
      CatchItemData,
      PrefetchHooks Function()
    >;
typedef $ProtectedSpeciesEventCreateCompanionBuilder =
    ProtectedSpeciesEventCompanion Function({
      required String id,
      required String tripId,
      Value<String?> operationId,
      Value<String?> speciesCode,
      Value<int?> observedAtMs,
      Value<int?> latE6,
      Value<int?> lonE6,
      Value<int?> countEst,
      Value<int?> weightPerIndG,
      Value<int?> sizeEstMm,
      Value<String?> encounterType,
      Value<String?> condition,
      Value<String?> notes,
      Value<String?> photoSha256s,
      Value<int> rowid,
    });
typedef $ProtectedSpeciesEventUpdateCompanionBuilder =
    ProtectedSpeciesEventCompanion Function({
      Value<String> id,
      Value<String> tripId,
      Value<String?> operationId,
      Value<String?> speciesCode,
      Value<int?> observedAtMs,
      Value<int?> latE6,
      Value<int?> lonE6,
      Value<int?> countEst,
      Value<int?> weightPerIndG,
      Value<int?> sizeEstMm,
      Value<String?> encounterType,
      Value<String?> condition,
      Value<String?> notes,
      Value<String?> photoSha256s,
      Value<int> rowid,
    });

class $ProtectedSpeciesEventFilterComposer
    extends Composer<_$LogbookDatabase, ProtectedSpeciesEvent> {
  $ProtectedSpeciesEventFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speciesCode => $composableBuilder(
    column: $table.speciesCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get observedAtMs => $composableBuilder(
    column: $table.observedAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get latE6 => $composableBuilder(
    column: $table.latE6,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lonE6 => $composableBuilder(
    column: $table.lonE6,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get countEst => $composableBuilder(
    column: $table.countEst,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weightPerIndG => $composableBuilder(
    column: $table.weightPerIndG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeEstMm => $composableBuilder(
    column: $table.sizeEstMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get encounterType => $composableBuilder(
    column: $table.encounterType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoSha256s => $composableBuilder(
    column: $table.photoSha256s,
    builder: (column) => ColumnFilters(column),
  );
}

class $ProtectedSpeciesEventOrderingComposer
    extends Composer<_$LogbookDatabase, ProtectedSpeciesEvent> {
  $ProtectedSpeciesEventOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speciesCode => $composableBuilder(
    column: $table.speciesCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get observedAtMs => $composableBuilder(
    column: $table.observedAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get latE6 => $composableBuilder(
    column: $table.latE6,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lonE6 => $composableBuilder(
    column: $table.lonE6,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get countEst => $composableBuilder(
    column: $table.countEst,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weightPerIndG => $composableBuilder(
    column: $table.weightPerIndG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeEstMm => $composableBuilder(
    column: $table.sizeEstMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get encounterType => $composableBuilder(
    column: $table.encounterType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoSha256s => $composableBuilder(
    column: $table.photoSha256s,
    builder: (column) => ColumnOrderings(column),
  );
}

class $ProtectedSpeciesEventAnnotationComposer
    extends Composer<_$LogbookDatabase, ProtectedSpeciesEvent> {
  $ProtectedSpeciesEventAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get operationId => $composableBuilder(
    column: $table.operationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get speciesCode => $composableBuilder(
    column: $table.speciesCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get observedAtMs => $composableBuilder(
    column: $table.observedAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get latE6 =>
      $composableBuilder(column: $table.latE6, builder: (column) => column);

  GeneratedColumn<int> get lonE6 =>
      $composableBuilder(column: $table.lonE6, builder: (column) => column);

  GeneratedColumn<int> get countEst =>
      $composableBuilder(column: $table.countEst, builder: (column) => column);

  GeneratedColumn<int> get weightPerIndG => $composableBuilder(
    column: $table.weightPerIndG,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sizeEstMm =>
      $composableBuilder(column: $table.sizeEstMm, builder: (column) => column);

  GeneratedColumn<String> get encounterType => $composableBuilder(
    column: $table.encounterType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get photoSha256s => $composableBuilder(
    column: $table.photoSha256s,
    builder: (column) => column,
  );
}

class $ProtectedSpeciesEventTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          ProtectedSpeciesEvent,
          ProtectedSpeciesEventData,
          $ProtectedSpeciesEventFilterComposer,
          $ProtectedSpeciesEventOrderingComposer,
          $ProtectedSpeciesEventAnnotationComposer,
          $ProtectedSpeciesEventCreateCompanionBuilder,
          $ProtectedSpeciesEventUpdateCompanionBuilder,
          (
            ProtectedSpeciesEventData,
            BaseReferences<
              _$LogbookDatabase,
              ProtectedSpeciesEvent,
              ProtectedSpeciesEventData
            >,
          ),
          ProtectedSpeciesEventData,
          PrefetchHooks Function()
        > {
  $ProtectedSpeciesEventTableManager(
    _$LogbookDatabase db,
    ProtectedSpeciesEvent table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ProtectedSpeciesEventFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ProtectedSpeciesEventOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ProtectedSpeciesEventAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<String?> operationId = const Value.absent(),
                Value<String?> speciesCode = const Value.absent(),
                Value<int?> observedAtMs = const Value.absent(),
                Value<int?> latE6 = const Value.absent(),
                Value<int?> lonE6 = const Value.absent(),
                Value<int?> countEst = const Value.absent(),
                Value<int?> weightPerIndG = const Value.absent(),
                Value<int?> sizeEstMm = const Value.absent(),
                Value<String?> encounterType = const Value.absent(),
                Value<String?> condition = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> photoSha256s = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProtectedSpeciesEventCompanion(
                id: id,
                tripId: tripId,
                operationId: operationId,
                speciesCode: speciesCode,
                observedAtMs: observedAtMs,
                latE6: latE6,
                lonE6: lonE6,
                countEst: countEst,
                weightPerIndG: weightPerIndG,
                sizeEstMm: sizeEstMm,
                encounterType: encounterType,
                condition: condition,
                notes: notes,
                photoSha256s: photoSha256s,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tripId,
                Value<String?> operationId = const Value.absent(),
                Value<String?> speciesCode = const Value.absent(),
                Value<int?> observedAtMs = const Value.absent(),
                Value<int?> latE6 = const Value.absent(),
                Value<int?> lonE6 = const Value.absent(),
                Value<int?> countEst = const Value.absent(),
                Value<int?> weightPerIndG = const Value.absent(),
                Value<int?> sizeEstMm = const Value.absent(),
                Value<String?> encounterType = const Value.absent(),
                Value<String?> condition = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> photoSha256s = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProtectedSpeciesEventCompanion.insert(
                id: id,
                tripId: tripId,
                operationId: operationId,
                speciesCode: speciesCode,
                observedAtMs: observedAtMs,
                latE6: latE6,
                lonE6: lonE6,
                countEst: countEst,
                weightPerIndG: weightPerIndG,
                sizeEstMm: sizeEstMm,
                encounterType: encounterType,
                condition: condition,
                notes: notes,
                photoSha256s: photoSha256s,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<ProtectedSpeciesEvent, ProtectedSpeciesEventData>(
                    table,
                  ),
                  BaseReferences<
                    _$LogbookDatabase,
                    ProtectedSpeciesEvent,
                    ProtectedSpeciesEventData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ProtectedSpeciesEventProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      ProtectedSpeciesEvent,
      ProtectedSpeciesEventData,
      $ProtectedSpeciesEventFilterComposer,
      $ProtectedSpeciesEventOrderingComposer,
      $ProtectedSpeciesEventAnnotationComposer,
      $ProtectedSpeciesEventCreateCompanionBuilder,
      $ProtectedSpeciesEventUpdateCompanionBuilder,
      (
        ProtectedSpeciesEventData,
        BaseReferences<
          _$LogbookDatabase,
          ProtectedSpeciesEvent,
          ProtectedSpeciesEventData
        >,
      ),
      ProtectedSpeciesEventData,
      PrefetchHooks Function()
    >;
typedef $TransshipmentCreateCompanionBuilder = TransshipmentCompanion Function({
  required String id,
  required String tripId,
  Value<int?> occurredAtMs,
  Value<int?> latE6,
  Value<int?> lonE6,
  Value<String?> receiverRegistration,
  Value<String?> receiverLicense,
  Value<String?> receiverSignatureSha256,
  Value<int> rowid,
});
typedef $TransshipmentUpdateCompanionBuilder = TransshipmentCompanion Function({
  Value<String> id,
  Value<String> tripId,
  Value<int?> occurredAtMs,
  Value<int?> latE6,
  Value<int?> lonE6,
  Value<String?> receiverRegistration,
  Value<String?> receiverLicense,
  Value<String?> receiverSignatureSha256,
  Value<int> rowid,
});

class $TransshipmentFilterComposer
    extends Composer<_$LogbookDatabase, Transshipment> {
  $TransshipmentFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get occurredAtMs => $composableBuilder(
    column: $table.occurredAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get latE6 => $composableBuilder(
    column: $table.latE6,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lonE6 => $composableBuilder(
    column: $table.lonE6,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiverRegistration => $composableBuilder(
    column: $table.receiverRegistration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiverLicense => $composableBuilder(
    column: $table.receiverLicense,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiverSignatureSha256 => $composableBuilder(
    column: $table.receiverSignatureSha256,
    builder: (column) => ColumnFilters(column),
  );
}

class $TransshipmentOrderingComposer
    extends Composer<_$LogbookDatabase, Transshipment> {
  $TransshipmentOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get occurredAtMs => $composableBuilder(
    column: $table.occurredAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get latE6 => $composableBuilder(
    column: $table.latE6,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lonE6 => $composableBuilder(
    column: $table.lonE6,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiverRegistration => $composableBuilder(
    column: $table.receiverRegistration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiverLicense => $composableBuilder(
    column: $table.receiverLicense,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiverSignatureSha256 => $composableBuilder(
    column: $table.receiverSignatureSha256,
    builder: (column) => ColumnOrderings(column),
  );
}

class $TransshipmentAnnotationComposer
    extends Composer<_$LogbookDatabase, Transshipment> {
  $TransshipmentAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<int> get occurredAtMs => $composableBuilder(
    column: $table.occurredAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get latE6 =>
      $composableBuilder(column: $table.latE6, builder: (column) => column);

  GeneratedColumn<int> get lonE6 =>
      $composableBuilder(column: $table.lonE6, builder: (column) => column);

  GeneratedColumn<String> get receiverRegistration => $composableBuilder(
    column: $table.receiverRegistration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get receiverLicense => $composableBuilder(
    column: $table.receiverLicense,
    builder: (column) => column,
  );

  GeneratedColumn<String> get receiverSignatureSha256 => $composableBuilder(
    column: $table.receiverSignatureSha256,
    builder: (column) => column,
  );
}

class $TransshipmentTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          Transshipment,
          TransshipmentData,
          $TransshipmentFilterComposer,
          $TransshipmentOrderingComposer,
          $TransshipmentAnnotationComposer,
          $TransshipmentCreateCompanionBuilder,
          $TransshipmentUpdateCompanionBuilder,
          (
            TransshipmentData,
            BaseReferences<_$LogbookDatabase, Transshipment, TransshipmentData>,
          ),
          TransshipmentData,
          PrefetchHooks Function()
        > {
  $TransshipmentTableManager(_$LogbookDatabase db, Transshipment table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $TransshipmentFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $TransshipmentOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $TransshipmentAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<int?> occurredAtMs = const Value.absent(),
                Value<int?> latE6 = const Value.absent(),
                Value<int?> lonE6 = const Value.absent(),
                Value<String?> receiverRegistration = const Value.absent(),
                Value<String?> receiverLicense = const Value.absent(),
                Value<String?> receiverSignatureSha256 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransshipmentCompanion(
                id: id,
                tripId: tripId,
                occurredAtMs: occurredAtMs,
                latE6: latE6,
                lonE6: lonE6,
                receiverRegistration: receiverRegistration,
                receiverLicense: receiverLicense,
                receiverSignatureSha256: receiverSignatureSha256,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tripId,
                Value<int?> occurredAtMs = const Value.absent(),
                Value<int?> latE6 = const Value.absent(),
                Value<int?> lonE6 = const Value.absent(),
                Value<String?> receiverRegistration = const Value.absent(),
                Value<String?> receiverLicense = const Value.absent(),
                Value<String?> receiverSignatureSha256 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransshipmentCompanion.insert(
                id: id,
                tripId: tripId,
                occurredAtMs: occurredAtMs,
                latE6: latE6,
                lonE6: lonE6,
                receiverRegistration: receiverRegistration,
                receiverLicense: receiverLicense,
                receiverSignatureSha256: receiverSignatureSha256,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Transshipment, TransshipmentData>(table),
                  BaseReferences<
                    _$LogbookDatabase,
                    Transshipment,
                    TransshipmentData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $TransshipmentProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      Transshipment,
      TransshipmentData,
      $TransshipmentFilterComposer,
      $TransshipmentOrderingComposer,
      $TransshipmentAnnotationComposer,
      $TransshipmentCreateCompanionBuilder,
      $TransshipmentUpdateCompanionBuilder,
      (
        TransshipmentData,
        BaseReferences<_$LogbookDatabase, Transshipment, TransshipmentData>,
      ),
      TransshipmentData,
      PrefetchHooks Function()
    >;
typedef $TransshipmentItemCreateCompanionBuilder =
    TransshipmentItemCompanion Function({
      required String id,
      required String tripId,
      Value<String?> transshipmentId,
      Value<String?> speciesCode,
      Value<int?> weightG,
      Value<int> rowid,
    });
typedef $TransshipmentItemUpdateCompanionBuilder =
    TransshipmentItemCompanion Function({
      Value<String> id,
      Value<String> tripId,
      Value<String?> transshipmentId,
      Value<String?> speciesCode,
      Value<int?> weightG,
      Value<int> rowid,
    });

class $TransshipmentItemFilterComposer
    extends Composer<_$LogbookDatabase, TransshipmentItem> {
  $TransshipmentItemFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transshipmentId => $composableBuilder(
    column: $table.transshipmentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speciesCode => $composableBuilder(
    column: $table.speciesCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weightG => $composableBuilder(
    column: $table.weightG,
    builder: (column) => ColumnFilters(column),
  );
}

class $TransshipmentItemOrderingComposer
    extends Composer<_$LogbookDatabase, TransshipmentItem> {
  $TransshipmentItemOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transshipmentId => $composableBuilder(
    column: $table.transshipmentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speciesCode => $composableBuilder(
    column: $table.speciesCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weightG => $composableBuilder(
    column: $table.weightG,
    builder: (column) => ColumnOrderings(column),
  );
}

class $TransshipmentItemAnnotationComposer
    extends Composer<_$LogbookDatabase, TransshipmentItem> {
  $TransshipmentItemAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get transshipmentId => $composableBuilder(
    column: $table.transshipmentId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get speciesCode => $composableBuilder(
    column: $table.speciesCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weightG =>
      $composableBuilder(column: $table.weightG, builder: (column) => column);
}

class $TransshipmentItemTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          TransshipmentItem,
          TransshipmentItemData,
          $TransshipmentItemFilterComposer,
          $TransshipmentItemOrderingComposer,
          $TransshipmentItemAnnotationComposer,
          $TransshipmentItemCreateCompanionBuilder,
          $TransshipmentItemUpdateCompanionBuilder,
          (
            TransshipmentItemData,
            BaseReferences<
              _$LogbookDatabase,
              TransshipmentItem,
              TransshipmentItemData
            >,
          ),
          TransshipmentItemData,
          PrefetchHooks Function()
        > {
  $TransshipmentItemTableManager(_$LogbookDatabase db, TransshipmentItem table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $TransshipmentItemFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $TransshipmentItemOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $TransshipmentItemAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<String?> transshipmentId = const Value.absent(),
                Value<String?> speciesCode = const Value.absent(),
                Value<int?> weightG = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransshipmentItemCompanion(
                id: id,
                tripId: tripId,
                transshipmentId: transshipmentId,
                speciesCode: speciesCode,
                weightG: weightG,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tripId,
                Value<String?> transshipmentId = const Value.absent(),
                Value<String?> speciesCode = const Value.absent(),
                Value<int?> weightG = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransshipmentItemCompanion.insert(
                id: id,
                tripId: tripId,
                transshipmentId: transshipmentId,
                speciesCode: speciesCode,
                weightG: weightG,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<TransshipmentItem, TransshipmentItemData>(table),
                  BaseReferences<
                    _$LogbookDatabase,
                    TransshipmentItem,
                    TransshipmentItemData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $TransshipmentItemProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      TransshipmentItem,
      TransshipmentItemData,
      $TransshipmentItemFilterComposer,
      $TransshipmentItemOrderingComposer,
      $TransshipmentItemAnnotationComposer,
      $TransshipmentItemCreateCompanionBuilder,
      $TransshipmentItemUpdateCompanionBuilder,
      (
        TransshipmentItemData,
        BaseReferences<
          _$LogbookDatabase,
          TransshipmentItem,
          TransshipmentItemData
        >,
      ),
      TransshipmentItemData,
      PrefetchHooks Function()
    >;
typedef $NoteCreateCompanionBuilder = NoteCompanion Function({
  required String id,
  required String tripId,
  Value<int?> occurredAtMs,
  Value<int?> latE6,
  Value<int?> lonE6,
  Value<String?> noteText,
  Value<String?> photoSha256s,
  Value<int> rowid,
});
typedef $NoteUpdateCompanionBuilder = NoteCompanion Function({
  Value<String> id,
  Value<String> tripId,
  Value<int?> occurredAtMs,
  Value<int?> latE6,
  Value<int?> lonE6,
  Value<String?> noteText,
  Value<String?> photoSha256s,
  Value<int> rowid,
});

class $NoteFilterComposer extends Composer<_$LogbookDatabase, Note> {
  $NoteFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get occurredAtMs => $composableBuilder(
    column: $table.occurredAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get latE6 => $composableBuilder(
    column: $table.latE6,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lonE6 => $composableBuilder(
    column: $table.lonE6,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noteText => $composableBuilder(
    column: $table.noteText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoSha256s => $composableBuilder(
    column: $table.photoSha256s,
    builder: (column) => ColumnFilters(column),
  );
}

class $NoteOrderingComposer extends Composer<_$LogbookDatabase, Note> {
  $NoteOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get occurredAtMs => $composableBuilder(
    column: $table.occurredAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get latE6 => $composableBuilder(
    column: $table.latE6,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lonE6 => $composableBuilder(
    column: $table.lonE6,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noteText => $composableBuilder(
    column: $table.noteText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoSha256s => $composableBuilder(
    column: $table.photoSha256s,
    builder: (column) => ColumnOrderings(column),
  );
}

class $NoteAnnotationComposer extends Composer<_$LogbookDatabase, Note> {
  $NoteAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<int> get occurredAtMs => $composableBuilder(
    column: $table.occurredAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get latE6 =>
      $composableBuilder(column: $table.latE6, builder: (column) => column);

  GeneratedColumn<int> get lonE6 =>
      $composableBuilder(column: $table.lonE6, builder: (column) => column);

  GeneratedColumn<String> get noteText =>
      $composableBuilder(column: $table.noteText, builder: (column) => column);

  GeneratedColumn<String> get photoSha256s => $composableBuilder(
    column: $table.photoSha256s,
    builder: (column) => column,
  );
}

class $NoteTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          Note,
          NoteData,
          $NoteFilterComposer,
          $NoteOrderingComposer,
          $NoteAnnotationComposer,
          $NoteCreateCompanionBuilder,
          $NoteUpdateCompanionBuilder,
          (NoteData, BaseReferences<_$LogbookDatabase, Note, NoteData>),
          NoteData,
          PrefetchHooks Function()
        > {
  $NoteTableManager(_$LogbookDatabase db, Note table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $NoteFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $NoteOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $NoteAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<int?> occurredAtMs = const Value.absent(),
                Value<int?> latE6 = const Value.absent(),
                Value<int?> lonE6 = const Value.absent(),
                Value<String?> noteText = const Value.absent(),
                Value<String?> photoSha256s = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NoteCompanion(
                id: id,
                tripId: tripId,
                occurredAtMs: occurredAtMs,
                latE6: latE6,
                lonE6: lonE6,
                noteText: noteText,
                photoSha256s: photoSha256s,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String tripId,
                Value<int?> occurredAtMs = const Value.absent(),
                Value<int?> latE6 = const Value.absent(),
                Value<int?> lonE6 = const Value.absent(),
                Value<String?> noteText = const Value.absent(),
                Value<String?> photoSha256s = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NoteCompanion.insert(
                id: id,
                tripId: tripId,
                occurredAtMs: occurredAtMs,
                latE6: latE6,
                lonE6: lonE6,
                noteText: noteText,
                photoSha256s: photoSha256s,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Note, NoteData>(table),
                  BaseReferences<_$LogbookDatabase, Note, NoteData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $NoteProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      Note,
      NoteData,
      $NoteFilterComposer,
      $NoteOrderingComposer,
      $NoteAnnotationComposer,
      $NoteCreateCompanionBuilder,
      $NoteUpdateCompanionBuilder,
      (NoteData, BaseReferences<_$LogbookDatabase, Note, NoteData>),
      NoteData,
      PrefetchHooks Function()
    >;
typedef $PersonCreateCompanionBuilder = PersonCompanion Function({
  required String id,
  Value<String?> role,
  Value<String?> fullName,
  Value<String?> dateOfBirth,
  Value<String?> address,
  Value<String?> phone,
  Value<int> rowid,
});
typedef $PersonUpdateCompanionBuilder = PersonCompanion Function({
  Value<String> id,
  Value<String?> role,
  Value<String?> fullName,
  Value<String?> dateOfBirth,
  Value<String?> address,
  Value<String?> phone,
  Value<int> rowid,
});

class $PersonFilterComposer extends Composer<_$LogbookDatabase, Person> {
  $PersonFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );
}

class $PersonOrderingComposer extends Composer<_$LogbookDatabase, Person> {
  $PersonOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );
}

class $PersonAnnotationComposer extends Composer<_$LogbookDatabase, Person> {
  $PersonAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);
}

class $PersonTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          Person,
          PersonData,
          $PersonFilterComposer,
          $PersonOrderingComposer,
          $PersonAnnotationComposer,
          $PersonCreateCompanionBuilder,
          $PersonUpdateCompanionBuilder,
          (PersonData, BaseReferences<_$LogbookDatabase, Person, PersonData>),
          PersonData,
          PrefetchHooks Function()
        > {
  $PersonTableManager(_$LogbookDatabase db, Person table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $PersonFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $PersonOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $PersonAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> role = const Value.absent(),
                Value<String?> fullName = const Value.absent(),
                Value<String?> dateOfBirth = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersonCompanion(
                id: id,
                role: role,
                fullName: fullName,
                dateOfBirth: dateOfBirth,
                address: address,
                phone: phone,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> role = const Value.absent(),
                Value<String?> fullName = const Value.absent(),
                Value<String?> dateOfBirth = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersonCompanion.insert(
                id: id,
                role: role,
                fullName: fullName,
                dateOfBirth: dateOfBirth,
                address: address,
                phone: phone,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Person, PersonData>(table),
                  BaseReferences<_$LogbookDatabase, Person, PersonData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $PersonProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      Person,
      PersonData,
      $PersonFilterComposer,
      $PersonOrderingComposer,
      $PersonAnnotationComposer,
      $PersonCreateCompanionBuilder,
      $PersonUpdateCompanionBuilder,
      (PersonData, BaseReferences<_$LogbookDatabase, Person, PersonData>),
      PersonData,
      PrefetchHooks Function()
    >;
typedef $VesselCreateCompanionBuilder = VesselCompanion Function({
  required String id,
  Value<String?> registrationNumber,
  Value<String?> vesselName,
  Value<String?> flagCountry,
  Value<int?> lengthOverallMm,
  Value<int?> enginePowerW,
  Value<String?> ownerId,
  Value<String?> licenseNumber,
  Value<String?> licenseExpiry,
  Value<String?> mainGearCode,
  Value<String?> secondaryGearCodes,
  Value<String?> homePort,
  Value<int?> hasGps,
  Value<int> rowid,
});
typedef $VesselUpdateCompanionBuilder = VesselCompanion Function({
  Value<String> id,
  Value<String?> registrationNumber,
  Value<String?> vesselName,
  Value<String?> flagCountry,
  Value<int?> lengthOverallMm,
  Value<int?> enginePowerW,
  Value<String?> ownerId,
  Value<String?> licenseNumber,
  Value<String?> licenseExpiry,
  Value<String?> mainGearCode,
  Value<String?> secondaryGearCodes,
  Value<String?> homePort,
  Value<int?> hasGps,
  Value<int> rowid,
});

class $VesselFilterComposer extends Composer<_$LogbookDatabase, Vessel> {
  $VesselFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get registrationNumber => $composableBuilder(
    column: $table.registrationNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vesselName => $composableBuilder(
    column: $table.vesselName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flagCountry => $composableBuilder(
    column: $table.flagCountry,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lengthOverallMm => $composableBuilder(
    column: $table.lengthOverallMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get enginePowerW => $composableBuilder(
    column: $table.enginePowerW,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licenseNumber => $composableBuilder(
    column: $table.licenseNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licenseExpiry => $composableBuilder(
    column: $table.licenseExpiry,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mainGearCode => $composableBuilder(
    column: $table.mainGearCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get secondaryGearCodes => $composableBuilder(
    column: $table.secondaryGearCodes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get homePort => $composableBuilder(
    column: $table.homePort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hasGps => $composableBuilder(
    column: $table.hasGps,
    builder: (column) => ColumnFilters(column),
  );
}

class $VesselOrderingComposer extends Composer<_$LogbookDatabase, Vessel> {
  $VesselOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get registrationNumber => $composableBuilder(
    column: $table.registrationNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vesselName => $composableBuilder(
    column: $table.vesselName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flagCountry => $composableBuilder(
    column: $table.flagCountry,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lengthOverallMm => $composableBuilder(
    column: $table.lengthOverallMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get enginePowerW => $composableBuilder(
    column: $table.enginePowerW,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licenseNumber => $composableBuilder(
    column: $table.licenseNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licenseExpiry => $composableBuilder(
    column: $table.licenseExpiry,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mainGearCode => $composableBuilder(
    column: $table.mainGearCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get secondaryGearCodes => $composableBuilder(
    column: $table.secondaryGearCodes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get homePort => $composableBuilder(
    column: $table.homePort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hasGps => $composableBuilder(
    column: $table.hasGps,
    builder: (column) => ColumnOrderings(column),
  );
}

class $VesselAnnotationComposer extends Composer<_$LogbookDatabase, Vessel> {
  $VesselAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get registrationNumber => $composableBuilder(
    column: $table.registrationNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vesselName => $composableBuilder(
    column: $table.vesselName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get flagCountry => $composableBuilder(
    column: $table.flagCountry,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lengthOverallMm => $composableBuilder(
    column: $table.lengthOverallMm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get enginePowerW => $composableBuilder(
    column: $table.enginePowerW,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<String> get licenseNumber => $composableBuilder(
    column: $table.licenseNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get licenseExpiry => $composableBuilder(
    column: $table.licenseExpiry,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mainGearCode => $composableBuilder(
    column: $table.mainGearCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get secondaryGearCodes => $composableBuilder(
    column: $table.secondaryGearCodes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get homePort =>
      $composableBuilder(column: $table.homePort, builder: (column) => column);

  GeneratedColumn<int> get hasGps =>
      $composableBuilder(column: $table.hasGps, builder: (column) => column);
}

class $VesselTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          Vessel,
          VesselData,
          $VesselFilterComposer,
          $VesselOrderingComposer,
          $VesselAnnotationComposer,
          $VesselCreateCompanionBuilder,
          $VesselUpdateCompanionBuilder,
          (VesselData, BaseReferences<_$LogbookDatabase, Vessel, VesselData>),
          VesselData,
          PrefetchHooks Function()
        > {
  $VesselTableManager(_$LogbookDatabase db, Vessel table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $VesselFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $VesselOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $VesselAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> registrationNumber = const Value.absent(),
                Value<String?> vesselName = const Value.absent(),
                Value<String?> flagCountry = const Value.absent(),
                Value<int?> lengthOverallMm = const Value.absent(),
                Value<int?> enginePowerW = const Value.absent(),
                Value<String?> ownerId = const Value.absent(),
                Value<String?> licenseNumber = const Value.absent(),
                Value<String?> licenseExpiry = const Value.absent(),
                Value<String?> mainGearCode = const Value.absent(),
                Value<String?> secondaryGearCodes = const Value.absent(),
                Value<String?> homePort = const Value.absent(),
                Value<int?> hasGps = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VesselCompanion(
                id: id,
                registrationNumber: registrationNumber,
                vesselName: vesselName,
                flagCountry: flagCountry,
                lengthOverallMm: lengthOverallMm,
                enginePowerW: enginePowerW,
                ownerId: ownerId,
                licenseNumber: licenseNumber,
                licenseExpiry: licenseExpiry,
                mainGearCode: mainGearCode,
                secondaryGearCodes: secondaryGearCodes,
                homePort: homePort,
                hasGps: hasGps,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> registrationNumber = const Value.absent(),
                Value<String?> vesselName = const Value.absent(),
                Value<String?> flagCountry = const Value.absent(),
                Value<int?> lengthOverallMm = const Value.absent(),
                Value<int?> enginePowerW = const Value.absent(),
                Value<String?> ownerId = const Value.absent(),
                Value<String?> licenseNumber = const Value.absent(),
                Value<String?> licenseExpiry = const Value.absent(),
                Value<String?> mainGearCode = const Value.absent(),
                Value<String?> secondaryGearCodes = const Value.absent(),
                Value<String?> homePort = const Value.absent(),
                Value<int?> hasGps = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VesselCompanion.insert(
                id: id,
                registrationNumber: registrationNumber,
                vesselName: vesselName,
                flagCountry: flagCountry,
                lengthOverallMm: lengthOverallMm,
                enginePowerW: enginePowerW,
                ownerId: ownerId,
                licenseNumber: licenseNumber,
                licenseExpiry: licenseExpiry,
                mainGearCode: mainGearCode,
                secondaryGearCodes: secondaryGearCodes,
                homePort: homePort,
                hasGps: hasGps,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Vessel, VesselData>(table),
                  BaseReferences<_$LogbookDatabase, Vessel, VesselData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $VesselProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      Vessel,
      VesselData,
      $VesselFilterComposer,
      $VesselOrderingComposer,
      $VesselAnnotationComposer,
      $VesselCreateCompanionBuilder,
      $VesselUpdateCompanionBuilder,
      (VesselData, BaseReferences<_$LogbookDatabase, Vessel, VesselData>),
      VesselData,
      PrefetchHooks Function()
    >;
typedef $GearSpecCreateCompanionBuilder = GearSpecCompanion Function({
  required String id,
  Value<String?> vesselId,
  Value<String?> gearCode,
  Value<int?> lineLengthMm,
  Value<int?> hookCount,
  Value<int?> netLengthMm,
  Value<int?> netHeightMm,
  Value<int?> mouthCircumferenceMm,
  Value<int?> headlineLengthMm,
  Value<int?> meshSizeUm,
  Value<int?> lightPowerMw,
  Value<String?> otherSpec,
  Value<int> rowid,
});
typedef $GearSpecUpdateCompanionBuilder = GearSpecCompanion Function({
  Value<String> id,
  Value<String?> vesselId,
  Value<String?> gearCode,
  Value<int?> lineLengthMm,
  Value<int?> hookCount,
  Value<int?> netLengthMm,
  Value<int?> netHeightMm,
  Value<int?> mouthCircumferenceMm,
  Value<int?> headlineLengthMm,
  Value<int?> meshSizeUm,
  Value<int?> lightPowerMw,
  Value<String?> otherSpec,
  Value<int> rowid,
});

class $GearSpecFilterComposer extends Composer<_$LogbookDatabase, GearSpec> {
  $GearSpecFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vesselId => $composableBuilder(
    column: $table.vesselId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gearCode => $composableBuilder(
    column: $table.gearCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lineLengthMm => $composableBuilder(
    column: $table.lineLengthMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hookCount => $composableBuilder(
    column: $table.hookCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get netLengthMm => $composableBuilder(
    column: $table.netLengthMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get netHeightMm => $composableBuilder(
    column: $table.netHeightMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mouthCircumferenceMm => $composableBuilder(
    column: $table.mouthCircumferenceMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get headlineLengthMm => $composableBuilder(
    column: $table.headlineLengthMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get meshSizeUm => $composableBuilder(
    column: $table.meshSizeUm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lightPowerMw => $composableBuilder(
    column: $table.lightPowerMw,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get otherSpec => $composableBuilder(
    column: $table.otherSpec,
    builder: (column) => ColumnFilters(column),
  );
}

class $GearSpecOrderingComposer extends Composer<_$LogbookDatabase, GearSpec> {
  $GearSpecOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vesselId => $composableBuilder(
    column: $table.vesselId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gearCode => $composableBuilder(
    column: $table.gearCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lineLengthMm => $composableBuilder(
    column: $table.lineLengthMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hookCount => $composableBuilder(
    column: $table.hookCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get netLengthMm => $composableBuilder(
    column: $table.netLengthMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get netHeightMm => $composableBuilder(
    column: $table.netHeightMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mouthCircumferenceMm => $composableBuilder(
    column: $table.mouthCircumferenceMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get headlineLengthMm => $composableBuilder(
    column: $table.headlineLengthMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get meshSizeUm => $composableBuilder(
    column: $table.meshSizeUm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lightPowerMw => $composableBuilder(
    column: $table.lightPowerMw,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get otherSpec => $composableBuilder(
    column: $table.otherSpec,
    builder: (column) => ColumnOrderings(column),
  );
}

class $GearSpecAnnotationComposer
    extends Composer<_$LogbookDatabase, GearSpec> {
  $GearSpecAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get vesselId =>
      $composableBuilder(column: $table.vesselId, builder: (column) => column);

  GeneratedColumn<String> get gearCode =>
      $composableBuilder(column: $table.gearCode, builder: (column) => column);

  GeneratedColumn<int> get lineLengthMm => $composableBuilder(
    column: $table.lineLengthMm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hookCount =>
      $composableBuilder(column: $table.hookCount, builder: (column) => column);

  GeneratedColumn<int> get netLengthMm => $composableBuilder(
    column: $table.netLengthMm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get netHeightMm => $composableBuilder(
    column: $table.netHeightMm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mouthCircumferenceMm => $composableBuilder(
    column: $table.mouthCircumferenceMm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get headlineLengthMm => $composableBuilder(
    column: $table.headlineLengthMm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get meshSizeUm => $composableBuilder(
    column: $table.meshSizeUm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lightPowerMw => $composableBuilder(
    column: $table.lightPowerMw,
    builder: (column) => column,
  );

  GeneratedColumn<String> get otherSpec =>
      $composableBuilder(column: $table.otherSpec, builder: (column) => column);
}

class $GearSpecTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          GearSpec,
          GearSpecData,
          $GearSpecFilterComposer,
          $GearSpecOrderingComposer,
          $GearSpecAnnotationComposer,
          $GearSpecCreateCompanionBuilder,
          $GearSpecUpdateCompanionBuilder,
          (
            GearSpecData,
            BaseReferences<_$LogbookDatabase, GearSpec, GearSpecData>,
          ),
          GearSpecData,
          PrefetchHooks Function()
        > {
  $GearSpecTableManager(_$LogbookDatabase db, GearSpec table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $GearSpecFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $GearSpecOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $GearSpecAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> vesselId = const Value.absent(),
                Value<String?> gearCode = const Value.absent(),
                Value<int?> lineLengthMm = const Value.absent(),
                Value<int?> hookCount = const Value.absent(),
                Value<int?> netLengthMm = const Value.absent(),
                Value<int?> netHeightMm = const Value.absent(),
                Value<int?> mouthCircumferenceMm = const Value.absent(),
                Value<int?> headlineLengthMm = const Value.absent(),
                Value<int?> meshSizeUm = const Value.absent(),
                Value<int?> lightPowerMw = const Value.absent(),
                Value<String?> otherSpec = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GearSpecCompanion(
                id: id,
                vesselId: vesselId,
                gearCode: gearCode,
                lineLengthMm: lineLengthMm,
                hookCount: hookCount,
                netLengthMm: netLengthMm,
                netHeightMm: netHeightMm,
                mouthCircumferenceMm: mouthCircumferenceMm,
                headlineLengthMm: headlineLengthMm,
                meshSizeUm: meshSizeUm,
                lightPowerMw: lightPowerMw,
                otherSpec: otherSpec,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> vesselId = const Value.absent(),
                Value<String?> gearCode = const Value.absent(),
                Value<int?> lineLengthMm = const Value.absent(),
                Value<int?> hookCount = const Value.absent(),
                Value<int?> netLengthMm = const Value.absent(),
                Value<int?> netHeightMm = const Value.absent(),
                Value<int?> mouthCircumferenceMm = const Value.absent(),
                Value<int?> headlineLengthMm = const Value.absent(),
                Value<int?> meshSizeUm = const Value.absent(),
                Value<int?> lightPowerMw = const Value.absent(),
                Value<String?> otherSpec = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GearSpecCompanion.insert(
                id: id,
                vesselId: vesselId,
                gearCode: gearCode,
                lineLengthMm: lineLengthMm,
                hookCount: hookCount,
                netLengthMm: netLengthMm,
                netHeightMm: netHeightMm,
                mouthCircumferenceMm: mouthCircumferenceMm,
                headlineLengthMm: headlineLengthMm,
                meshSizeUm: meshSizeUm,
                lightPowerMw: lightPowerMw,
                otherSpec: otherSpec,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<GearSpec, GearSpecData>(table),
                  BaseReferences<_$LogbookDatabase, GearSpec, GearSpecData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $GearSpecProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      GearSpec,
      GearSpecData,
      $GearSpecFilterComposer,
      $GearSpecOrderingComposer,
      $GearSpecAnnotationComposer,
      $GearSpecCreateCompanionBuilder,
      $GearSpecUpdateCompanionBuilder,
      (GearSpecData, BaseReferences<_$LogbookDatabase, GearSpec, GearSpecData>),
      GearSpecData,
      PrefetchHooks Function()
    >;
typedef $LedgerCreateCompanionBuilder = LedgerCompanion Function({
  required String entryId,
  required String tripId,
  required int seq,
  required String entityType,
  required String entityId,
  required int version,
  Value<String?> supersedesId,
  required int isDeleted,
  required String body,
  required String prevHash,
  required String recordHash,
  Value<int> rowid,
});
typedef $LedgerUpdateCompanionBuilder = LedgerCompanion Function({
  Value<String> entryId,
  Value<String> tripId,
  Value<int> seq,
  Value<String> entityType,
  Value<String> entityId,
  Value<int> version,
  Value<String?> supersedesId,
  Value<int> isDeleted,
  Value<String> body,
  Value<String> prevHash,
  Value<String> recordHash,
  Value<int> rowid,
});

class $LedgerFilterComposer extends Composer<_$LogbookDatabase, Ledger> {
  $LedgerFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get entryId => $composableBuilder(
    column: $table.entryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supersedesId => $composableBuilder(
    column: $table.supersedesId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prevHash => $composableBuilder(
    column: $table.prevHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordHash => $composableBuilder(
    column: $table.recordHash,
    builder: (column) => ColumnFilters(column),
  );
}

class $LedgerOrderingComposer extends Composer<_$LogbookDatabase, Ledger> {
  $LedgerOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get entryId => $composableBuilder(
    column: $table.entryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supersedesId => $composableBuilder(
    column: $table.supersedesId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prevHash => $composableBuilder(
    column: $table.prevHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordHash => $composableBuilder(
    column: $table.recordHash,
    builder: (column) => ColumnOrderings(column),
  );
}

class $LedgerAnnotationComposer extends Composer<_$LogbookDatabase, Ledger> {
  $LedgerAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get entryId =>
      $composableBuilder(column: $table.entryId, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get supersedesId => $composableBuilder(
    column: $table.supersedesId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get prevHash =>
      $composableBuilder(column: $table.prevHash, builder: (column) => column);

  GeneratedColumn<String> get recordHash => $composableBuilder(
    column: $table.recordHash,
    builder: (column) => column,
  );
}

class $LedgerTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          Ledger,
          LedgerRow,
          $LedgerFilterComposer,
          $LedgerOrderingComposer,
          $LedgerAnnotationComposer,
          $LedgerCreateCompanionBuilder,
          $LedgerUpdateCompanionBuilder,
          (LedgerRow, BaseReferences<_$LogbookDatabase, Ledger, LedgerRow>),
          LedgerRow,
          PrefetchHooks Function()
        > {
  $LedgerTableManager(_$LogbookDatabase db, Ledger table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $LedgerFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $LedgerOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $LedgerAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String?> supersedesId = const Value.absent(),
                Value<int> isDeleted = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> prevHash = const Value.absent(),
                Value<String> recordHash = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LedgerCompanion(
                entryId: entryId,
                tripId: tripId,
                seq: seq,
                entityType: entityType,
                entityId: entityId,
                version: version,
                supersedesId: supersedesId,
                isDeleted: isDeleted,
                body: body,
                prevHash: prevHash,
                recordHash: recordHash,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                required String tripId,
                required int seq,
                required String entityType,
                required String entityId,
                required int version,
                Value<String?> supersedesId = const Value.absent(),
                required int isDeleted,
                required String body,
                required String prevHash,
                required String recordHash,
                Value<int> rowid = const Value.absent(),
              }) => LedgerCompanion.insert(
                entryId: entryId,
                tripId: tripId,
                seq: seq,
                entityType: entityType,
                entityId: entityId,
                version: version,
                supersedesId: supersedesId,
                isDeleted: isDeleted,
                body: body,
                prevHash: prevHash,
                recordHash: recordHash,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Ledger, LedgerRow>(table),
                  BaseReferences<_$LogbookDatabase, Ledger, LedgerRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $LedgerProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      Ledger,
      LedgerRow,
      $LedgerFilterComposer,
      $LedgerOrderingComposer,
      $LedgerAnnotationComposer,
      $LedgerCreateCompanionBuilder,
      $LedgerUpdateCompanionBuilder,
      (LedgerRow, BaseReferences<_$LogbookDatabase, Ledger, LedgerRow>),
      LedgerRow,
      PrefetchHooks Function()
    >;
typedef $ChainHeadCreateCompanionBuilder = ChainHeadCompanion Function({
  required String tripId,
  required String keyId,
  required int seq,
  required String hash,
  required String mac,
  Value<int> rowid,
});
typedef $ChainHeadUpdateCompanionBuilder = ChainHeadCompanion Function({
  Value<String> tripId,
  Value<String> keyId,
  Value<int> seq,
  Value<String> hash,
  Value<String> mac,
  Value<int> rowid,
});

class $ChainHeadFilterComposer extends Composer<_$LogbookDatabase, ChainHead> {
  $ChainHeadFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keyId => $composableBuilder(
    column: $table.keyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hash => $composableBuilder(
    column: $table.hash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mac => $composableBuilder(
    column: $table.mac,
    builder: (column) => ColumnFilters(column),
  );
}

class $ChainHeadOrderingComposer
    extends Composer<_$LogbookDatabase, ChainHead> {
  $ChainHeadOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keyId => $composableBuilder(
    column: $table.keyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hash => $composableBuilder(
    column: $table.hash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mac => $composableBuilder(
    column: $table.mac,
    builder: (column) => ColumnOrderings(column),
  );
}

class $ChainHeadAnnotationComposer
    extends Composer<_$LogbookDatabase, ChainHead> {
  $ChainHeadAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get keyId =>
      $composableBuilder(column: $table.keyId, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<String> get hash =>
      $composableBuilder(column: $table.hash, builder: (column) => column);

  GeneratedColumn<String> get mac =>
      $composableBuilder(column: $table.mac, builder: (column) => column);
}

class $ChainHeadTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          ChainHead,
          ChainHeadData,
          $ChainHeadFilterComposer,
          $ChainHeadOrderingComposer,
          $ChainHeadAnnotationComposer,
          $ChainHeadCreateCompanionBuilder,
          $ChainHeadUpdateCompanionBuilder,
          (
            ChainHeadData,
            BaseReferences<_$LogbookDatabase, ChainHead, ChainHeadData>,
          ),
          ChainHeadData,
          PrefetchHooks Function()
        > {
  $ChainHeadTableManager(_$LogbookDatabase db, ChainHead table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ChainHeadFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ChainHeadOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ChainHeadAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> tripId = const Value.absent(),
                Value<String> keyId = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<String> hash = const Value.absent(),
                Value<String> mac = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChainHeadCompanion(
                tripId: tripId,
                keyId: keyId,
                seq: seq,
                hash: hash,
                mac: mac,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String tripId,
                required String keyId,
                required int seq,
                required String hash,
                required String mac,
                Value<int> rowid = const Value.absent(),
              }) => ChainHeadCompanion.insert(
                tripId: tripId,
                keyId: keyId,
                seq: seq,
                hash: hash,
                mac: mac,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<ChainHead, ChainHeadData>(table),
                  BaseReferences<_$LogbookDatabase, ChainHead, ChainHeadData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ChainHeadProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      ChainHead,
      ChainHeadData,
      $ChainHeadFilterComposer,
      $ChainHeadOrderingComposer,
      $ChainHeadAnnotationComposer,
      $ChainHeadCreateCompanionBuilder,
      $ChainHeadUpdateCompanionBuilder,
      (
        ChainHeadData,
        BaseReferences<_$LogbookDatabase, ChainHead, ChainHeadData>,
      ),
      ChainHeadData,
      PrefetchHooks Function()
    >;
typedef $PendingWriteCreateCompanionBuilder = PendingWriteCompanion Function({
  Value<int> id,
  required int batchId,
  required String tripId,
  required String changeJson,
  required String metaJson,
  Value<String?> positionSlot,
  required int createdAtMs,
  Value<String?> error,
});
typedef $PendingWriteUpdateCompanionBuilder = PendingWriteCompanion Function({
  Value<int> id,
  Value<int> batchId,
  Value<String> tripId,
  Value<String> changeJson,
  Value<String> metaJson,
  Value<String?> positionSlot,
  Value<int> createdAtMs,
  Value<String?> error,
});

class $PendingWriteFilterComposer
    extends Composer<_$LogbookDatabase, PendingWrite> {
  $PendingWriteFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get changeJson => $composableBuilder(
    column: $table.changeJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metaJson => $composableBuilder(
    column: $table.metaJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get positionSlot => $composableBuilder(
    column: $table.positionSlot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtMs => $composableBuilder(
    column: $table.createdAtMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get error => $composableBuilder(
    column: $table.error,
    builder: (column) => ColumnFilters(column),
  );
}

class $PendingWriteOrderingComposer
    extends Composer<_$LogbookDatabase, PendingWrite> {
  $PendingWriteOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tripId => $composableBuilder(
    column: $table.tripId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get changeJson => $composableBuilder(
    column: $table.changeJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metaJson => $composableBuilder(
    column: $table.metaJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get positionSlot => $composableBuilder(
    column: $table.positionSlot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtMs => $composableBuilder(
    column: $table.createdAtMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get error => $composableBuilder(
    column: $table.error,
    builder: (column) => ColumnOrderings(column),
  );
}

class $PendingWriteAnnotationComposer
    extends Composer<_$LogbookDatabase, PendingWrite> {
  $PendingWriteAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get batchId =>
      $composableBuilder(column: $table.batchId, builder: (column) => column);

  GeneratedColumn<String> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get changeJson => $composableBuilder(
    column: $table.changeJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get metaJson =>
      $composableBuilder(column: $table.metaJson, builder: (column) => column);

  GeneratedColumn<String> get positionSlot => $composableBuilder(
    column: $table.positionSlot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtMs => $composableBuilder(
    column: $table.createdAtMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get error =>
      $composableBuilder(column: $table.error, builder: (column) => column);
}

class $PendingWriteTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          PendingWrite,
          PendingWriteData,
          $PendingWriteFilterComposer,
          $PendingWriteOrderingComposer,
          $PendingWriteAnnotationComposer,
          $PendingWriteCreateCompanionBuilder,
          $PendingWriteUpdateCompanionBuilder,
          (
            PendingWriteData,
            BaseReferences<_$LogbookDatabase, PendingWrite, PendingWriteData>,
          ),
          PendingWriteData,
          PrefetchHooks Function()
        > {
  $PendingWriteTableManager(_$LogbookDatabase db, PendingWrite table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $PendingWriteFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $PendingWriteOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $PendingWriteAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> batchId = const Value.absent(),
                Value<String> tripId = const Value.absent(),
                Value<String> changeJson = const Value.absent(),
                Value<String> metaJson = const Value.absent(),
                Value<String?> positionSlot = const Value.absent(),
                Value<int> createdAtMs = const Value.absent(),
                Value<String?> error = const Value.absent(),
              }) => PendingWriteCompanion(
                id: id,
                batchId: batchId,
                tripId: tripId,
                changeJson: changeJson,
                metaJson: metaJson,
                positionSlot: positionSlot,
                createdAtMs: createdAtMs,
                error: error,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int batchId,
                required String tripId,
                required String changeJson,
                required String metaJson,
                Value<String?> positionSlot = const Value.absent(),
                required int createdAtMs,
                Value<String?> error = const Value.absent(),
              }) => PendingWriteCompanion.insert(
                id: id,
                batchId: batchId,
                tripId: tripId,
                changeJson: changeJson,
                metaJson: metaJson,
                positionSlot: positionSlot,
                createdAtMs: createdAtMs,
                error: error,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<PendingWrite, PendingWriteData>(table),
                  BaseReferences<
                    _$LogbookDatabase,
                    PendingWrite,
                    PendingWriteData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $PendingWriteProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      PendingWrite,
      PendingWriteData,
      $PendingWriteFilterComposer,
      $PendingWriteOrderingComposer,
      $PendingWriteAnnotationComposer,
      $PendingWriteCreateCompanionBuilder,
      $PendingWriteUpdateCompanionBuilder,
      (
        PendingWriteData,
        BaseReferences<_$LogbookDatabase, PendingWrite, PendingWriteData>,
      ),
      PendingWriteData,
      PrefetchHooks Function()
    >;

class $LogbookDatabaseManager {
  final _$LogbookDatabase _db;
  $LogbookDatabaseManager(this._db);
  $TripTableManager get trip => $TripTableManager(_db, _db.trip);
  $FishingOperationTableManager get fishingOperation =>
      $FishingOperationTableManager(_db, _db.fishingOperation);
  $CatchItemTableManager get catchItem =>
      $CatchItemTableManager(_db, _db.catchItem);
  $ProtectedSpeciesEventTableManager get protectedSpeciesEvent =>
      $ProtectedSpeciesEventTableManager(_db, _db.protectedSpeciesEvent);
  $TransshipmentTableManager get transshipment =>
      $TransshipmentTableManager(_db, _db.transshipment);
  $TransshipmentItemTableManager get transshipmentItem =>
      $TransshipmentItemTableManager(_db, _db.transshipmentItem);
  $NoteTableManager get note => $NoteTableManager(_db, _db.note);
  $PersonTableManager get person => $PersonTableManager(_db, _db.person);
  $VesselTableManager get vessel => $VesselTableManager(_db, _db.vessel);
  $GearSpecTableManager get gearSpec =>
      $GearSpecTableManager(_db, _db.gearSpec);
  $LedgerTableManager get ledger => $LedgerTableManager(_db, _db.ledger);
  $ChainHeadTableManager get chainHead =>
      $ChainHeadTableManager(_db, _db.chainHead);
  $PendingWriteTableManager get pendingWrite =>
      $PendingWriteTableManager(_db, _db.pendingWrite);
}
