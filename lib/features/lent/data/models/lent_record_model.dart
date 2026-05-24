import 'package:mezanya/features/lent/data/models/lent_entry_model.dart';
import 'package:mezanya/features/lent/domain/entities/lent_record_entity.dart';

class LentRecordModel extends LentRecordEntity {
  const LentRecordModel({
    required super.id,
    required super.personName,
    required super.direction,
    required super.walletId,
    required super.createdAt,
    super.isSettled,
    super.entries,
  });

  factory LentRecordModel.fromJson(Map<String, dynamic> json) {
    final entriesJson = json['entries'] as List<dynamic>? ?? [];
    return LentRecordModel(
      id: json['id'] as String,
      personName: json['personName'] as String,
      direction: json['direction'] as String,
      walletId: json['walletId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      isSettled: json['isSettled'] as bool? ?? false,
      entries: entriesJson
          .map((e) => LentEntryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'personName': personName,
        'direction': direction,
        'walletId': walletId,
        'createdAt': createdAt.toIso8601String(),
        'isSettled': isSettled,
        'entries': entries
            .map((e) => LentEntryModel.fromEntity(e).toJson())
            .toList(),
      };

  factory LentRecordModel.fromEntity(LentRecordEntity entity) {
    return LentRecordModel(
      id: entity.id,
      personName: entity.personName,
      direction: entity.direction,
      walletId: entity.walletId,
      createdAt: entity.createdAt,
      isSettled: entity.isSettled,
      entries: entity.entries,
    );
  }

  LentRecordEntity toEntity() => LentRecordEntity(
        id: id,
        personName: personName,
        direction: direction,
        walletId: walletId,
        createdAt: createdAt,
        isSettled: isSettled,
        entries: entries,
      );
}
