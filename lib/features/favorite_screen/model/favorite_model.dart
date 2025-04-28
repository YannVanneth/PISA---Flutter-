import 'package:pisa/features/home_screen/model/recipe_model.dart';

class FavoriteModel {
  final int? recipesFavoriteId;
  final int recipesId;
  final int profileId;
  final int favoriteStatus;
  final RecipeModel recipemodel;

  FavoriteModel({
    this.recipesFavoriteId,
    required this.recipesId,
    required this.profileId,
    required this.favoriteStatus,
    required this.recipemodel,
  });

  bool get isFavorite => favoriteStatus == 1;

  static int statusFromBool(bool isFavorite) => isFavorite ? 1 : 0;

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    List<RecipeModel> recipes = [];
    if (json['recipe'] != null) {
      if (json['recipe'] is List) {
        // If recipe is a list, parse each item
        recipes = (json['recipe'] as List)
            .map((recipeJson) => RecipeModel.fromJson(recipeJson))
            .toList();
      } else if (json['recipe'] is Map<String, dynamic>) {
        // If recipe is a single object, wrap it in a list
        recipes = [RecipeModel.fromJson(json['recipe'])];
      }
    }
    return FavoriteModel(
      recipesFavoriteId: json['recipes_favorite_id'] ?? 0,
      recipesId: json['recipes_id'] ?? 0,
      profileId: json['profile_id'] ?? 0,
      favoriteStatus: json['favorite_status'] ?? 0,
      recipemodel: RecipeModel.fromJson(
        json['recipe'] is Map<String, dynamic> ? json['recipe'] : {},
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'recipes_favorite_id': recipesFavoriteId,
      'recipes_id': recipesId,
      'profile_id': profileId,
      'favorite_status': favoriteStatus,
      'recipe': recipemodel.toJson(),
    };
  }
}
