import 'package:mezanya/features/categories/domain/entities/category_entity.dart';
import 'package:mezanya/features/categories/domain/repositories/category_repository.dart';

class AddCategoryUseCase {
  const AddCategoryUseCase(this._repository);

  final CategoryRepository _repository;

  Future<void> call(CategoryEntity category) async {
    final categories = await _repository.getCategories();
    await _repository.saveCategories([...categories, category]);
  }
}
