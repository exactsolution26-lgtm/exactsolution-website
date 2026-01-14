import 'dart:async';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();

  static const _dbName = 'khata_book.db';
  static const _dbVersion = 1;

  Database? _db;

  Future<Database> get database async {
    final existing = _db;
    if (existing != null) return existing;
    final opened = await _open();
    _db = opened;
    return opened;
  }

  Future<Database> _open() async {
    final dir = await getApplicationDocumentsDirectory();
    final dbPath = p.join(dir.path, _dbName);

    return openDatabase(
      dbPath,
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
CREATE TABLE khata_entries (
  id TEXT PRIMARY KEY,
  party_name TEXT NOT NULL,
  amount_cents INTEGER NOT NULL,
  entry_type TEXT NOT NULL,
  note TEXT NOT NULL,
  created_at_ms INTEGER NOT NULL
);
''');

        await db.execute(
          'CREATE INDEX idx_khata_entries_created_at ON khata_entries(created_at_ms);',
        );
      },
    );
  }

  Future<void> close() async {
    final db = _db;
    _db = null;
    if (db != null) {
      await db.close();
    }
  }
}
