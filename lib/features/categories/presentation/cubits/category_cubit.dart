import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mezanya/features/categories/domain/entities/category_entity.dart';
import 'package:mezanya/features/categories/domain/use_cases/add_category_use_case.dart';
import 'package:mezanya/features/categories/domain/use_cases/delete_category_use_case.dart';
import 'package:mezanya/features/categories/domain/use_cases/get_categories_use_case.dart';
import 'package:mezanya/features/categories/domain/use_cases/update_category_use_case.dart';
import 'package:mezanya/features/categories/presentation/cubits/category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit({
    required GetCategoriesUseCase getCategoriesUseCase,
    required AddCategoryUseCase addCategoryUseCase,
    required UpdateCategoryUseCase updateCategoryUseCase,
    required DeleteCategoryUseCase deleteCategoryUseCase,
  })  : _getCategoriesUseCase = getCategoriesUseCase,
        _addCategoryUseCase = addCategoryUseCase,
        _updateCategoryUseCase = updateCategoryUseCase,
        _deleteCategoryUseCase = deleteCategoryUseCase,
        super(const CategoryInitial());

  final GetCategoriesUseCase _getCategoriesUseCase;
  final AddCategoryUseCase _addCategoryUseCase;
  final UpdateCategoryUseCase _updateCategoryUseCase;
  final DeleteCategoryUseCase _deleteCategoryUseCase;

  Future<void> loadCategories() async {
    emit(const CategoryLoading());
    try {
      final categories = await _getCategoriesUseCase();
      emit(CategoryLoaded(categories));
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }

  Future<void> addCategory(CategoryEntity category) async {
    try {
      await _addCategoryUseCase(category);
      await loadCategories();
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }

  Future<void> updateCategory(CategoryEntity category) async {
    try {
      await _updateCategoryUseCase(category);
      await loadCategories();
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }

  Future<void> deleteCategory(String categoryId) async {
    try {
      await _deleteCategoryUseCase(categoryId);
      await loadCategories();
    } catch (e) {
      emit(CategoryError(e.toString()));
    }
  }
}
