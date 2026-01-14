import 'package:khata_book/core/db/app_database.dart';
import 'package:khata_book/features/khata/data/khata_repository.dart';
import 'package:khata_book/features/khata/model/khata_entry.dart';
import 'package:sqflite/sqflite.dart';

class KhataRepositorySqlite implements KhataRepository {
  KhataRepositorySqlite(this._db);

  final AppDatabase _db;

  @override
  Future<List<KhataEntry>> listEntries() async {
    final db = await _db.database;
    final rows = await db.query(
      'khata_entries',
      orderBy: 'created_at_ms DESC',
    );
    return rows.map(KhataEntry.fromMap).toList(growable: false);
  }

  @override
  Future<void> addEntry(KhataEntry entry) async {
    final db = await _db.database;
    await db.insert(
      'khata_entries',
      entry.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> deleteEntry(String id) async {
    final db = await _db.database;
    await db.delete('khata_entries', where: 'id = ?', whereArgs: [id]);
  }
}

