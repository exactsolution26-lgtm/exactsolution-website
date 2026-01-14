import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:khata_book/core/utils/money.dart';
import 'package:khata_book/features/khata/model/khata_entry.dart';
import 'package:khata_book/features/khata/state/khata_providers.dart';
import 'package:uuid/uuid.dart';

class KhataHomePage extends ConsumerWidget {
  const KhataHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entriesAsync = ref.watch(khataEntriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Khata Book'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: () => ref.read(khataEntriesProvider.notifier).refresh(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddEntrySheet(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Add Entry'),
      ),
      body: entriesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => _ErrorState(message: e.toString()),
        data: (entries) {
          final totals = _computeTotals(entries);

          return RefreshIndicator(
            onRefresh: () => ref.read(khataEntriesProvider.notifier).refresh(),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              children: [
                _TotalsCard(
                  youWillGetCents: totals.youWillGetCents,
                  youWillGiveCents: totals.youWillGiveCents,
                ),
                const SizedBox(height: 12),
                if (entries.isEmpty)
                  const _EmptyState()
                else
                  ...entries.map((e) => _EntryTile(
                        entry: e,
                        onDelete: () =>
                            ref.read(khataEntriesProvider.notifier).remove(e.id),
                      )),
              ],
            ),
          );
        },
      ),
    );
  }

  Totals _computeTotals(List<KhataEntry> entries) {
    var youWillGet = 0;
    var youWillGive = 0;

    for (final e in entries) {
      switch (e.type) {
        case KhataEntryType.youGot:
          youWillGet += e.amountCents;
        case KhataEntryType.youGave:
          youWillGive += e.amountCents;
      }
    }

    return Totals(youWillGetCents: youWillGet, youWillGiveCents: youWillGive);
  }

  Future<void> _showAddEntrySheet(BuildContext context, WidgetRef ref) async {
    final created = await showModalBottomSheet<KhataEntry>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => const _AddEntrySheet(),
    );

    if (created != null && context.mounted) {
      await ref.read(khataEntriesProvider.notifier).add(created);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Entry added')),
        );
      }
    }
  }
}

class Totals {
  const Totals({required this.youWillGetCents, required this.youWillGiveCents});

  final int youWillGetCents;
  final int youWillGiveCents;
}

class _TotalsCard extends StatelessWidget {
  const _TotalsCard({
    required this.youWillGetCents,
    required this.youWillGiveCents,
  });

  final int youWillGetCents;
  final int youWillGiveCents;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: _TotalPill(
                title: 'You will get',
                value: Money.formatCents(youWillGetCents),
                color: scheme.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _TotalPill(
                title: 'You will give',
                value: Money.formatCents(youWillGiveCents),
                color: scheme.error,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TotalPill extends StatelessWidget {
  const _TotalPill({
    required this.title,
    required this.value,
    required this.color,
  });

  final String title;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EntryTile extends StatelessWidget {
  const _EntryTile({required this.entry, required this.onDelete});

  final KhataEntry entry;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final date = DateFormat('d MMM, h:mm a')
        .format(DateTime.fromMillisecondsSinceEpoch(entry.createdAtMs));
    final isGot = entry.type == KhataEntryType.youGot;

    final scheme = Theme.of(context).colorScheme;
    final color = isGot ? scheme.primary : scheme.error;
    final badge = isGot ? 'YOU GOT' : 'YOU GAVE';

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          title: Text(
            entry.partyName,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _Badge(text: badge, color: color),
                    Text(date, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
                if (entry.note.trim().isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(entry.note),
                ],
              ],
            ),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                Money.formatCents(entry.amountCents),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: color,
                    ),
              ),
              const SizedBox(height: 8),
              IconButton(
                tooltip: 'Delete',
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Text(
          text,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                letterSpacing: 0.6,
                fontWeight: FontWeight.w800,
                color: color,
              ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const Icon(Icons.receipt_long, size: 40),
            const SizedBox(height: 10),
            Text(
              'No entries yet',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Tap “Add Entry” to record what you gave or got.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          message,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class _AddEntrySheet extends StatefulWidget {
  const _AddEntrySheet();

  @override
  State<_AddEntrySheet> createState() => _AddEntrySheetState();
}

class _AddEntrySheetState extends State<_AddEntrySheet> {
  final _partyCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  KhataEntryType _type = KhataEntryType.youGot;

  @override
  void dispose() {
    _partyCtrl.dispose();
    _amountCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets;

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 8,
        bottom: 16 + viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(
                'Add entry',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SegmentedButton<KhataEntryType>(
            segments: const [
              ButtonSegment(
                value: KhataEntryType.youGot,
                label: Text('You got'),
                icon: Icon(Icons.call_received),
              ),
              ButtonSegment(
                value: KhataEntryType.youGave,
                label: Text('You gave'),
                icon: Icon(Icons.call_made),
              ),
            ],
            selected: {_type},
            onSelectionChanged: (s) => setState(() => _type = s.first),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _partyCtrl,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Party name',
              hintText: 'e.g. Ramesh',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amountCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Amount',
              hintText: 'e.g. 250.00',
              prefixText: '₹ ',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _noteCtrl,
            decoration: const InputDecoration(
              labelText: 'Note (optional)',
              hintText: 'e.g. Milk payment',
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: _save,
                  child: const Text('Save'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  void _save() {
    final party = _partyCtrl.text.trim();
    final cents = Money.parseToCents(_amountCtrl.text);
    final note = _noteCtrl.text.trim();

    if (party.isEmpty) {
      _toast('Please enter a party name');
      return;
    }
    if (cents <= 0) {
      _toast('Please enter a valid amount');
      return;
    }

    final entry = KhataEntry(
      id: const Uuid().v4(),
      partyName: party,
      amountCents: cents,
      type: _type,
      note: note,
      createdAtMs: DateTime.now().millisecondsSinceEpoch,
    );

    Navigator.of(context).pop(entry);
  }

  void _toast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}
