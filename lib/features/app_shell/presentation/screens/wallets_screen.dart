import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mezanya/core/constants/app_colors.dart';
import 'package:mezanya/core/services/wallet_reservation_service.dart';
import 'package:mezanya/core/widgets/shared_widgets.dart';
import 'package:mezanya/features/budget/domain/entities/linked_wallet_entity.dart';
import 'package:mezanya/features/budget/presentation/cubits/budget_cubit.dart';
import 'package:mezanya/features/budget/presentation/cubits/budget_state.dart';
import 'package:mezanya/features/wallets/domain/entities/wallet_entity.dart';
import 'package:mezanya/features/wallets/presentation/cubits/wallet_cubit.dart';
import 'package:mezanya/features/wallets/presentation/cubits/wallet_state.dart';

class WalletsScreen extends StatelessWidget {
  const WalletsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المحافظ')),
      body: RefreshIndicator(
        onRefresh: () async {
          await context.read<WalletCubit>().loadWallets();
          if (!context.mounted) return;
          await context.read<BudgetCubit>().loadBudget();
        },
        child: BlocBuilder<BudgetCubit, BudgetState>(
          builder: (context, budgetState) {
            return BlocBuilder<WalletCubit, WalletState>(
              builder: (context, walletState) {
                if (walletState is WalletLoading ||
                    budgetState is BudgetLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                final wallets =
                    walletState is WalletLoaded ? walletState.wallets : [];
                final jars = budgetState is BudgetLoaded
                    ? budgetState.budget.linkedWallets
                    : <LinkedWalletEntity>[];
                final budget =
                    budgetState is BudgetLoaded ? budgetState.budget : null;
                final reservationSvc =
                    context.read<WalletReservationService>();

                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    const SectionHeader(title: 'المحافظ'),
                    if (wallets.isEmpty)
                      const AppCard(child: Text('لا توجد محافظ بعد')),
                    ...wallets.map(
                      (w) => _WalletCard(
                        wallet: w,
                        budget: budget,
                        reservationSvc: reservationSvc,
                        onTap: () => _showWalletSheet(
                          context,
                          w,
                          budget,
                          reservationSvc,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const SectionHeader(title: 'الحصالات'),
                    if (jars.isEmpty)
                      const AppCard(child: Text('لا توجد حصالات بعد')),
                    ...jars.map(
                      (jar) => _JarCard(
                        jar: jar,
                        onTap: () => _showJarSheet(context, jar),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  void _showWalletSheet(
    BuildContext context,
    WalletEntity wallet,
    dynamic budget,
    WalletReservationService reservationSvc,
  ) {
    final physical = budget != null
        ? reservationSvc.physicalReserved(budget, wallet.id)
        : 0.0;
    final available = wallet.balance - physical;
    final virtualLabels = budget != null
        ? reservationSvc.virtualLabels(budget, wallet.id)
        : <String, double>{};
    final allocationLabels = budget != null
        ? reservationSvc.allocationLabels(budget, wallet.id)
        : <String, double>{};

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: kCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(wallet.name, style: Theme.of(ctx).textTheme.titleLarge),
            const SizedBox(height: 12),
            AmountText(amount: wallet.balance, fontSize: 24),
            const SizedBox(height: 8),
            Text('المتاح: ${available.toStringAsFixed(2)} ج.م'),
            if (physical > 0)
              Text(
                'محجوز (حصالات فعلية): ${physical.toStringAsFixed(2)} ج.م',
                style: const TextStyle(color: kRed),
              ),
            if (virtualLabels.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Text('تسميات الحصالات (افتراضية)'),
              ...virtualLabels.entries.map(
                (e) => Text('${e.key}: ${e.value.toStringAsFixed(2)}'),
              ),
            ],
            if (allocationLabels.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Text('تسميات المخصصات (افتراضية)'),
              ...allocationLabels.entries.map(
                (e) => Text('${e.key}: ${e.value.toStringAsFixed(2)}'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showJarSheet(BuildContext context, LinkedWalletEntity jar) {
    final isPhysical = jar.funding.any((f) => f.isPhysical);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: isPhysical ? kAmberMuted : kCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(jar.name, style: Theme.of(ctx).textTheme.titleLarge),
            Text(
              isPhysical ? 'حصالة فعلية' : 'حصالة افتراضية',
              style: TextStyle(color: isPhysical ? kRed : kInkMid),
            ),
            const SizedBox(height: 12),
            AmountText(amount: jar.balance, fontSize: 24),
            if (jar.walletSources.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Text('مصادر التمويل'),
              ...jar.walletSources.map(
                (s) => Text('محفظة ${s.walletId}: ${s.amount.toStringAsFixed(2)}'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _WalletCard extends StatelessWidget {
  const _WalletCard({
    required this.wallet,
    required this.budget,
    required this.reservationSvc,
    required this.onTap,
  });

  final WalletEntity wallet;
  final dynamic budget;
  final WalletReservationService reservationSvc;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final physical = budget != null
        ? reservationSvc.physicalReserved(budget, wallet.id)
        : 0.0;
    final available = wallet.balance - physical;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AppCard(
        onTap: onTap,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(wallet.name),
                  Text(
                    'متاح: ${available.toStringAsFixed(2)} ج.م',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            AmountText(amount: wallet.balance),
          ],
        ),
      ),
    );
  }
}

class _JarCard extends StatelessWidget {
  const _JarCard({required this.jar, required this.onTap});

  final LinkedWalletEntity jar;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isPhysical = jar.funding.any((f) => f.isPhysical);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AppCard(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: isPhysical ? kAmberMuted.withValues(alpha: 0.3) : null,
          ),
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Expanded(child: Text(jar.name)),
              AmountText(amount: jar.balance),
            ],
          ),
        ),
      ),
    );
  }
}
