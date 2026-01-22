import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';

const _cardBorderRadius = BorderRadius.all(Radius.circular(16));

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appName),
        actions: [
          IconButton(
            tooltip: AppStrings.search,
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
          IconButton(
            tooltip: AppStrings.settings,
            onPressed: () {},
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.addEntryFab),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.welcomeTitle,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                AppStrings.welcomeSubtitle,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              const _SummarySection(),
              const SizedBox(height: 24),
              const _QuickActionsSection(),
              const SizedBox(height: 24),
              const _RecentEntriesSection(),
              const SizedBox(height: 20),
              Text(
                AppStrings.offlineNote,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _SummaryAccent { positive, negative, neutral }

class _SummarySection extends StatelessWidget {
  const _SummarySection();

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.summaryTitle,
          style: titleStyle,
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final cardWidth = (constraints.maxWidth - 12) / 2;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _SummaryCard(
                  width: cardWidth,
                  title: AppStrings.totalReceivable,
                  amount: AppStrings.amountZero,
                  icon: Icons.trending_up,
                  accent: _SummaryAccent.positive,
                ),
                _SummaryCard(
                  width: cardWidth,
                  title: AppStrings.totalPayable,
                  amount: AppStrings.amountZero,
                  icon: Icons.trending_down,
                  accent: _SummaryAccent.negative,
                ),
                _SummaryCard(
                  width: cardWidth,
                  title: AppStrings.netBalance,
                  amount: AppStrings.amountZero,
                  icon: Icons.account_balance_wallet,
                  accent: _SummaryAccent.neutral,
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.width,
    required this.title,
    required this.amount,
    required this.icon,
    required this.accent,
  });

  final double width;
  final String title;
  final String amount;
  final IconData icon;
  final _SummaryAccent accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accentColor = switch (accent) {
      _SummaryAccent.positive => colorScheme.primary,
      _SummaryAccent.negative => colorScheme.error,
      _SummaryAccent.neutral => colorScheme.secondary,
    };

    return SizedBox(
      width: width,
      child: Card(
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: _cardBorderRadius,
        ),
        color: accentColor.withOpacity(0.08),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(
                    icon,
                    size: 20,
                    color: accentColor,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                amount,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: accentColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                AppStrings.totalAllTime,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionsSection extends StatelessWidget {
  const _QuickActionsSection();

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.quickActions,
          style: titleStyle,
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final cardWidth = (constraints.maxWidth - 12) / 2;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _ActionCard(
                  width: cardWidth,
                  icon: Icons.person_add_alt,
                  title: AppStrings.addParty,
                  subtitle: AppStrings.addPartyHint,
                  onTap: () {},
                ),
                _ActionCard(
                  width: cardWidth,
                  icon: Icons.note_add,
                  title: AppStrings.addEntry,
                  subtitle: AppStrings.addEntryHint,
                  onTap: () {},
                ),
                _ActionCard(
                  width: cardWidth,
                  icon: Icons.insights,
                  title: AppStrings.viewReports,
                  subtitle: AppStrings.viewReportsHint,
                  onTap: () {},
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.width,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final double width;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SizedBox(
      width: width,
      child: Card(
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: _cardBorderRadius,
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: _cardBorderRadius,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  icon,
                  color: colorScheme.primary,
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RecentEntriesSection extends StatelessWidget {
  const _RecentEntriesSection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.recentEntries,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          shape: const RoundedRectangleBorder(
            borderRadius: _cardBorderRadius,
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: _EmptyState(
              title: AppStrings.noEntriesTitle,
              subtitle: AppStrings.noEntriesSubtitle,
              icon: Icons.receipt_long,
            ),
          ),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      children: [
        Icon(
          icon,
          size: 44,
          color: colorScheme.primary,
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

