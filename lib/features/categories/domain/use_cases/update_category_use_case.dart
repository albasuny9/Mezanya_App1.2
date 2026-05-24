import 'package:mezanya/features/categories/domain/entities/category_entity.dart';
import 'package:mezanya/features/categories/domain/repositories/category_repository.dart';

class UpdateCategoryUseCase {
  const UpdateCategoryUseCase(this._repository);

  final CategoryRepository _repository;

  Future<void> call(CategoryEntity category) async {
    final categories = await _repository.getCategories();
    final updated = categories
        .map((c) => c.id == category.id ? category : c)
        .toList();
    await _repository.saveCategories(updated);
  }
}
