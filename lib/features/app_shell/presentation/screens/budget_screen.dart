import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mezanya/core/constants/app_colors.dart';
import 'package:mezanya/core/services/budget_cycle_service.dart';
import 'package:mezanya/core/widgets/shared_widgets.dart';
import 'package:mezanya/features/budget/domain/entities/allocation_entity.dart';
import 'package:mezanya/features/budget/domain/entities/debt_entity.dart';
import 'package:mezanya/features/budget/domain/entities/linked_wallet_entity.dart';
import 'package:mezanya/features/budget/presentation/cubits/budget_cubit.dart';
import 'package:mezanya/features/budget/presentation/cubits/budget_state.dart';
import 'package:mezanya/features/lent/presentation/cubits/lent_cubit.dart';
import 'package:mezanya/features/lent/presentation/cubits/lent_state.dart';
import 'package:mezanya/features/recurring_transactions/presentation/cubits/recurring_cubit.dart';
import 'package:mezanya/features/transactions/domain/use_cases/get_transactions_in_cycle_use_case.dart';
import 'package:mezanya/features/transactions/presentation/cubits/transaction_cubit.dart';
import 'package:mezanya/features/transactions/presentation/cubits/transaction_state.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  DateTime _referenceDate = DateTime.now();
  bool _incomeExpanded = false;
  bool _autoRecurringRan = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      if (!_autoRecurringRan) {
        _autoRecurringRan = true;
        await context.read<RecurringCubit>().processAutoRecurring(
              DateTime.now(),
            );
      }
      if (!mounted) return;
      _loadCycleTransactions();
    });
  }

  void _loadCycleTransactions() {
    final budgetState = context.read<BudgetCubit>().state;
    if (budgetState is! BudgetLoaded) return;
    context.read<TransactionCubit>().loadTransactionsInCycle(
          GetTransactionsInCycleParams(
            startDay: budgetState.budget.startDay,
            referenceDate: _referenceDate,
          ),
        );
  }

  void _shiftCycle(int delta) {
    setState(() {
      _referenceDate = DateTime(
        _referenceDate.year,
        _referenceDate.month + delta,
        _referenceDate.day,
      );
    });
    _loadCycleTransactions();
  }

  @override
  Widget build(BuildContext context) {
    final cycleSvc = context.read<BudgetCycleService>();

    return Scaffold(
      appBar: AppBar(title: const Text('الميزانية')),
      body: BlocBuilder<BudgetCubit, BudgetState>(
        builder: (context, budgetState) {
          if (budgetState is BudgetLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (budgetState is! BudgetLoaded) {
            return const Center(child: Text('تعذر تحميل الميزانية'));
          }

          final budget = budgetState.budget;
          final cycleStart =
              cycleSvc.cycleStartFor(budget.startDay, _referenceDate);
          final cycleEnd = cycleSvc.cycleEndFor(budget.startDay, cycleStart);
          final dateFmt = DateFormat('d MMM', 'ar');
          final cycleLabel =
              '${dateFmt.format(cycleStart)} — ${dateFmt.format(cycleEnd)}';

          return BlocBuilder<TransactionCubit, TransactionState>(
            builder: (context, txState) {
              final txs =
                  txState is TransactionLoaded ? txState.transactions : [];
              final actualIncome = txs
                  .where((t) => t.type == 'income')
                  .fold<double>(0, (s, t) => s + t.amount);
              final actualExpense = txs
                  .where((t) => t.type == 'expense')
                  .fold<double>(0, (s, t) => s + t.amount);
              final remaining = actualIncome - actualExpense;

              return RefreshIndicator(
                onRefresh: () async {
                  await context.read<BudgetCubit>().loadBudget();
                  if (!context.mounted) return;
                  await context.read<LentCubit>().loadLentRecords();
                  if (!context.mounted) return;
                  _loadCycleTransactions();
                },
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () => _shiftCycle(-1),
                          icon: const Icon(Icons.chevron_right),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                cycleLabel,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: kGreenMuted,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  'الدورة الحالية',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: kGreenDark,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => _shiftCycle(1),
                          icon: const Icon(Icons.chevron_left),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    HeroGradientCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'الباقي من الدخل الشهري',
                            style: TextStyle(color: Colors.white70),
                          ),
                          AmountText(
                            amount: remaining,
                            color: Colors.white,
                            fontSize: 28,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'الدخل: ${actualIncome.toStringAsFixed(2)}  المصروف: ${actualExpense.toStringAsFixed(2)}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const SectionHeader(title: 'الدخل'),
                    AppCard(
                      onTap: () =>
                          setState(() => _incomeExpanded = !_incomeExpanded),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'الدخل الكلي ${budget.totalIncome.toStringAsFixed(2)}',
                                ),
                              ),
                              Icon(
                                _incomeExpanded
                                    ? Icons.expand_less
                                    : Icons.expand_more,
                              ),
                            ],
                          ),
                          if (_incomeExpanded)
                            ...budget.incomeSources.map(
                              (s) => ListTile(
                                title: Text(s.name),
                                trailing: Text(
                                  s.amount.toStringAsFixed(2),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SectionHeader(title: 'المخصصات'),
                    ...budget.allocations.map(
                      (a) => _AllocationCard(allocation: a),
                    ),
                    const SectionHeader(title: 'الحصالات'),
                    ...budget.linkedWallets.map(
                      (j) => _JarBudgetCard(jar: j),
                    ),
                    const SectionHeader(title: 'الديون والأقساط'),
                    ...budget.debts.map((d) => _DebtCard(debt: d)),
                    BlocBuilder<LentCubit, LentState>(
                      builder: (context, lentState) {
                        if (lentState is! LentLoaded) {
                          return const SizedBox.shrink();
                        }
                        return Column(
                          children: lentState.records.map((r) {
                            final tint =
                                r.direction == 'lent' ? kGreenMuted : kAmberMuted;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: AppCard(
                                child: Container(
                                  color: tint.withValues(alpha: 0.5),
                                  padding: const EdgeInsets.all(8),
                                  child: Row(
                                    children: [
                                      Expanded(child: Text(r.personName)),
                                      Text(
                                        r.outstandingAmount.toStringAsFixed(2),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    const SectionHeader(title: 'ملخص الدورة'),
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _SummaryRow(
                            'الدخل الفعلي',
                            actualIncome.toStringAsFixed(2),
                          ),
                          _SummaryRow(
                            'المصروف',
                            actualExpense.toStringAsFixed(2),
                          ),
                          _SummaryRow('المتبقي', remaining.toStringAsFixed(2)),
                          _SummaryRow(
                            'الدخل المخطط',
                            budget.totalIncome.toStringAsFixed(2),
                          ),
                          _SummaryRow(
                            'غير المخصص',
                            budget.unallocatedAmount.toStringAsFixed(2),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _AllocationCard extends StatelessWidget {
  const _AllocationCard({required this.allocation});

  final AllocationEntity allocation;

  @override
  Widget build(BuildContext context) {
    final planned = allocation.funding.fold<double>(
      0,
      (s, f) => s + f.plannedAmount,
    );
    final progress =
        planned > 0 ? (allocation.balance / planned).clamp(0.0, 1.0) : 0.0;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(allocation.name),
            Text(
              '${allocation.balance.toStringAsFixed(0)} / ${planned.toStringAsFixed(0)}',
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                color: kGreen,
                backgroundColor: kBorder,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _JarBudgetCard extends StatelessWidget {
  const _JarBudgetCard({required this.jar});

  final LinkedWalletEntity jar;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AppCard(
        child: Row(
          children: [
            Expanded(child: Text(jar.name)),
            AmountText(amount: jar.balance, fontSize: 16),
          ],
        ),
      ),
    );
  }
}

class _DebtCard extends StatelessWidget {
  const _DebtCard({required this.debt});

  final DebtEntity debt;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(debt.name),
            AmountText(amount: debt.amount, fontSize: 16),
            Text(debt.kind == 'subscription' ? 'اشتراك' : 'قسط'),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
