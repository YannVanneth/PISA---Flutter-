class IngredientModel {
  final int ingredientsId;
  final int recipesId;
  final String ingredientsNameEn;
  final String ingredientsNameKm;
  final String ingredientsQuantity;
  final String ingredientsUnitKm;
  final String ingredientsUnitEn;
  final String ingredientsImageURL;
  final String? createdAt;
  final String? updatedAt;

  IngredientModel({
    required this.ingredientsId,
    required this.recipesId,
    required this.ingredientsNameEn,
    required this.ingredientsNameKm,
    required this.ingredientsQuantity,
    required this.ingredientsUnitKm,
    required this.ingredientsUnitEn,
    required this.ingredientsImageURL,
    this.createdAt,
    this.updatedAt,
  });

  factory IngredientModel.fromJson(Map<String, dynamic> json) {
    return IngredientModel(
      ingredientsId: json['ingredients_id'] as int? ?? 0,
      recipesId: json['recipes_id'] as int? ?? 0,
      ingredientsNameEn: json['ingredients_name_en'] ?? '',
      ingredientsNameKm: json['ingredients_name_km'] ?? '',
      ingredientsQuantity: json['ingredients_quantity'] ?? '',
      ingredientsUnitKm: json['ingredients_unit_km'] ?? '',
      ingredientsUnitEn: json['ingredients_unit_en'] ?? '',
      ingredientsImageURL: json['ingredients_image_url'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ingredients_id': ingredientsId,
      'recipes_id': recipesId,
      'ingredients_name_en': ingredientsNameEn,
      'ingredients_name_km': ingredientsNameKm,
      'ingredients_quantity': ingredientsQuantity,
      'ingredients_unit_km': ingredientsUnitKm,
      'ingredients_unit_en': ingredientsUnitEn,
      'ingredients_image_url': ingredientsImageURL,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
