import 'package:mezanya/features/categories/data/data_sources/abstract/category_local_data_source.dart';
import 'package:mezanya/features/categories/domain/entities/category_entity.dart';
import 'package:mezanya/features/categories/domain/repositories/category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  CategoryRepositoryImpl(this._localDataSource);

  final CategoryLocalDataSource _localDataSource;

  @override
  Future<List<CategoryEntity>> getCategories() =>
      _localDataSource.getCategories();

  @override
  Future<void> saveCategories(List<CategoryEntity> categories) =>
      _localDataSource.saveCategories(categories);
}
