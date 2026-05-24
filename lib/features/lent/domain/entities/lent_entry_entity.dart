import 'package:equatable/equatable.dart';

class LentEntryEntity extends Equatable {
  const LentEntryEntity({
    required this.id,
    required this.amount,
    required this.lentDate,
    this.expectedReturnDate,
    this.notes,
    this.isSettled = false,
  });

  final String id;
  final double amount;
  final DateTime lentDate;
  final DateTime? expectedReturnDate;
  final String? notes;
  final bool isSettled;

  LentEntryEntity copyWith({
    String? id,
    double? amount,
    DateTime? lentDate,
    DateTime? expectedReturnDate,
    String? notes,
    bool? isSettled,
  }) {
    return LentEntryEntity(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      lentDate: lentDate ?? this.lentDate,
      expectedReturnDate: expectedReturnDate ?? this.expectedReturnDate,
      notes: notes ?? this.notes,
      isSettled: isSettled ?? this.isSettled,
    );
  }

  @override
  List<Object?> get props => [
        id,
        amount,
        lentDate,
        expectedReturnDate,
        notes,
        isSettled,
      ];
}
