import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static const _dbName = 'khata_book.db';
  static const _dbVersion = 1;

  static final AppDatabase instance = AppDatabase._();
  AppDatabase._();

  Database? _db;

  Future<Database> get database async {
    final db = _db;
    if (db != null) return db;
    _db = await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final dbDir = await getDatabasesPath();
    final path = p.join(dbDir, _dbName);

    return openDatabase(
      path,
      version: _dbVersion,
      onConfigure: (db) async {
        // Helps keep data consistent.
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {
        await db.execute('''
CREATE TABLE transactions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  type TEXT NOT NULL,
  amount_paise INTEGER NOT NULL,
  payment_mode TEXT NOT NULL,
  expense_category TEXT NULL,
  note TEXT NULL,
  created_at_ms INTEGER NOT NULL
)
''');
        await db.execute(
          'CREATE INDEX idx_transactions_created_at ON transactions(created_at_ms)',
        );
        await db.execute(
          'CREATE INDEX idx_transactions_type ON transactions(type)',
        );
        await db.execute(
          'CREATE INDEX idx_transactions_expense_category ON transactions(expense_category)',
        );
      },
    );
  }
}

