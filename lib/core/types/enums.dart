enum TransactionType { moneyIn, moneyOut }

enum PaymentMode { cash, upi, bank }

enum ExpenseCategory { food, travel, online, rent, other }

extension PaymentModeUi on PaymentMode {
  String get label => switch (this) {
        PaymentMode.cash => 'Cash',
        PaymentMode.upi => 'UPI',
        PaymentMode.bank => 'Bank',
      };
}

extension ExpenseCategoryUi on ExpenseCategory {
  String get label => switch (this) {
        ExpenseCategory.food => 'Food',
        ExpenseCategory.travel => 'Travel',
        ExpenseCategory.online => 'Online',
        ExpenseCategory.rent => 'Rent',
        ExpenseCategory.other => 'Other',
      };
}

