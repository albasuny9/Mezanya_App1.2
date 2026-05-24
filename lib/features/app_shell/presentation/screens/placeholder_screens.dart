import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mezanya/core/constants/app_colors.dart';
import 'package:mezanya/core/services/transaction_display_service.dart';
import 'package:mezanya/core/widgets/shared_widgets.dart';
import 'package:mezanya/features/categories/domain/entities/category_entity.dart';
import 'package:mezanya/features/categories/presentation/cubits/category_cubit.dart';
import 'package:mezanya/features/categories/presentation/cubits/category_state.dart';
import 'package:mezanya/features/goals/presentation/cubits/goal_cubit.dart';
import 'package:mezanya/features/goals/presentation/cubits/goal_state.dart';
import 'package:mezanya/features/lent/presentation/cubits/lent_cubit.dart';
import 'package:mezanya/features/lent/presentation/cubits/lent_state.dart';
import 'package:mezanya/features/notifications/presentation/cubits/notification_cubit.dart';
import 'package:mezanya/features/notifications/presentation/cubits/notification_state.dart';
import 'package:mezanya/features/recurring_transactions/presentation/cubits/recurring_cubit.dart';
import 'package:mezanya/features/recurring_transactions/domain/entities/recurring_transaction_entity.dart';
import 'package:mezanya/features/recurring_transactions/presentation/cubits/recurring_state.dart';
import 'package:mezanya/features/transactions/presentation/cubits/transaction_cubit.dart';
import 'package:mezanya/features/transactions/presentation/cubits/transaction_state.dart';

class TransactionsListScreen extends StatelessWidget {
  const TransactionsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('السجلات')),
      body: BlocBuilder<TransactionCubit, TransactionState>(
        builder: (context, state) {
          if (state is TransactionLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is! TransactionLoaded) {
            return const Center(child: Text('لا توجد معاملات'));
          }
          final categories = context.read<CategoryCubit>().state;
          final categoryList = categories is CategoryLoaded
              ? categories.categories
              : <CategoryEntity>[];
          final displaySvc = context.read<TransactionDisplayService>();

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.transactions.length,
            itemBuilder: (context, index) {
              final tx = state.transactions[index];
              final name = displaySvc.displayName(tx, categoryList);
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppCard(
                  child: Row(
                    children: [
                      Expanded(child: Text(name)),
                      AmountText(
                        amount: tx.amount,
                        color: tx.type == 'expense' ? kAmber : kGreen,
                        prefix: tx.type == 'expense' ? '-' : '+',
                        fontSize: 14,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الفئات')),
      body: BlocBuilder<CategoryCubit, CategoryState>(
        builder: (context, state) {
          if (state is CategoryLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is! CategoryLoaded) {
            return const Center(child: Text('لا توجد فئات'));
          }
          return ListView.builder(
            itemCount: state.categories.length,
            itemBuilder: (context, index) {
              final c = state.categories[index];
              return ListTile(
                title: Text(c.name),
                subtitle: Text(c.scope == 'income' ? 'دخل' : 'مصروف'),
                leading: CircleAvatar(
                  backgroundColor: kGreenMuted,
                  child: Text(c.icon.isNotEmpty ? c.icon[0] : '?'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الأهداف')),
      body: BlocBuilder<GoalCubit, GoalState>(
        builder: (context, state) {
          if (state is GoalLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is! GoalLoaded || state.goals.isEmpty) {
            return const Center(child: Text('لا توجد أهداف بعد'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.goals.length,
            itemBuilder: (context, index) {
              final g = state.goals[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(g.name),
                      AmountText(amount: g.targetAmount),
                      Text(
                        'حتى ${g.endDate.day}/${g.endDate.month}/${g.endDate.year}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class RecurringScreen extends StatelessWidget {
  const RecurringScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('العمليات المتكررة'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'اشتراكاتي'),
              Tab(text: 'المصروف'),
              Tab(text: 'الدخل'),
            ],
          ),
        ),
        body: BlocBuilder<RecurringCubit, RecurringState>(
          builder: (context, state) {
            if (state is RecurringLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is! RecurringLoaded) {
              return const Center(child: Text('لا توجد عمليات متكررة'));
            }

            return TabBarView(
              children: [
                _RecurringList(
                  items: state.items
                      .where((r) => r.expensePlanKind == 'subscription')
                      .toList(),
                ),
                _RecurringList(
                  items: state.items
                      .where(
                        (r) =>
                            r.type == 'expense' &&
                            r.expensePlanKind != 'subscription',
                      )
                      .toList(),
                ),
                _RecurringList(
                  items: state.items.where((r) => r.type == 'income').toList(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _RecurringList extends StatelessWidget {
  const _RecurringList({required this.items});

  final List<RecurringTransactionEntity> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Center(child: Text('لا توجد عناصر'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final r = items[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: AppCard(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.name),
                      Text(
                        r.executionType,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                AmountText(amount: r.amount, fontSize: 14),
              ],
            ),
          ),
        );
      },
    );
  }
}

class DebtsLentScreen extends StatelessWidget {
  const DebtsLentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الديون والاشتراكات'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'اشتراكات'),
              Tab(text: 'ديون وأقساط'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            BlocBuilder<RecurringCubit, RecurringState>(
              builder: (context, state) {
                if (state is! RecurringLoaded) {
                  return const Center(child: Text('لا توجد اشتراكات'));
                }
                final subs = state.items
                    .where((r) => r.expensePlanKind == 'subscription')
                    .toList();
                return _RecurringList(items: subs);
              },
            ),
            BlocBuilder<LentCubit, LentState>(
              builder: (context, state) {
                if (state is LentLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is! LentLoaded || state.records.isEmpty) {
                  return const Center(child: Text('لا توجد سجلات سلف'));
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: state.records.length,
                  itemBuilder: (context, index) {
                    final r = state.records[index];
                    final tint =
                        r.direction == 'lent' ? kGreenMuted : kAmberMuted;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: AppCard(
                        child: Container(
                          color: tint.withValues(alpha: 0.4),
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(r.personName),
                              Text(
                                r.direction == 'lent'
                                    ? 'ديون لي'
                                    : 'ديون عليّا',
                              ),
                              AmountText(amount: r.outstandingAmount),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإشعارات')),
      body: BlocBuilder<NotificationCubit, NotificationState>(
        builder: (context, state) {
          if (state is NotificationLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is! NotificationLoaded || state.notifications.isEmpty) {
            return const PlaceholderScreen(
              title: 'الإشعارات',
              subtitle: 'لا توجد إشعارات',
            );
          }
          return ListView.builder(
            itemCount: state.notifications.length,
            itemBuilder: (context, index) {
              final n = state.notifications[index];
              return ListTile(
                title: Text(n.type),
                subtitle: Text(n.scheduledFor.toString()),
                trailing: n.isDismissed
                    ? const Icon(Icons.check, color: kInkLight)
                    : null,
                onTap: () =>
                    context.read<NotificationCubit>().dismiss(n.id),
              );
            },
          );
        },
      ),
    );
  }
}

class BudgetSetupPlaceholderScreen extends StatelessWidget {
  const BudgetSetupPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      title: 'إعداد الميزانية',
      subtitle: 'شاشة إعداد الميزانية الكاملة — قريباً',
    );
  }
}
