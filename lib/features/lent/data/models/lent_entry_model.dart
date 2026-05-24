import 'package:mezanya/features/lent/domain/entities/lent_entry_entity.dart';

class LentEntryModel extends LentEntryEntity {
  const LentEntryModel({
    required super.id,
    required super.amount,
    required super.lentDate,
    super.expectedReturnDate,
    super.notes,
    super.isSettled,
  });

  factory LentEntryModel.fromJson(Map<String, dynamic> json) {
    return LentEntryModel(
      id: json['id'] as String,
      amount: (json['amount'] as num).toDouble(),
      lentDate: DateTime.parse(json['lentDate'] as String),
      expectedReturnDate: json['expectedReturnDate'] != null
          ? DateTime.parse(json['expectedReturnDate'] as String)
          : null,
      notes: json['notes'] as String?,
      isSettled: json['isSettled'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'amount': amount,
        'lentDate': lentDate.toIso8601String(),
        'expectedReturnDate': expectedReturnDate?.toIso8601String(),
        'notes': notes,
        'isSettled': isSettled,
      };

  factory LentEntryModel.fromEntity(LentEntryEntity entity) {
    return LentEntryModel(
      id: entity.id,
      amount: entity.amount,
      lentDate: entity.lentDate,
      expectedReturnDate: entity.expectedReturnDate,
      notes: entity.notes,
      isSettled: entity.isSettled,
    );
  }

  LentEntryEntity toEntity() => LentEntryEntity(
        id: id,
        amount: amount,
        lentDate: lentDate,
        expectedReturnDate: expectedReturnDate,
        notes: notes,
        isSettled: isSettled,
      );
}
