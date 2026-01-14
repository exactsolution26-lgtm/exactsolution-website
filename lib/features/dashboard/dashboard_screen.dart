import 'package:flutter/material.dart';

import '../../core/types/enums.dart';
import '../../widgets/money_chip.dart';
import '../transactions/add_transaction_screen.dart';
import '../transactions/transaction_repository.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _repo = TransactionRepository();

  late Future<int> _balanceFuture;
  late Future<Map<ExpenseCategory, int>> _categoryFuture;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _balanceFuture = _repo.totalBalancePaise();
    _categoryFuture = _repo.expenseByCategoryPaise();
  }

  Future<void> _openAdd() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    setState(_reload);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            onPressed: _openAdd,
            icon: const Icon(Icons.add),
            tooltip: 'Add entry',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => setState(_reload),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Balance',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Money in minus money out',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                    FutureBuilder<int>(
                      future: _balanceFuture,
                      builder: (context, snapshot) {
                        final amount = snapshot.data ?? 0;
                        return MoneyChip(
                          amountPaise: amount,
                          positiveColor: Theme.of(context).colorScheme.primary,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Expenses by Category',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    FutureBuilder<Map<ExpenseCategory, int>>(
                      future: _categoryFuture,
                      builder: (context, snapshot) {
                        final data = snapshot.data;
                        if (data == null) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: LinearProgressIndicator(minHeight: 3),
                          );
                        }

                        return Column(
                          children: ExpenseCategory.values.map((c) {
                            final amount = data[c] ?? 0;
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                children: [
                                  Expanded(child: Text(c.label)),
                                  MoneyChip(
                                    amountPaise: -amount,
                                  ),
                                ],
                              ),
                            );
                          }).toList(growable: false),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAdd,
        icon: const Icon(Icons.add),
        label: const Text('Add entry'),
      ),
    );
  }
}

