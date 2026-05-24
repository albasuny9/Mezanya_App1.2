import 'package:mezanya/features/categories/domain/entities/category_entity.dart';

class CategoryModel extends CategoryEntity {
  const CategoryModel({
    required super.id,
    required super.name,
    required super.icon,
    required super.color,
    required super.scope,
    super.allocationId,
    super.walletId,
    super.incomeSourceId,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String,
      color: json['color'] as String,
      scope: json['scope'] as String,
      allocationId: json['allocationId'] as String?,
      walletId: json['walletId'] as String?,
      incomeSourceId: json['incomeSourceId'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'icon': icon,
        'color': color,
        'scope': scope,
        'allocationId': allocationId,
        'walletId': walletId,
        'incomeSourceId': incomeSourceId,
      };

  factory CategoryModel.fromEntity(CategoryEntity entity) {
    return CategoryModel(
      id: entity.id,
      name: entity.name,
      icon: entity.icon,
      color: entity.color,
      scope: entity.scope,
      allocationId: entity.allocationId,
      walletId: entity.walletId,
      incomeSourceId: entity.incomeSourceId,
    );
  }

  CategoryEntity toEntity() => CategoryEntity(
        id: id,
        name: name,
        icon: icon,
        color: color,
        scope: scope,
        allocationId: allocationId,
        walletId: walletId,
        incomeSourceId: incomeSourceId,
      );
}
