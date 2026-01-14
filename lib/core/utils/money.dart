import 'package:intl/intl.dart';

class Money {
  Money._();

  static final _fmt = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  static String formatCents(int cents) {
    return _fmt.format(cents / 100.0);
  }

  static int parseToCents(String input) {
    // Accepts: "100", "100.5", "100.50"
    final normalized = input.trim().replaceAll(',', '');
    if (normalized.isEmpty) return 0;

    final value = double.tryParse(normalized);
    if (value == null) return 0;

    return (value * 100).round();
  }
}
