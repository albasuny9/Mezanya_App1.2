import 'dart:convert';

import 'package:mezanya/core/constants/storage_keys.dart';
import 'package:mezanya/features/categories/data/data_sources/abstract/category_local_data_source.dart';
import 'package:mezanya/features/categories/data/models/category_model.dart';
import 'package:mezanya/features/categories/domain/entities/category_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CategorySharedPrefsDataSource implements CategoryLocalDataSource {
  CategorySharedPrefsDataSource(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<List<CategoryEntity>> getCategories() async {
    final raw = _prefs.getString(StorageKeys.categories);
    if (raw == null || raw.isEmpty) return [];

    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((item) => CategoryModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> saveCategories(List<CategoryEntity> categories) async {
    final encoded = jsonEncode(
      categories
          .map((c) => CategoryModel.fromEntity(c).toJson())
          .toList(),
    );
    await _prefs.setString(StorageKeys.categories, encoded);
  }
}
