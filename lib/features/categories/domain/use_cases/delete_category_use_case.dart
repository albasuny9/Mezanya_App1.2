import 'package:mezanya/features/categories/domain/repositories/category_repository.dart';

class DeleteCategoryUseCase {
  const DeleteCategoryUseCase(this._repository);

  final CategoryRepository _repository;

  Future<void> call(String categoryId) async {
    final categories = await _repository.getCategories();
    final updated = categories.where((c) => c.id != categoryId).toList();
    await _repository.saveCategories(updated);
  }
}
