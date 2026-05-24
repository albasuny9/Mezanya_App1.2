import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mezanya/core/constants/app_colors.dart';
import 'package:mezanya/core/widgets/shared_widgets.dart';
import 'package:mezanya/features/app_shell/presentation/screens/placeholder_screens.dart';
import 'package:mezanya/features/budget/domain/entities/allocation_entity.dart';
import 'package:mezanya/features/budget/domain/entities/linked_wallet_entity.dart';
import 'package:mezanya/features/budget/presentation/cubits/budget_cubit.dart';
import 'package:mezanya/features/budget/presentation/cubits/budget_state.dart';
import 'package:mezanya/features/categories/domain/entities/category_entity.dart';
import 'package:mezanya/features/categories/presentation/cubits/category_cubit.dart';
import 'package:mezanya/features/categories/presentation/cubits/category_state.dart';
import 'package:mezanya/features/transactions/domain/entities/transaction_entity.dart';
import 'package:mezanya/features/transactions/domain/use_cases/add_transaction_use_case.dart';
import 'package:mezanya/features/transactions/presentation/cubits/transaction_cubit.dart';
import 'package:mezanya/features/wallets/presentation/cubits/wallet_cubit.dart';
import 'package:mezanya/features/wallets/presentation/cubits/wallet_state.dart';
import 'package:uuid/uuid.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  String _type = 'expense';
  final _amountController = TextEditingController();
  final _notesController = TextEditingController();
  String? _budgetScope = 'outside-budget';
  String? _allocationId;
  String? _jarId;
  String? _walletId;
  String? _categoryId;
  DateTime _date = DateTime.now();
  TimeOfDay _time = TimeOfDay.now();
  bool _saving = false;

  @override
  void dispose() {
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final amount = double.tryParse(_amountController.text.replaceAll(',', ''));
    if (amount == null || amount <= 0) {
      _showError('أدخل مبلغاً صحيحاً');
      return;
    }
    if (_walletId == null) {
      _showError('اختر المحفظة');
      return;
    }

    setState(() => _saving = true);
    final createdAt = DateTime(
      _date.year,
      _date.month,
      _date.day,
      _time.hour,
      _time.minute,
    );

    final tx = TransactionEntity(
      id: const Uuid().v4(),
      walletId: _walletId,
      allocationId: _allocationId,
      budgetScope: _budgetScope,
      amount: amount,
      type: _type,
      createdAt: createdAt,
      categoryId: _categoryId,
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
    );

    await context.read<TransactionCubit>().addTransaction(
          AddTransactionParams(transaction: tx),
        );

    if (!mounted) return;
    setState(() => _saving = false);
    Navigator.of(context).pop();
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إضافة معاملة'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: BlocBuilder<BudgetCubit, BudgetState>(
        builder: (context, budgetState) {
          return BlocBuilder<WalletCubit, WalletState>(
            builder: (context, walletState) {
              return BlocBuilder<CategoryCubit, CategoryState>(
                builder: (context, categoryState) {
                  final allocations = budgetState is BudgetLoaded
                      ? budgetState.budget.allocations
                      : <AllocationEntity>[];
                  final jars = budgetState is BudgetLoaded
                      ? budgetState.budget.linkedWallets
                      : <LinkedWalletEntity>[];
                  final wallets =
                      walletState is WalletLoaded ? walletState.wallets : [];
                  final categories = categoryState is CategoryLoaded
                      ? categoryState.categories
                          .where((c) => c.scope == _type)
                          .toList()
                      : <CategoryEntity>[];

                  final filteredCategories = _filterCategories(
                    categories,
                    allocations,
                  );

                  return ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      SegmentedButton<String>(
                        segments: const [
                          ButtonSegment(value: 'expense', label: Text('مصروف')),
                          ButtonSegment(value: 'income', label: Text('دخل')),
                        ],
                        selected: {_type},
                        onSelectionChanged: (v) {
                          setState(() {
                            _type = v.first;
                            _categoryId = null;
                          });
                        },
                      ),
                      const SizedBox(height: 24),
                      TextField(
                        controller: _amountController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineLarge,
                        decoration: const InputDecoration(
                          hintText: '0.00',
                          suffixText: 'ج.م',
                        ),
                      ),
                      const SizedBox(height: 24),
                      const SectionHeader(title: 'المخصص'),
                      _ScopePicker(
                        allocations: allocations,
                        jars: jars,
                        selectedScope: _budgetScope,
                        selectedAllocationId: _allocationId,
                        selectedJarId: _jarId,
                        onChanged: (scope, allocId, jarId) {
                          setState(() {
                            _budgetScope = scope;
                            _allocationId = allocId;
                            _jarId = jarId;
                            _categoryId = null;
                          });
                        },
                      ),
                      const SizedBox(height: 16),
                      const SectionHeader(title: 'المحفظة'),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: wallets.map((w) {
                          final selected = _walletId == w.id;
                          return ChoiceChip(
                            label: Text(w.name),
                            selected: selected,
                            onSelected: (_) =>
                                setState(() => _walletId = w.id),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),
                      SectionHeader(
                        title: 'الفئات',
                        trailing: TextButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const CategoriesScreen(),
                              ),
                            );
                          },
                          child: const Text('+ إضافة فئة'),
                        ),
                      ),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: filteredCategories.map((c) {
                          final selected = _categoryId == c.id;
                          return ChoiceChip(
                            label: Text(c.name),
                            selected: selected,
                            onSelected: (_) =>
                                setState(() => _categoryId = c.id),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: ListTile(
                              title: const Text('التاريخ'),
                              subtitle: Text(
                                DateFormat.yMMMd('ar').format(_date),
                              ),
                              onTap: () async {
                                final picked = await showDatePicker(
                                  context: context,
                                  initialDate: _date,
                                  firstDate: DateTime(2020),
                                  lastDate: DateTime(2100),
                                );
                                if (picked != null) {
                                  setState(() => _date = picked);
                                }
                              },
                            ),
                          ),
                          Expanded(
                            child: ListTile(
                              title: const Text('الوقت'),
                              subtitle: Text(_time.format(context)),
                              onTap: () async {
                                final picked = await showTimePicker(
                                  context: context,
                                  initialTime: _time,
                                );
                                if (picked != null) {
                                  setState(() => _time = picked);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      TextField(
                        controller: _notesController,
                        decoration: const InputDecoration(
                          labelText: 'ملاحظات (اختياري)',
                        ),
                        maxLines: 2,
                      ),
                      const SizedBox(height: 24),
                      FilledButton(
                        onPressed: _saving ? null : _save,
                        style: FilledButton.styleFrom(
                          backgroundColor: kGreen,
                          minimumSize: const Size.fromHeight(52),
                        ),
                        child: _saving
                            ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text('حفظ'),
                      ),
                    ],
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  List<CategoryEntity> _filterCategories(
    List<CategoryEntity> categories,
    List<AllocationEntity> allocations,
  ) {
    if (_budgetScope == 'outside-budget') {
      return categories.where((c) => c.allocationId == null).toList();
    }
    if (_allocationId != null) {
      return categories
          .where((c) => c.allocationId == _allocationId)
          .toList();
    }
    return categories;
  }
}

class _ScopePicker extends StatelessWidget {
  const _ScopePicker({
    required this.allocations,
    required this.jars,
    required this.selectedScope,
    required this.selectedAllocationId,
    required this.selectedJarId,
    required this.onChanged,
  });

  final List<AllocationEntity> allocations;
  final List<LinkedWalletEntity> jars;
  final String? selectedScope;
  final String? selectedAllocationId;
  final String? selectedJarId;
  final void Function(String scope, String? allocId, String? jarId) onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ChoiceChip(
          label: const Text('خارج الميزانية'),
          selected: selectedScope == 'outside-budget',
          onSelected: (_) => onChanged('outside-budget', null, null),
        ),
        if (allocations.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text('المخصصات', style: Theme.of(context).textTheme.bodyMedium),
          Wrap(
            spacing: 8,
            children: allocations.map((a) {
              final selected = selectedAllocationId == a.id;
              return ChoiceChip(
                label: Text('${a.name} (${a.balance.toStringAsFixed(0)})'),
                selected: selected,
                onSelected: (_) =>
                    onChanged('within-budget', a.id, null),
              );
            }).toList(),
          ),
        ],
        if (jars.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text('الحصالات', style: Theme.of(context).textTheme.bodyMedium),
          Wrap(
            spacing: 8,
            children: jars.map((j) {
              final selected = selectedJarId == j.id;
              return ChoiceChip(
                label: Text('${j.name} (${j.balance.toStringAsFixed(0)})'),
                selected: selected,
                onSelected: (_) => onChanged('jar', null, j.id),
              );
            }).toList(),
          ),
        ],
      ],
    );
  }
}
