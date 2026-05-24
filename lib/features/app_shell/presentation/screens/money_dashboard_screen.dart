import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mezanya/core/constants/app_colors.dart';
import 'package:mezanya/core/services/transaction_display_service.dart';
import 'package:mezanya/core/widgets/shared_widgets.dart';
import 'package:mezanya/features/app_shell/presentation/screens/placeholder_screens.dart';
import 'package:mezanya/features/budget/presentation/cubits/budget_cubit.dart';
import 'package:mezanya/features/budget/presentation/cubits/budget_state.dart';
import 'package:mezanya/features/categories/domain/entities/category_entity.dart';
import 'package:mezanya/features/categories/presentation/cubits/category_cubit.dart';
import 'package:mezanya/features/categories/presentation/cubits/category_state.dart';
import 'package:mezanya/features/transactions/domain/use_cases/get_transactions_in_cycle_use_case.dart';
import 'package:mezanya/features/transactions/presentation/cubits/transaction_cubit.dart';
import 'package:mezanya/features/transactions/presentation/cubits/transaction_state.dart';
import 'package:mezanya/features/wallets/presentation/cubits/wallet_cubit.dart';
import 'package:mezanya/features/wallets/presentation/cubits/wallet_state.dart';

class MoneyDashboardScreen extends StatefulWidget {
  const MoneyDashboardScreen({super.key});

  @override
  State<MoneyDashboardScreen> createState() => _MoneyDashboardScreenState();
}

class _MoneyDashboardScreenState extends State<MoneyDashboardScreen> {
  DateTime _selectedMonth = DateTime.now();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    final budgetState = context.read<BudgetCubit>().state;
    final startDay =
        budgetState is BudgetLoaded ? budgetState.budget.startDay : 1;
    context.read<TransactionCubit>().loadTransactionsInCycle(
          GetTransactionsInCycleParams(
            startDay: startDay,
            referenceDate: _selectedMonth,
          ),
        );
  }

  void _changeMonth(int delta) {
    setState(() {
      _selectedMonth = DateTime(
        _selectedMonth.year,
        _selectedMonth.month + delta,
        1,
      );
    });
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الفلوس')),
      body: RefreshIndicator(
        onRefresh: () async {
          await context.read<WalletCubit>().loadWallets();
          if (!context.mounted) return;
          await context.read<BudgetCubit>().loadBudget();
          if (!context.mounted) return;
          _loadData();
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _MonthSelector(
              month: _selectedMonth,
              onPrev: () => _changeMonth(-1),
              onNext: () => _changeMonth(1),
            ),
            const SizedBox(height: 16),
            BlocBuilder<WalletCubit, WalletState>(
              builder: (context, walletState) {
                return BlocBuilder<TransactionCubit, TransactionState>(
                  builder: (context, txState) {
                    final totalBalance = walletState is WalletLoaded
                        ? walletState.wallets.fold<double>(
                            0,
                            (sum, w) => sum + w.balance,
                          )
                        : 0.0;
                    final txs =
                        txState is TransactionLoaded ? txState.transactions : [];
                    final income = txs
                        .where((t) => t.type == 'income')
                        .fold<double>(0, (s, t) => s + t.amount);
                    final expense = txs
                        .where((t) => t.type == 'expense')
                        .fold<double>(0, (s, t) => s + t.amount);
                    final saving = income - expense;
                    final savingRate =
                        income > 0 ? (saving / income).clamp(0.0, 1.0) : 0.0;

                    return Column(
                      children: [
                        HeroGradientCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'إجمالي الرصيد',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: Colors.white70),
                              ),
                              AmountText(
                                amount: totalBalance,
                                color: Colors.white,
                                fontSize: 28,
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  _HeroStat(
                                    label: 'التوفير',
                                    amount: saving,
                                    color: Colors.white,
                                  ),
                                  _HeroStat(
                                    label: 'المصروف',
                                    amount: expense,
                                    color: Colors.white70,
                                  ),
                                  _HeroStat(
                                    label: 'الدخل',
                                    amount: income,
                                    color: Colors.white70,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'نسبة التوفير ${(savingRate * 100).toStringAsFixed(0)}%',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  value: savingRate,
                                  minHeight: 8,
                                  backgroundColor: Colors.white24,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: AppCard(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'متوسط المصروف',
                                      style:
                                          Theme.of(context).textTheme.bodyMedium,
                                    ),
                                    AmountText(
                                      amount: txs.isEmpty
                                          ? 0
                                          : expense / txs.length,
                                      fontSize: 16,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: AppCard(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'عدد المعاملات',
                                      style:
                                          Theme.of(context).textTheme.bodyMedium,
                                    ),
                                    Text(
                                      '${txs.length}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 16),
            SectionHeader(
              title: 'آخر المعاملات',
              trailing: TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const TransactionsListScreen(),
                    ),
                  );
                },
                child: const Text('المزيد'),
              ),
            ),
            BlocBuilder<TransactionCubit, TransactionState>(
              builder: (context, state) {
                if (state is TransactionLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is! TransactionLoaded || state.transactions.isEmpty) {
                  return const AppCard(
                    child: Text('لا توجد معاملات في هذه الدورة'),
                  );
                }
                final categories = context.read<CategoryCubit>().state;
                final categoryList = categories is CategoryLoaded
                    ? categories.categories
                    : <CategoryEntity>[];
                final displaySvc = context.read<TransactionDisplayService>();

                return Column(
                  children: state.transactions.take(5).map((tx) {
                    final name = displaySvc.displayName(tx, categoryList);
                    final isExpense = tx.type == 'expense';
                    return AppCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(name),
                                if (displaySvc.subtitle(tx) != null)
                                  Text(
                                    displaySvc.subtitle(tx)!,
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                              ],
                            ),
                          ),
                          AmountText(
                            amount: tx.amount,
                            color: isExpense ? kAmber : kGreen,
                            prefix: isExpense ? '-' : '+',
                            fontSize: 14,
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 16),
            SectionHeader(
              title: 'الرسم البياني',
              trailing: TextButton(
                onPressed: () {},
                child: const Text('المزيد'),
              ),
            ),
            AppCard(
              child: SizedBox(
                height: 120,
                child: Center(
                  child: Text(
                    'مخطط المصروفات — قريباً',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MonthSelector extends StatelessWidget {
  const _MonthSelector({
    required this.month,
    required this.onPrev,
    required this.onNext,
  });

  final DateTime month;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final label = DateFormat.yMMMM('ar').format(month);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(onPressed: onPrev, icon: const Icon(Icons.chevron_right)),
        Text(label, style: Theme.of(context).textTheme.titleMedium),
        IconButton(onPressed: onNext, icon: const Icon(Icons.chevron_left)),
      ],
    );
  }
}

class _HeroStat extends StatelessWidget {
  const _HeroStat({
    required this.label,
    required this.amount,
    required this.color,
  });

  final String label;
  final double amount;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: color, fontSize: 12)),
          AmountText(amount: amount, color: color, fontSize: 14, suffix: ''),
        ],
      ),
    );
  }
}
