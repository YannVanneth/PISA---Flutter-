import 'dart:convert';

import 'package:pisa/core/models/step_model.dart';

import 'Ingredient_models.dart';
import 'category_model.dart';

class RecipeModel {
  final int recipesId;
  final String recipesTitleKm;
  final String recipesTitleEn;
  final String recipesDescriptionKm;
  final String recipesDescriptionEn;
  final List<String> recipesImageURL;
  final String recipesVideoURL;
  final String? recipesCreatedBy;
  final int? recipesViewCounts;
  final String? recipesDuration;
  final int recipeCategoriesId;
  final String? createdAt;
  final String? updatedAt;
  final CategoryModel? category;
  final List<IngredientModel> ingredients;
  final List<CookingStepModel> cookingSteps;

  RecipeModel({
    required this.recipesId,
    required this.recipesTitleKm,
    required this.recipesTitleEn,
    required this.recipesDescriptionKm,
    required this.recipesDescriptionEn,
    required this.recipesImageURL,
    required this.recipesVideoURL,
    this.recipesCreatedBy,
    this.recipesViewCounts,
    this.recipesDuration,
    required this.recipeCategoriesId,
    this.createdAt,
    this.updatedAt,
    required this.category,
    required this.ingredients,
    required this.cookingSteps,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    final dynamic imageData = json['recipes_imageURL'] ?? json['recipes_image_url'];
    final dynamic videoData = json['recipes_videoURL'] ?? json['recipes_video_url'];
    List<String> _parseImageUrls(dynamic imageData) {
      if (imageData == null) return [];
      if (imageData is String) {
        try {
          return List<String>.from(jsonDecode(imageData));
        } catch (e) {
          return [imageData];
        }
      }
      if (imageData is List) {
        return List<String>.from(imageData);
      }
      return [];
    }
    String parseVideoUrl(dynamic videoData) {
      if (videoData == null) return '';
      return videoData.toString();
    }
    return RecipeModel(
      recipesId: json['recipes_id'] ?? 0,
      recipesTitleKm: json['recipes_title_km'] ?? '',
      recipesTitleEn: json['recipes_title_en'] ?? '',
      recipesDescriptionKm: json['recipes_description_km'] ?? '',
      recipesDescriptionEn: json['recipes_description_en'] ?? '',
      recipesImageURL: _parseImageUrls(imageData),
      recipesVideoURL: parseVideoUrl(videoData),
      recipesCreatedBy: json['recipes_created_by'] ?? '',
      recipesViewCounts: json['recipes_view_counts'] ?? 0,
      recipesDuration: json['recipes_duration'] ?? '',
      recipeCategoriesId: json['recipe_category']?['recipe_categories_id'] ?? 0,
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      category: json['category'] != null
          ? CategoryModel.fromJson(json['category'] as Map<String, dynamic>)
          : null,
      ingredients: (json['ingredients'] as List?)
              ?.map((ingredient) => IngredientModel.fromJson(ingredient))
              .toList() ??
          [],
      cookingSteps: (json['cooking_steps'] as List?)
              ?.map((step) => CookingStepModel.fromJson(step))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {

    return {
      'recipes_id': recipesId,
      'recipes_title_km': recipesTitleKm,
      'recipes_title_en': recipesTitleEn,
      'recipes_description_km': recipesDescriptionKm,
      'recipes_description_en': recipesDescriptionEn,
      'recipes_imageURL': recipesImageURL,
      'recipes_videoURL': recipesVideoURL,
      'recipes_created_by': recipesCreatedBy,
      'recipes_view_counts': recipesViewCounts,
      'recipes_duration': recipesDuration,
      'recipe_categories_id': recipeCategoriesId,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'category': category,
      'ingredients':
          ingredients.map((ingredient) => ingredient.toJson()).toList(),
      'cooking_steps': cookingSteps.map((step) => step.toJson()).toList(),
    };
  }
}

// import 'dart:convert';
//
// import 'package:pisa/core/models/step_model.dart';
//
// import 'Ingredient_models.dart';
// import 'category_model.dart';
//
// class RecipeModel {
//   final int recipesId;
//   final String recipesTitleKm;
//   final String recipesTitleEn;
//   final String recipesDescriptionKm;
//   final String recipesDescriptionEn;
//   final List<String> recipesImageURL;
//   final String recipesVideoURL;
//   final String? recipesCreatedBy;
//   final int? recipesViewCounts;
//   final String? recipesDuration;
//   final int recipeCategoriesId;
//   final String? createdAt;
//   final String? updatedAt;
//   final CategoryModel? category;
//   final List<IngredientModel> ingredients;
//   final List<CookingStepModel> cookingSteps;
//
//   RecipeModel({
//     required this.recipesId,
//     required this.recipesTitleKm,
//     required this.recipesTitleEn,
//     required this.recipesDescriptionKm,
//     required this.recipesDescriptionEn,
//     required this.recipesImageURL,
//     required this.recipesVideoURL,
//     this.recipesCreatedBy,
//     this.recipesViewCounts,
//     this.recipesDuration,
//     required this.recipeCategoriesId,
//     this.createdAt,
//     this.updatedAt,
//     required this.category,
//     required this.ingredients,
//     required this.cookingSteps,
//   });
//
//   factory RecipeModel.fromJson(Map<String, dynamic> json) {
//     List<String> _parseImageUrls(dynamic imageData) {
//       if (imageData == null) return [];
//       if (imageData is String) {
//         try {
//           return List<String>.from(jsonDecode(imageData));
//         } catch (e) {
//           return [imageData];
//         }
//       }
//       if (imageData is List) {
//         return List<String>.from(imageData);
//       }
//       return [];
//     }
//     return RecipeModel(
//       recipesId: json['recipes_id'] ?? 0,
//       recipesTitleKm: json['recipes_title_km'] ?? '',
//       recipesTitleEn: json['recipes_title_en'] ?? '',
//       recipesDescriptionKm: json['recipes_description_km'] ?? '',
//       recipesDescriptionEn: json['recipes_description_en'] ?? '',
//       recipesImageURL: _parseImageUrls(json['recipes_imageURL']),
//       recipesVideoURL: json['recipes_videoURL'] ?? '',
//       recipesCreatedBy: json['recipes_created_by'] ?? '',
//       recipesViewCounts: json['recipes_view_counts'] ?? 0,
//       recipesDuration: json['recipes_duration'] ?? '',
//       recipeCategoriesId: json['recipe_categories_id'] ?? 0,
//       createdAt: json['created_at'] ?? '',
//       updatedAt: json['updated_at'] ?? '',
//       category: json['category'] != null
//           ? CategoryModel.fromJson(json['category'] as Map<String, dynamic>)
//           : null,
//       ingredients: (json['ingredients'] as List?)
//               ?.map((ingredient) => IngredientModel.fromJson(ingredient))
//               .toList() ??
//           [],
//       cookingSteps: (json['cooking_steps'] as List?)
//               ?.map((step) => CookingStepModel.fromJson(step))
//               .toList() ??
//           [],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//
//     return {
//       'recipes_id': recipesId,
//       'recipes_title_km': recipesTitleKm,
//       'recipes_title_en': recipesTitleEn,
//       'recipes_description_km': recipesDescriptionKm,
//       'recipes_description_en': recipesDescriptionEn,
//       'recipes_imageURL': recipesImageURL,
//       'recipes_videoURL': recipesVideoURL,
//       'recipes_created_by': recipesCreatedBy,
//       'recipes_view_counts': recipesViewCounts,
//       'recipes_duration': recipesDuration,
//       'recipe_categories_id': recipeCategoriesId,
//       'created_at': createdAt,
//       'updated_at': updatedAt,
//       'category': category,
//       'ingredients':
//           ingredients.map((ingredient) => ingredient.toJson()).toList(),
//       'cooking_steps': cookingSteps.map((step) => step.toJson()).toList(),
//     };
//   }
// }

