class CategoryModel {
  final int recipeCategoriesId;
  final String recipeCategoriesKm;
  final String recipeCategoriesEn;
  final String imageUrl;  // Keep imageUrl as String, but it can be null in the response
  final String? createdAt;
  final String? updatedAt;

  CategoryModel({
    required this.recipeCategoriesId,
    required this.recipeCategoriesKm,
    required this.recipeCategoriesEn,
    required this.imageUrl,  // Keep imageUrl as String
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      recipeCategoriesId: json['recipe_categories_id'],
      recipeCategoriesKm: json['recipe_categories_km'] ?? '',  // Provide empty string if null
      recipeCategoriesEn: json['recipe_categories_en'] ?? '',  // Provide empty string if null
      imageUrl: json['imageUrl'] ?? '',  // Provide empty string if null
      createdAt: json['created_at'] ?? '',  // Provide empty string if null
      updatedAt: json['updated_at'] ?? '',  // Provide empty string if null
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'recipe_categories_id': recipeCategoriesId,
      'recipe_categories_km': recipeCategoriesKm,
      'recipe_categories_en': recipeCategoriesEn,
      'imageUrl': imageUrl,  // Send imageUrl as string
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
