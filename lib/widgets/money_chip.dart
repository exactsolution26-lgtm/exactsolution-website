import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MoneyChip extends StatelessWidget {
  const MoneyChip({
    super.key,
    required this.amountPaise,
    this.positiveColor,
    this.negativeColor,
  });

  final int amountPaise;
  final Color? positiveColor;
  final Color? negativeColor;

  @override
  Widget build(BuildContext context) {
    final isNegative = amountPaise < 0;
    final color = isNegative
        ? (negativeColor ?? const Color(0xFFDC2626))
        : (positiveColor ?? const Color(0xFF16A34A));

    final amount = amountPaise / 100.0;
    final formatted = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 2,
    ).format(amount.abs());

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.20)),
      ),
      child: Text(
        isNegative ? '- $formatted' : formatted,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(color: color),
      ),
    );
  }
}

