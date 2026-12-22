import 'package:drift/drift.dart';
import 'package:logbook_core/logbook_core.dart';
import 'package:test/test.dart';

const expectedColumns = {
  'trip':
      'id trip_id vessel_id master_id trip_no_in_year logbook_code '
      'logbook_book_no main_gear_code crew_count departure_port '
      'departure_time_ms arrival_port arrival_time_ms main_fishing_grounds '
      'status submitted_at_ms master_signature_sha256',
  'fishing_operation':
      'id trip_id sequence_no gear_code set_time_ms set_lat_e6 set_lon_e6 '
      'set_position_source set_sea_area_code haul_end_time_ms '
      'haul_end_lat_e6 haul_end_lon_e6 haul_end_position_source '
      'haul_end_sea_area_code notes',
  'catch_item':
      'id trip_id operation_id species_code species_name_entered '
      'species_list_version weight_g is_estimate fate',
  'protected_species_event':
      'id trip_id operation_id species_code observed_at_ms lat_e6 lon_e6 '
      'count_est weight_per_ind_g size_est_mm encounter_type condition notes '
      'photo_sha256s',
  'transshipment':
      'id trip_id occurred_at_ms lat_e6 lon_e6 receiver_registration '
      'receiver_license receiver_signature_sha256',
  'transshipment_item': 'id trip_id transshipment_id species_code weight_g',
  'note': 'id trip_id occurred_at_ms lat_e6 lon_e6 text photo_sha256s',
  'person': 'id role full_name date_of_birth address phone',
  'vessel':
      'id registration_number vessel_name flag_country length_overall_mm '
      'engine_power_w owner_id license_number license_expiry main_gear_code '
      'secondary_gear_codes home_port has_gps',
  'gear_spec':
      'id vessel_id gear_code line_length_mm hook_count net_length_mm '
      'net_height_mm mouth_circumference_mm headline_length_mm mesh_size_um '
      'light_power_mw other_spec',
  'ledger':
      'entry_id trip_id seq entity_type entity_id version supersedes_id '
      'is_deleted body prev_hash record_hash',
  'chain_head': 'trip_id key_id seq hash mac',
  'pending_write':
      'id batch_id trip_id change_json meta_json position_slot created_at_ms',
};

final appendOnly = throwsA(
  predicate((e) => '$e'.contains('ledger chỉ được ghi thêm')),
);

void main() {
  late LogbookDatabase db;

  setUp(() => db = LogbookDatabase.memory());
  tearDown(() => db.close());

  Future<void> insertEntry(String id, int seq) => db.customStatement(
        'INSERT INTO ledger VALUES '
        "('$id','t1',$seq,'trip','t1',1,NULL,0,'{}','p','h')",
      );

  test('đúng danh sách bảng và cột', () {
    expect(
      {
        for (final table in db.allTables)
          table.actualTableName: table.$columns.map((c) => c.name).toSet(),
      },
      expectedColumns.map((k, v) => MapEntry(k, v.split(' ').toSet())),
    );
  });

  test('không bảng nào có cột số thực', () {
    for (final table in db.allTables) {
      for (final column in table.$columns) {
        expect(
          column.type,
          anyOf(DriftSqlType.int, DriftSqlType.string),
          reason: '${table.actualTableName}.${column.name}',
        );
      }
    }
  });

  test('sửa và xóa dòng ledger bị trigger chặn', () async {
    await insertEntry('e1', 1);

    await expectLater(
      db.customStatement("UPDATE ledger SET body = 'x' WHERE seq = 1"),
      appendOnly,
    );
    await expectLater(
      db.customStatement('DELETE FROM ledger WHERE seq = 1'),
      appendOnly,
    );
  });

  test('INSERT OR REPLACE không ghi đè được mục đã có', () async {
    await insertEntry('e1', 1);

    for (final (id, seq) in [('e1', 2), ('e2', 1)]) {
      await expectLater(
        db.customStatement(
          'INSERT OR REPLACE INTO ledger VALUES '
          "('$id','t1',$seq,'trip','t1',1,NULL,0,'x','p','h')",
        ),
        appendOnly,
        reason: '$id seq $seq',
      );
    }
  });

  test('hai mục cùng (trip_id, seq) → lỗi UNIQUE', () async {
    await insertEntry('e1', 1);

    await expectLater(
      insertEntry('e2', 1),
      throwsA(predicate((e) => '$e'.contains('UNIQUE'))),
    );
  });
}
