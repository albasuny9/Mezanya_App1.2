import 'package:mezanya/features/categories/domain/entities/category_entity.dart';
import 'package:mezanya/features/categories/domain/repositories/category_repository.dart';

class GetCategoriesUseCase {
  const GetCategoriesUseCase(this._repository);

  final CategoryRepository _repository;

  Future<List<CategoryEntity>> call() => _repository.getCategories();
}
