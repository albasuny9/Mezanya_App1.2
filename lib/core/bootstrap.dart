import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:mezanya/app.dart';
import 'package:mezanya/core/services/budget_cycle_service.dart';
import 'package:mezanya/core/services/recurring_schedule_service.dart';
import 'package:mezanya/core/services/transaction_display_service.dart';
import 'package:mezanya/core/services/wallet_reservation_service.dart';
import 'package:mezanya/features/backup/backup_service.dart';
import 'package:mezanya/features/budget/data/data_sources/local/budget_shared_prefs_data_source.dart';
import 'package:mezanya/features/budget/data/repositories/impl/budget_repository_impl.dart';
import 'package:mezanya/features/budget/domain/use_cases/get_budget_use_case.dart';
import 'package:mezanya/features/budget/domain/use_cases/update_budget_use_case.dart';
import 'package:mezanya/features/budget/presentation/cubits/budget_cubit.dart';
import 'package:mezanya/features/categories/data/data_sources/local/category_shared_prefs_data_source.dart';
import 'package:mezanya/features/categories/data/repositories/impl/category_repository_impl.dart';
import 'package:mezanya/features/categories/domain/use_cases/add_category_use_case.dart';
import 'package:mezanya/features/categories/domain/use_cases/delete_category_use_case.dart';
import 'package:mezanya/features/categories/domain/use_cases/get_categories_use_case.dart';
import 'package:mezanya/features/categories/domain/use_cases/update_category_use_case.dart';
import 'package:mezanya/features/categories/presentation/cubits/category_cubit.dart';
import 'package:mezanya/features/goals/data/data_sources/local/goal_shared_prefs_data_source.dart';
import 'package:mezanya/features/goals/data/repositories/impl/goal_repository_impl.dart';
import 'package:mezanya/features/goals/domain/use_cases/add_goal_use_case.dart';
import 'package:mezanya/features/goals/domain/use_cases/delete_goal_use_case.dart';
import 'package:mezanya/features/goals/domain/use_cases/get_goals_use_case.dart';
import 'package:mezanya/features/goals/domain/use_cases/update_goal_use_case.dart';
import 'package:mezanya/features/goals/presentation/cubits/goal_cubit.dart';
import 'package:mezanya/features/lent/data/data_sources/local/lent_shared_prefs_data_source.dart';
import 'package:mezanya/features/lent/data/repositories/impl/lent_repository_impl.dart';
import 'package:mezanya/features/lent/domain/use_cases/add_lent_entry_use_case.dart';
import 'package:mezanya/features/lent/domain/use_cases/add_lent_record_use_case.dart';
import 'package:mezanya/features/lent/domain/use_cases/postpone_lent_entry_use_case.dart';
import 'package:mezanya/features/lent/domain/use_cases/settle_lent_entry_use_case.dart';
import 'package:mezanya/features/lent/domain/use_cases/write_off_lent_entry_use_case.dart';
import 'package:mezanya/features/lent/presentation/cubits/lent_cubit.dart';
import 'package:mezanya/features/notifications/data/data_sources/local/notification_shared_prefs_data_source.dart';
import 'package:mezanya/features/notifications/data/repositories/impl/notification_repository_impl.dart';
import 'package:mezanya/features/notifications/domain/use_cases/get_notifications_use_case.dart';
import 'package:mezanya/features/notifications/domain/use_cases/save_notifications_use_case.dart';
import 'package:mezanya/features/notifications/presentation/cubits/notification_cubit.dart';
import 'package:mezanya/features/recurring_transactions/data/data_sources/local/recurring_shared_prefs_data_source.dart';
import 'package:mezanya/features/recurring_transactions/data/repositories/impl/recurring_repository_impl.dart';
import 'package:mezanya/features/recurring_transactions/domain/use_cases/add_recurring_use_case.dart';
import 'package:mezanya/features/recurring_transactions/domain/use_cases/delete_recurring_use_case.dart';
import 'package:mezanya/features/recurring_transactions/domain/use_cases/get_recurring_transactions_use_case.dart';
import 'package:mezanya/features/recurring_transactions/domain/use_cases/process_auto_recurring_use_case.dart';
import 'package:mezanya/features/recurring_transactions/domain/use_cases/update_recurring_use_case.dart';
import 'package:mezanya/features/recurring_transactions/presentation/cubits/recurring_cubit.dart';
import 'package:mezanya/features/transactions/data/data_sources/local/transaction_shared_prefs_data_source.dart';
import 'package:mezanya/features/transactions/data/repositories/impl/transaction_repository_impl.dart';
import 'package:mezanya/features/transactions/domain/use_cases/add_transaction_use_case.dart';
import 'package:mezanya/features/transactions/domain/use_cases/delete_transaction_use_case.dart';
import 'package:mezanya/features/transactions/domain/use_cases/get_transactions_in_cycle_use_case.dart';
import 'package:mezanya/features/transactions/domain/use_cases/update_transaction_use_case.dart';
import 'package:mezanya/features/transactions/presentation/cubits/transaction_cubit.dart';
import 'package:mezanya/features/wallets/data/data_sources/local/wallet_shared_prefs_data_source.dart';
import 'package:mezanya/features/wallets/data/repositories/impl/wallet_repository_impl.dart';
import 'package:mezanya/features/wallets/domain/use_cases/add_wallet_use_case.dart';
import 'package:mezanya/features/wallets/domain/use_cases/delete_wallet_use_case.dart';
import 'package:mezanya/features/wallets/domain/use_cases/get_wallets_use_case.dart';
import 'package:mezanya/features/wallets/domain/use_cases/reorder_wallets_use_case.dart';
import 'package:mezanya/features/wallets/domain/use_cases/transfer_between_wallets_use_case.dart';
import 'package:mezanya/features/wallets/domain/use_cases/update_wallet_use_case.dart';
import 'package:mezanya/features/wallets/presentation/cubits/wallet_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp();
  } catch (_) {
    // Firebase config may be missing in local dev.
  }

  final prefs = await SharedPreferences.getInstance();

  final walletDS = WalletSharedPrefsDataSource(prefs);
  final budgetDS = BudgetSharedPrefsDataSource(prefs);
  final transactionDS = TransactionSharedPrefsDataSource(prefs);
  final categoryDS = CategorySharedPrefsDataSource(prefs);
  final recurringDS = RecurringSharedPrefsDataSource(prefs);
  final lentDS = LentSharedPrefsDataSource(prefs);
  final goalDS = GoalSharedPrefsDataSource(prefs);
  final notificationDS = NotificationSharedPrefsDataSource(prefs);

  final walletRepo = WalletRepositoryImpl(walletDS);
  final budgetRepo = BudgetRepositoryImpl(budgetDS);
  final transactionRepo = TransactionRepositoryImpl(transactionDS);
  final categoryRepo = CategoryRepositoryImpl(categoryDS);
  final recurringRepo = RecurringRepositoryImpl(recurringDS);
  final lentRepo = LentRepositoryImpl(lentDS);
  final goalRepo = GoalRepositoryImpl(goalDS);
  final notificationRepo = NotificationRepositoryImpl(notificationDS);

  final walletReservationSvc = WalletReservationService();
  final cycleSvc = BudgetCycleService();
  final txDisplaySvc = TransactionDisplayService();
  final scheduleSvc = RecurringScheduleService();

  final addTransactionUseCase = AddTransactionUseCase(
    transactionRepo,
    walletRepo,
  );

  final backupService = BackupService(
    walletRepository: walletRepo,
    budgetRepository: budgetRepo,
    transactionRepository: transactionRepo,
    categoryRepository: categoryRepo,
    recurringRepository: recurringRepo,
    goalRepository: goalRepo,
    lentRepository: lentRepo,
    notificationRepository: notificationRepo,
    prefs: prefs,
  );

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: walletReservationSvc),
        RepositoryProvider.value(value: cycleSvc),
        RepositoryProvider.value(value: txDisplaySvc),
        RepositoryProvider.value(value: scheduleSvc),
        RepositoryProvider.value(value: backupService),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => WalletCubit(
              getWalletsUseCase: GetWalletsUseCase(walletRepo),
              addWalletUseCase: AddWalletUseCase(walletRepo),
              updateWalletUseCase: UpdateWalletUseCase(walletRepo),
              deleteWalletUseCase: DeleteWalletUseCase(walletRepo),
              reorderWalletsUseCase: ReorderWalletsUseCase(walletRepo),
              transferBetweenWalletsUseCase:
                  TransferBetweenWalletsUseCase(walletRepo),
              walletRepository: walletRepo,
            )..loadWallets(),
          ),
          BlocProvider(
            create: (_) => BudgetCubit(
              getBudgetUseCase: GetBudgetUseCase(budgetRepo),
              updateBudgetUseCase: UpdateBudgetUseCase(budgetRepo),
              budgetRepository: budgetRepo,
            )..loadBudget(),
          ),
          BlocProvider(
            create: (_) => TransactionCubit(
              transactionRepository: transactionRepo,
              addTransactionUseCase: addTransactionUseCase,
              deleteTransactionUseCase: DeleteTransactionUseCase(
                transactionRepo,
                walletRepo,
              ),
              updateTransactionUseCase: UpdateTransactionUseCase(
                transactionRepo,
                walletRepo,
              ),
              getTransactionsInCycleUseCase: GetTransactionsInCycleUseCase(
                transactionRepo,
                cycleSvc,
              ),
            )..loadAllTransactions(),
          ),
          BlocProvider(
            create: (_) => CategoryCubit(
              getCategoriesUseCase: GetCategoriesUseCase(categoryRepo),
              addCategoryUseCase: AddCategoryUseCase(categoryRepo),
              updateCategoryUseCase: UpdateCategoryUseCase(categoryRepo),
              deleteCategoryUseCase: DeleteCategoryUseCase(categoryRepo),
            )..loadCategories(),
          ),
          BlocProvider(
            create: (_) => RecurringCubit(
              getRecurringTransactionsUseCase:
                  GetRecurringTransactionsUseCase(recurringRepo),
              addRecurringUseCase: AddRecurringUseCase(recurringRepo),
              updateRecurringUseCase: UpdateRecurringUseCase(recurringRepo),
              deleteRecurringUseCase: DeleteRecurringUseCase(recurringRepo),
              processAutoRecurringUseCase: ProcessAutoRecurringUseCase(
                recurringRepo,
                transactionRepo,
                addTransactionUseCase,
                scheduleSvc,
              ),
            )..loadRecurring(),
          ),
          BlocProvider(
            create: (_) => LentCubit(
              lentRepository: lentRepo,
              addLentRecordUseCase: AddLentRecordUseCase(
                lentRepo,
                addTransactionUseCase,
              ),
              addLentEntryUseCase: AddLentEntryUseCase(
                lentRepo,
                addTransactionUseCase,
              ),
              settleLentEntryUseCase: SettleLentEntryUseCase(
                lentRepo,
                addTransactionUseCase,
              ),
              writeOffLentEntryUseCase: WriteOffLentEntryUseCase(lentRepo),
              postponeLentEntryUseCase: PostponeLentEntryUseCase(lentRepo),
            )..loadLentRecords(),
          ),
          BlocProvider(
            create: (_) => GoalCubit(
              getGoalsUseCase: GetGoalsUseCase(goalRepo),
              addGoalUseCase: AddGoalUseCase(goalRepo),
              updateGoalUseCase: UpdateGoalUseCase(goalRepo),
              deleteGoalUseCase: DeleteGoalUseCase(goalRepo),
            )..loadGoals(),
          ),
          BlocProvider(
            create: (_) => NotificationCubit(
              getNotificationsUseCase: GetNotificationsUseCase(notificationRepo),
              saveNotificationsUseCase:
                  SaveNotificationsUseCase(notificationRepo),
            )..loadNotifications(),
          ),
        ],
        child: const MezanyaApp(),
      ),
    ),
  );
}
