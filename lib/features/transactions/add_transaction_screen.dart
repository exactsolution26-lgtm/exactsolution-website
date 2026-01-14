import 'package:flutter/material.dart';

import '../../core/types/enums.dart';
import 'transaction_model.dart';
import 'transaction_repository.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _repo = TransactionRepository();

  final _amountController = TextEditingController();
  final _noteController = TextEditingController();

  TransactionType _type = TransactionType.moneyOut;
  PaymentMode _mode = PaymentMode.cash;
  ExpenseCategory _category = ExpenseCategory.other;

  bool _saving = false;

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  int? _parseAmountPaise(String input) {
    final cleaned = input.trim().replaceAll(',', '');
    if (cleaned.isEmpty) return null;
    final value = double.tryParse(cleaned);
    if (value == null || value <= 0) return null;
    return (value * 100).round();
  }

  Future<void> _save() async {
    final amountPaise = _parseAmountPaise(_amountController.text);
    if (amountPaise == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid amount (e.g. 120 or 120.50)')),
      );
      return;
    }

    setState(() => _saving = true);
    try {
      final tx = KhataTransaction(
        type: _type,
        amountPaise: amountPaise,
        paymentMode: _mode,
        expenseCategory: _type == TransactionType.moneyOut ? _category : null,
        note: _noteController.text.trim().isEmpty
            ? null
            : _noteController.text.trim(),
        createdAt: DateTime.now(),
      );
      await _repo.insert(tx);
      if (!mounted) return;
      Navigator.of(context).pop();
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Entry')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SegmentedButton<TransactionType>(
            segments: const [
              ButtonSegment(
                value: TransactionType.moneyOut,
                label: Text('Money OUT'),
                icon: Icon(Icons.arrow_upward),
              ),
              ButtonSegment(
                value: TransactionType.moneyIn,
                label: Text('Money IN'),
                icon: Icon(Icons.arrow_downward),
              ),
            ],
            selected: {_type},
            onSelectionChanged: (s) => setState(() => _type = s.first),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Amount',
              prefixText: '₹ ',
              hintText: '0.00',
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<PaymentMode>(
            value: _mode,
            items: PaymentMode.values
                .map(
                  (m) => DropdownMenuItem(value: m, child: Text(m.label)),
                )
                .toList(growable: false),
            onChanged: (v) => setState(() => _mode = v ?? _mode),
            decoration: const InputDecoration(labelText: 'Payment mode'),
          ),
          const SizedBox(height: 12),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: _type == TransactionType.moneyOut
                ? DropdownButtonFormField<ExpenseCategory>(
                    key: const ValueKey('category'),
                    value: _category,
                    items: ExpenseCategory.values
                        .map(
                          (c) =>
                              DropdownMenuItem(value: c, child: Text(c.label)),
                        )
                        .toList(growable: false),
                    onChanged: (v) => setState(() => _category = v ?? _category),
                    decoration:
                        const InputDecoration(labelText: 'Expense category'),
                  )
                : const SizedBox.shrink(key: ValueKey('no-category')),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _noteController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Note (optional)',
              hintText: 'e.g. lunch, taxi, rent...',
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(_saving ? 'Saving...' : 'Save'),
          ),
        ],
      ),
    );
  }
}

