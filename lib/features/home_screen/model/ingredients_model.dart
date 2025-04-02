class IngredientsModel {
  final int ingredientsId;
  final int recipesId;
  final String ingredientsNameEn;
  final String ingredientsNameKm;
  final String ingredientsQuantity;
  final String ingredientsUnitEN;
  final String ingredientsUnitKM;
  final String ingredientsImageUrl;

  IngredientsModel({
    required this.ingredientsId,
    required this.recipesId,
    required this.ingredientsNameEn,
    required this.ingredientsNameKm,
    required this.ingredientsQuantity,
    required this.ingredientsUnitEN,
    required this.ingredientsUnitKM,
    required this.ingredientsImageUrl,
  });

  factory IngredientsModel.fromJson(Map<String, dynamic> json) {
    return IngredientsModel(
      ingredientsId: json['ingredients_id'] ?? 0,
      recipesId: json['recipes_id'] ?? 0,
      ingredientsNameEn: json['ingredients_name_en'] ?? '',
      ingredientsNameKm: json['ingredients_name_km'] ?? '',
      ingredientsQuantity: json['ingredients_quantity'] ?? '',
      ingredientsUnitEN: json['ingredients_unit_en'] ?? '',
      ingredientsUnitKM: json['ingredients_unit_km'] ?? '',
      ingredientsImageUrl: json['ingredients_image_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ingredients_id': ingredientsId,
      'recipes_id': recipesId,
      'ingredients_name_en': ingredientsNameEn,
      'ingredients_name_km': ingredientsNameKm,
      'ingredients_quantity': ingredientsQuantity,
      'ingredients_unit_en': ingredientsUnitEN,
      'ingredients_unit_km': ingredientsUnitKM,
      'ingredients_image_url': ingredientsImageUrl,
    };
  }
}
