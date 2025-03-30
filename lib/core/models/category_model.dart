class CategoryModel {
  final int recipeCategoriesId;
  final String recipeCategoriesKm;
  final String recipeCategoriesEn;
  final String? imageUrl;
  final String? createdAt;
  final String? updatedAt;

  CategoryModel({
    required this.recipeCategoriesId,
    required this.recipeCategoriesKm,
    required this.recipeCategoriesEn,
    required this.imageUrl,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    if (json == null) {
      return CategoryModel(
        recipeCategoriesId: 0,
        recipeCategoriesKm: 'Unknown',
        recipeCategoriesEn: 'Unknown',
        imageUrl: null,
      );
    }
    return CategoryModel(
      recipeCategoriesId: json['recipe_categories_id'] ?? 0,
      recipeCategoriesKm: json['recipe_categories_km'] ?? '',
      recipeCategoriesEn: json['recipe_categories_en'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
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
