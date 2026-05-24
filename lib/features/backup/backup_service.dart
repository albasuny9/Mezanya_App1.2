import 'dart:convert';

import 'package:mezanya/core/constants/storage_keys.dart';
import 'package:mezanya/features/budget/data/models/budget_setup_model.dart';
import 'package:mezanya/features/categories/data/models/category_model.dart';
import 'package:mezanya/features/goals/data/models/goal_model.dart';
import 'package:mezanya/features/lent/data/models/lent_record_model.dart';
import 'package:mezanya/features/notifications/data/models/app_notification_model.dart';
import 'package:mezanya/features/recurring_transactions/data/models/recurring_transaction_model.dart';
import 'package:mezanya/features/transactions/data/models/transaction_model.dart';
import 'package:mezanya/features/wallets/data/models/wallet_model.dart';
import 'package:mezanya/features/wallets/data/models/wallet_transfer_model.dart';
import 'package:mezanya/features/budget/domain/repositories/budget_repository.dart';
import 'package:mezanya/features/categories/domain/repositories/category_repository.dart';
import 'package:mezanya/features/goals/domain/repositories/goal_repository.dart';
import 'package:mezanya/features/lent/domain/repositories/lent_repository.dart';
import 'package:mezanya/features/notifications/domain/repositories/notification_repository.dart';
import 'package:mezanya/features/recurring_transactions/domain/repositories/recurring_repository.dart';
import 'package:mezanya/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mezanya/features/wallets/domain/repositories/wallet_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BackupService {
  BackupService({
    required WalletRepository walletRepository,
    required BudgetRepository budgetRepository,
    required TransactionRepository transactionRepository,
    required CategoryRepository categoryRepository,
    required RecurringRepository recurringRepository,
    required GoalRepository goalRepository,
    required LentRepository lentRepository,
    required NotificationRepository notificationRepository,
    required SharedPreferences prefs,
  })  : _walletRepository = walletRepository,
        _budgetRepository = budgetRepository,
        _transactionRepository = transactionRepository,
        _categoryRepository = categoryRepository,
        _recurringRepository = recurringRepository,
        _goalRepository = goalRepository,
        _lentRepository = lentRepository,
        _notificationRepository = notificationRepository,
        _prefs = prefs;

  final WalletRepository _walletRepository;
  final BudgetRepository _budgetRepository;
  final TransactionRepository _transactionRepository;
  final CategoryRepository _categoryRepository;
  final RecurringRepository _recurringRepository;
  final GoalRepository _goalRepository;
  final LentRepository _lentRepository;
  final NotificationRepository _notificationRepository;
  final SharedPreferences _prefs;

  Future<String> exportJson() async {
    final payload = {
      'version': 2,
      'exportedAt': DateTime.now().toIso8601String(),
      StorageKeys.wallets: (await _walletRepository.getWallets())
          .map((w) => WalletModel.fromEntity(w).toJson())
          .toList(),
      StorageKeys.walletTransfers:
          (await _walletRepository.getWalletTransfers())
              .map((t) => WalletTransferModel.fromEntity(t).toJson())
              .toList(),
      StorageKeys.budgetSetup:
          BudgetSetupModel.fromEntity(await _budgetRepository.getBudgetSetup())
              .toJson(),
      StorageKeys.cycleSnapshots: (await _budgetRepository.getCycleSnapshots())
          .map(
            (key, value) => MapEntry(
              key,
              BudgetSetupModel.fromEntity(value).toJson(),
            ),
          ),
      StorageKeys.transactions: (await _transactionRepository.getTransactions())
          .map((t) => TransactionModel.fromEntity(t).toJson())
          .toList(),
      StorageKeys.categories: (await _categoryRepository.getCategories())
          .map((c) => CategoryModel.fromEntity(c).toJson())
          .toList(),
      StorageKeys.recurringTransactions:
          (await _recurringRepository.getRecurringTransactions())
              .map((r) => RecurringTransactionModel.fromEntity(r).toJson())
              .toList(),
      StorageKeys.goals: (await _goalRepository.getGoals())
          .map((g) => GoalModel.fromEntity(g).toJson())
          .toList(),
      StorageKeys.lentRecords: (await _lentRepository.getLentRecords())
          .map((r) => LentRecordModel.fromEntity(r).toJson())
          .toList(),
      StorageKeys.notifications:
          (await _notificationRepository.getNotifications())
              .map((n) => AppNotificationModel.fromEntity(n).toJson())
              .toList(),
    };

    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  Future<void> importJson(String jsonString) async {
    final decoded = jsonDecode(jsonString) as Map<String, dynamic>;

    Future<void> saveKey(String key) async {
      if (decoded.containsKey(key)) {
        await _prefs.setString(key, jsonEncode(decoded[key]));
      }
    }

    await saveKey(StorageKeys.wallets);
    await saveKey(StorageKeys.walletTransfers);
    await saveKey(StorageKeys.budgetSetup);
    await saveKey(StorageKeys.cycleSnapshots);
    await saveKey(StorageKeys.transactions);
    await saveKey(StorageKeys.categories);
    await saveKey(StorageKeys.recurringTransactions);
    await saveKey(StorageKeys.goals);
    await saveKey(StorageKeys.lentRecords);
    await saveKey(StorageKeys.notifications);
  }
}
