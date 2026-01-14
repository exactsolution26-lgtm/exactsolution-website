import '../../core/types/enums.dart';
import '../../data/local/app_database.dart';
import 'transaction_model.dart';

class TransactionRepository {
  TransactionRepository({AppDatabase? db}) : _db = db ?? AppDatabase.instance;

  final AppDatabase _db;

  Future<int> insert(KhataTransaction tx) async {
    final database = await _db.database;
    return database.insert('transactions', tx.toDb());
  }

  Future<List<KhataTransaction>> listLatest({int limit = 100}) async {
    final database = await _db.database;
    final rows = await database.query(
      'transactions',
      orderBy: 'created_at_ms DESC',
      limit: limit,
    );
    return rows.map(KhataTransaction.fromDb).toList(growable: false);
  }

  Future<int> totalBalancePaise() async {
    final database = await _db.database;
    final inSum = Sqflite.firstIntValue(
          await database.rawQuery(
            'SELECT COALESCE(SUM(amount_paise), 0) AS s FROM transactions WHERE type = ?',
            [TransactionType.moneyIn.name],
          ),
        ) ??
        0;
    final outSum = Sqflite.firstIntValue(
          await database.rawQuery(
            'SELECT COALESCE(SUM(amount_paise), 0) AS s FROM transactions WHERE type = ?',
            [TransactionType.moneyOut.name],
          ),
        ) ??
        0;
    return inSum - outSum;
  }

  Future<Map<ExpenseCategory, int>> expenseByCategoryPaise() async {
    final database = await _db.database;
    final rows = await database.rawQuery('''
SELECT expense_category, COALESCE(SUM(amount_paise), 0) AS total
FROM transactions
WHERE type = ? AND expense_category IS NOT NULL
GROUP BY expense_category
''', [TransactionType.moneyOut.name]);

    final result = <ExpenseCategory, int>{};
    for (final r in rows) {
      final categoryName = r['expense_category'] as String;
      final total = (r['total'] as int?) ?? 0;
      result[ExpenseCategory.values.byName(categoryName)] = total;
    }

    // Ensure missing categories show as zero.
    for (final c in ExpenseCategory.values) {
      result.putIfAbsent(c, () => 0);
    }

    return result;
  }
}

