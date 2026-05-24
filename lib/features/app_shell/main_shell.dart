import 'package:flutter/material.dart';
import 'package:mezanya/core/constants/app_colors.dart';
import 'package:mezanya/features/app_shell/presentation/screens/add_transaction_screen.dart';
import 'package:mezanya/features/app_shell/presentation/screens/budget_screen.dart';
import 'package:mezanya/features/app_shell/presentation/screens/money_dashboard_screen.dart';
import 'package:mezanya/features/app_shell/presentation/screens/more_screen.dart';
import 'package:mezanya/features/app_shell/presentation/screens/wallets_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  static const _tabs = [
    MoneyDashboardScreen(),
    WalletsScreen(),
    SizedBox.shrink(),
    BudgetScreen(),
    MoreScreen(),
  ];

  void _onTabSelected(int index) {
    if (index == 2) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          fullscreenDialog: true,
          builder: (_) => const AddTransactionScreen(),
        ),
      );
      return;
    }
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex == 2 ? 0 : _currentIndex,
        children: _tabs,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex == 2 ? 0 : _currentIndex,
        backgroundColor: kCard,
        indicatorColor: kGreenMuted,
        onDestinationSelected: _onTabSelected,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.account_balance_wallet_outlined),
            selectedIcon: Icon(Icons.account_balance_wallet),
            label: 'الفلوس',
          ),
          NavigationDestination(
            icon: Icon(Icons.wallet_outlined),
            selectedIcon: Icon(Icons.wallet),
            label: 'المحافظ',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle, size: 32, color: kGreen),
            selectedIcon: Icon(Icons.add_circle, size: 32, color: kGreen),
            label: 'إضافة',
          ),
          NavigationDestination(
            icon: Icon(Icons.pie_chart_outline),
            selectedIcon: Icon(Icons.pie_chart),
            label: 'الميزانية',
          ),
          NavigationDestination(
            icon: Icon(Icons.more_horiz),
            selectedIcon: Icon(Icons.more_horiz),
            label: 'المزيد',
          ),
        ],
      ),
    );
  }
}
