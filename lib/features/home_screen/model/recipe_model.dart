import 'dart:convert';

import 'package:pisa/core/models/category_model.dart';
import 'package:pisa/features/favorite_screen/model/favorite_model.dart';
import 'package:pisa/features/home_screen/model/cooking_step_model.dart';
import 'package:pisa/features/home_screen/model/ingredients_model.dart';

class RecipeModel {
  final int recipesId;
  final String recipesTitleKm;
  final String recipesTitleEn;
  final String recipesDescriptionKm;
  final String recipesDescriptionEn;
  final List<String> recipesImageUrl;
  final String recipesVideoUrl;
  final int recipesViewCounts;
  final String recipesDuration;
  // final int recipeCategoriesId;
  final CategoryModel recipeCategory;
  final List<IngredientsModel> ingredients;
  final List<CookingStepModel> cookingSteps;
  final List<FavoriteModel> favorites;
  // final List<>

  RecipeModel({
    required this.recipesId,
    required this.recipesTitleKm,
    required this.recipesTitleEn,
    required this.recipesDescriptionKm,
    required this.recipesDescriptionEn,
    required this.recipesImageUrl,
    required this.recipesVideoUrl,
    required this.recipesViewCounts,
    required this.recipesDuration,
    // required this.recipeCategoriesId,
    required this.recipeCategory,
    required this.ingredients,
    required this.cookingSteps,
    required this.favorites,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    List<String> parseImageUrls(dynamic imageUrlData) {
      if (imageUrlData is String) {
        try {
          final decoded = jsonDecode(imageUrlData);
          if (decoded is List) {
            return List<String>.from(decoded);
          }
          return [imageUrlData];
        } catch (e) {
          return [imageUrlData];
        }
      } else if (imageUrlData is List) {
        return List<String>.from(imageUrlData);
      }
      return [];
    }
    return RecipeModel(
      recipesId: int.tryParse(json['recipes_id'].toString()) ?? 0,
      recipesTitleKm: json['recipes_title_km'] ?? '',
      recipesTitleEn: json['recipes_title_en'] ?? '',
      recipesDescriptionKm: json['recipes_description_km'] ?? '',
      recipesDescriptionEn: json['recipes_description_en'] ?? '',
      recipesImageUrl: parseImageUrls(json['recipes_image_url']),
      recipesVideoUrl: json['recipes_video_url'] ?? '',
      recipesViewCounts: int.tryParse(json['recipes_view_counts'].toString()) ?? 0,
      recipesDuration: json['recipes_duration'] ?? '',
      // recipeCategoriesId: json['recipe_category'] != null
      //     ? json['recipe_category']['recipe_categories_id'] ?? 0
      //     : 0,
      recipeCategory: json['recipe_category'] != null
          ? CategoryModel.fromJson(json['recipe_category'])
          : CategoryModel(
        recipeCategoriesId: 0,
        recipeCategoriesKm: 'Unknown',
        recipeCategoriesEn: 'Unknown',
        imageUrl: null,
      ),
      ingredients: json['ingredients'] != null
          ? List<IngredientsModel>.from(
          (json['ingredients'] as List).map((x) => IngredientsModel.fromJson(x)))
          : [],
      cookingSteps: json['cooking_steps'] != null
          ? List<CookingStepModel>.from(
          (json['cooking_steps'] as List).map((x) => CookingStepModel.fromJson(x)))
          : [],
      favorites: json['favorites'] != null ? List<FavoriteModel>.from(
          (json['favorites'] as List).map((x) => FavoriteModel.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'recipes_id': recipesId,
      'recipes_title_km': recipesTitleKm,
      'recipes_title_en': recipesTitleEn,
      'recipes_description_km': recipesDescriptionKm,
      'recipes_description_en': recipesDescriptionEn,
      'recipes_image_url': jsonEncode(recipesImageUrl),
      'recipes_video_url': recipesVideoUrl,
      'recipes_view_counts': recipesViewCounts,
      'recipes_duration': recipesDuration,
      // 'recipe_category': {
      //   'recipe_categories_id': recipeCategoriesId,
      // },
      'recipe_category': recipeCategory.toJson(),
      'ingredients': List<dynamic>.from(ingredients.map((x) => x.toJson())),
      'cooking_steps': List<dynamic>.from(cookingSteps.map((x) => x.toJson())),
      'favorites': List<dynamic>.from(favorites.map((fav)=> fav.toJson())),
    };
  }
  factory RecipeModel.empty() {
    return RecipeModel(
      recipesId: 0,
      recipesTitleKm: '',
      recipesTitleEn: '',
      recipesDescriptionKm: '',
      recipesDescriptionEn: '',
      recipesImageUrl: [],
      recipesVideoUrl: '',
      recipesViewCounts: 0,
      recipesDuration: '',
      recipeCategory: CategoryModel(
        recipeCategoriesId: 0,
        recipeCategoriesKm: '',
        recipeCategoriesEn: '',
        imageUrl: null,
      ),
      ingredients: [],
      cookingSteps: [],
      favorites: [],
    );
  }
}
