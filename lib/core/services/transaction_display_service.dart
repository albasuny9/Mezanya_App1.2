import 'package:mezanya/features/categories/domain/entities/category_entity.dart';
import 'package:mezanya/features/transactions/domain/entities/transaction_entity.dart';

class TransactionDisplayService {
  String displayName(
    TransactionEntity tx,
    List<CategoryEntity> categories,
  ) {
    if (tx.categoryId != null) {
      final index = categories.indexWhere((c) => c.id == tx.categoryId);
      if (index != -1 && categories[index].name.isNotEmpty) {
        return categories[index].name;
      }
    }

    if (tx.notes != null && tx.notes!.trim().isNotEmpty) {
      return tx.notes!.trim();
    }

    return _typeLabel(tx.type);
  }

  String? subtitle(TransactionEntity tx) {
    if (tx.categoryId != null &&
        tx.notes != null &&
        tx.notes!.trim().isNotEmpty) {
      return tx.notes!.trim();
    }
    return null;
  }

  String _typeLabel(String type) {
    switch (type) {
      case 'income':
        return 'دخل';
      case 'expense':
        return 'مصروف';
      case 'transfer':
        return 'تحويل';
      default:
        return type;
    }
  }
}
