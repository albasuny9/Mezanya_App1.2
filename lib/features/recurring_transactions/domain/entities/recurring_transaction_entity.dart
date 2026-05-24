import 'package:equatable/equatable.dart';
import 'package:mezanya/core/services/recurring_schedule_service.dart';

class RecurringTransactionEntity extends Equatable {
  const RecurringTransactionEntity({
    required this.id,
    required this.name,
    required this.type,
    required this.amount,
    required this.dayOfMonth,
    required this.executionType,
    required this.walletId,
    required this.budgetScope,
    required this.recurrencePattern,
    required this.icon,
    required this.iconColor,
    this.weekday,
    this.weekdays = const [],
    this.monthOfYear,
    this.anchorDate,
    this.scheduledTime,
    this.reminderLeadDays,
    this.allocationId,
    this.targetJarId,
    this.incomeSourceId,
    this.categoryIds = const [],
    this.isVariableIncome = false,
    this.isDebtOrSubscription = false,
    this.expensePlanKind,
    this.debtPrincipalTotal,
    this.notes,
    this.snoozedUntil,
    this.lastHandledOccurrenceAt,
    this.lentPersonName,
  });

  final String id;
  final String name;
  final String type;
  final double amount;
  final int dayOfMonth;
  final String executionType;
  final String walletId;
  final String budgetScope;
  final String recurrencePattern;
  final String icon;
  final String iconColor;
  final int? weekday;
  final List<int> weekdays;
  final int? monthOfYear;
  final String? anchorDate;
  final String? scheduledTime;
  final int? reminderLeadDays;
  final String? allocationId;
  final String? targetJarId;
  final String? incomeSourceId;
  final List<String> categoryIds;
  final bool isVariableIncome;
  final bool isDebtOrSubscription;
  final String? expensePlanKind;
  final double? debtPrincipalTotal;
  final String? notes;
  final String? snoozedUntil;
  final String? lastHandledOccurrenceAt;
  final String? lentPersonName;

  RecurringScheduleEntity get asSchedule => RecurringScheduleEntity(
        dayOfMonth: dayOfMonth,
        recurrencePattern: recurrencePattern,
        weekday: weekday,
        monthOfYear: monthOfYear,
        anchorDate: anchorDate,
        lastHandledOccurrenceAt: lastHandledOccurrenceAt,
      );

  RecurringTransactionEntity copyWith({
    String? id,
    String? name,
    String? type,
    double? amount,
    int? dayOfMonth,
    String? executionType,
    String? walletId,
    String? budgetScope,
    String? recurrencePattern,
    String? icon,
    String? iconColor,
    int? weekday,
    List<int>? weekdays,
    int? monthOfYear,
    String? anchorDate,
    String? scheduledTime,
    int? reminderLeadDays,
    String? allocationId,
    String? targetJarId,
    String? incomeSourceId,
    List<String>? categoryIds,
    bool? isVariableIncome,
    bool? isDebtOrSubscription,
    String? expensePlanKind,
    double? debtPrincipalTotal,
    String? notes,
    String? snoozedUntil,
    String? lastHandledOccurrenceAt,
    String? lentPersonName,
  }) {
    return RecurringTransactionEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      dayOfMonth: dayOfMonth ?? this.dayOfMonth,
      executionType: executionType ?? this.executionType,
      walletId: walletId ?? this.walletId,
      budgetScope: budgetScope ?? this.budgetScope,
      recurrencePattern: recurrencePattern ?? this.recurrencePattern,
      icon: icon ?? this.icon,
      iconColor: iconColor ?? this.iconColor,
      weekday: weekday ?? this.weekday,
      weekdays: weekdays ?? this.weekdays,
      monthOfYear: monthOfYear ?? this.monthOfYear,
      anchorDate: anchorDate ?? this.anchorDate,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      reminderLeadDays: reminderLeadDays ?? this.reminderLeadDays,
      allocationId: allocationId ?? this.allocationId,
      targetJarId: targetJarId ?? this.targetJarId,
      incomeSourceId: incomeSourceId ?? this.incomeSourceId,
      categoryIds: categoryIds ?? this.categoryIds,
      isVariableIncome: isVariableIncome ?? this.isVariableIncome,
      isDebtOrSubscription:
          isDebtOrSubscription ?? this.isDebtOrSubscription,
      expensePlanKind: expensePlanKind ?? this.expensePlanKind,
      debtPrincipalTotal: debtPrincipalTotal ?? this.debtPrincipalTotal,
      notes: notes ?? this.notes,
      snoozedUntil: snoozedUntil ?? this.snoozedUntil,
      lastHandledOccurrenceAt:
          lastHandledOccurrenceAt ?? this.lastHandledOccurrenceAt,
      lentPersonName: lentPersonName ?? this.lentPersonName,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        type,
        amount,
        dayOfMonth,
        executionType,
        walletId,
        budgetScope,
        recurrencePattern,
        icon,
        iconColor,
        weekday,
        weekdays,
        monthOfYear,
        anchorDate,
        scheduledTime,
        reminderLeadDays,
        allocationId,
        targetJarId,
        incomeSourceId,
        categoryIds,
        isVariableIncome,
        isDebtOrSubscription,
        expensePlanKind,
        debtPrincipalTotal,
        notes,
        snoozedUntil,
        lastHandledOccurrenceAt,
        lentPersonName,
      ];
}
