import '../../core/types/enums.dart';

class KhataTransaction {
  const KhataTransaction({
    this.id,
    required this.type,
    required this.amountPaise,
    required this.paymentMode,
    this.expenseCategory,
    this.note,
    required this.createdAt,
  });

  final int? id;
  final TransactionType type;

  /// Stored as integer paise to avoid floating-point issues.
  final int amountPaise;

  final PaymentMode paymentMode;

  /// Only applicable when type == moneyOut.
  final ExpenseCategory? expenseCategory;

  final String? note;
  final DateTime createdAt;

  Map<String, Object?> toDb() => <String, Object?>{
        'id': id,
        'type': type.name,
        'amount_paise': amountPaise,
        'payment_mode': paymentMode.name,
        'expense_category': expenseCategory?.name,
        'note': note,
        'created_at_ms': createdAt.millisecondsSinceEpoch,
      };

  static KhataTransaction fromDb(Map<String, Object?> row) {
    return KhataTransaction(
      id: row['id'] as int?,
      type: TransactionType.values.byName(row['type'] as String),
      amountPaise: row['amount_paise'] as int,
      paymentMode: PaymentMode.values.byName(row['payment_mode'] as String),
      expenseCategory: (row['expense_category'] as String?) == null
          ? null
          : ExpenseCategory.values.byName(row['expense_category'] as String),
      note: row['note'] as String?,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row['created_at_ms'] as int),
    );
  }
}

