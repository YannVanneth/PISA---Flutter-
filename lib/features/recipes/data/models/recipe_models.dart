import 'dart:convert';

import 'package:pisa/features/auth/data/models/user_model.dart';
import 'package:pisa/features/recipes/domain/entities/recipe_entities.dart';

class CategoryModel extends CategoryEntity {
  const CategoryModel({
    required super.id,
    required super.nameKm,
    required super.nameEn,
    super.imageUrl,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: int.tryParse('${json['recipe_categories_id'] ?? 0}') ?? 0,
      nameKm: json['recipe_categories_km']?.toString() ?? '',
      nameEn: json['recipe_categories_en']?.toString() ?? '',
      imageUrl: json['image_url']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'recipe_categories_id': id,
        'recipe_categories_km': nameKm,
        'recipe_categories_en': nameEn,
        'image_url': imageUrl,
      };
}

class IngredientModel extends IngredientEntity {
  const IngredientModel({
    required super.id,
    required super.recipeId,
    required super.nameEn,
    required super.nameKm,
    required super.quantity,
    required super.unitEn,
    required super.unitKm,
    required super.imageUrl,
  });

  factory IngredientModel.fromJson(Map<String, dynamic> json) {
    return IngredientModel(
      id: int.tryParse('${json['ingredients_id'] ?? 0}') ?? 0,
      recipeId: int.tryParse('${json['recipes_id'] ?? 0}') ?? 0,
      nameEn: json['ingredients_name_en']?.toString() ?? '',
      nameKm: json['ingredients_name_km']?.toString() ?? '',
      quantity: json['ingredients_quantity']?.toString() ?? '',
      unitEn: json['ingredients_unit_en']?.toString() ?? '',
      unitKm: json['ingredients_unit_km']?.toString() ?? '',
      imageUrl: json['ingredients_image_url']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'ingredients_id': id,
        'recipes_id': recipeId,
        'ingredients_name_en': nameEn,
        'ingredients_name_km': nameKm,
        'ingredients_quantity': quantity,
        'ingredients_unit_en': unitEn,
        'ingredients_unit_km': unitKm,
        'ingredients_image_url': imageUrl,
      };
}

class CookingStepModel extends CookingStepEntity {
  const CookingStepModel({
    required super.recipeId,
    required super.stepNumber,
    required super.instructionKm,
    required super.instructionEn,
  });

  factory CookingStepModel.fromJson(Map<String, dynamic> json) {
    return CookingStepModel(
      recipeId: int.tryParse('${json['recipes_id'] ?? 0}') ?? 0,
      stepNumber: int.tryParse('${json['steps_number'] ?? 0}') ?? 0,
      instructionKm: json['cooking_instruction_km']?.toString() ?? '',
      instructionEn: json['cooking_instruction_en']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'recipes_id': recipeId,
        'steps_number': stepNumber,
        'cooking_instruction_km': instructionKm,
        'cooking_instruction_en': instructionEn,
      };
}

class RecipeModel extends RecipeEntity {
  const RecipeModel({
    required super.id,
    required super.titleKm,
    required super.titleEn,
    required super.descriptionKm,
    required super.descriptionEn,
    required super.imageUrls,
    required super.videoUrl,
    required super.viewCount,
    required super.duration,
    required super.category,
    required super.ingredients,
    required super.cookingSteps,
  });

  static List<String> _parseImageUrls(dynamic raw) {
    if (raw is String && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          return decoded.map((e) => e.toString()).where((s) => s.isNotEmpty).toList();
        }
      } catch (_) {
        return [raw];
      }
      return [raw];
    } else if (raw is List) {
      return raw.map((e) => e.toString()).where((s) => s.isNotEmpty).toList();
    }
    return const [];
  }

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      id: int.tryParse('${json['recipes_id'] ?? 0}') ?? 0,
      titleKm: json['recipes_title_km']?.toString() ?? '',
      titleEn: json['recipes_title_en']?.toString() ?? '',
      descriptionKm: json['recipes_description_km']?.toString() ?? '',
      descriptionEn: json['recipes_description_en']?.toString() ?? '',
      imageUrls: _parseImageUrls(json['recipes_image_url']),
      videoUrl: json['recipes_video_url']?.toString() ?? '',
      viewCount: int.tryParse('${json['recipes_view_counts'] ?? 0}') ?? 0,
      duration: json['recipes_duration']?.toString() ?? '',
      category: json['recipe_category'] is Map<String, dynamic>
          ? CategoryModel.fromJson(json['recipe_category'] as Map<String, dynamic>)
          : const CategoryModel(id: 0, nameKm: '', nameEn: ''),
      ingredients: (json['ingredients'] as List?)
              ?.whereType<Map<String, dynamic>>()
              .map(IngredientModel.fromJson)
              .toList() ??
          const [],
      cookingSteps: (json['cooking_steps'] as List?)
              ?.whereType<Map<String, dynamic>>()
              .map(CookingStepModel.fromJson)
              .toList() ??
          const [],
    );
  }
}

class CommentModel extends CommentEntity {
  const CommentModel({
    required super.id,
    required super.recipeId,
    required super.author,
    super.parentCommentId,
    super.reactCount,
    required super.content,
    super.isLiked,
    required super.timestamp,
    super.replies,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    int? parentId;
    final rawParent = json['parent_comment_id'];
    if (rawParent is Map<String, dynamic>) {
      parentId = int.tryParse('${rawParent['users_comment_id'] ?? ''}');
    } else if (rawParent != null) {
      parentId = int.tryParse('$rawParent');
    }

    return CommentModel(
      id: int.tryParse('${json['users_comment_id'] ?? 0}') ?? 0,
      recipeId: int.tryParse('${json['recipes_id'] ?? 0}') ?? 0,
      author: UserModel.fromJson(
        (json['profile_id'] as Map<String, dynamic>?) ?? const {},
      ),
      parentCommentId: parentId,
      reactCount: int.tryParse('${json['react_count'] ?? 0}') ?? 0,
      content: json['contents']?.toString() ?? '',
      isLiked: json['is_liked'] == true || json['is_liked'] == 1,
      timestamp: DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
      replies: (json['replies'] as List?)
              ?.whereType<Map<String, dynamic>>()
              .map(CommentModel.fromJson)
              .toList() ??
          const [],
    );
  }
}

class RatingModel extends RatingEntity {
  const RatingModel({
    required super.id,
    required super.recipeId,
    required super.ratingValue,
    required super.averageRating,
  });

  factory RatingModel.fromJson(Map<String, dynamic> json) {
    return RatingModel(
      id: int.tryParse('${json['recipes_rating_id'] ?? 0}') ?? 0,
      recipeId: int.tryParse('${json['recipes_id'] ?? 0}') ?? 0,
      ratingValue: int.tryParse('${json['rating_value'] ?? 0}') ?? 0,
      averageRating: (json['average_rating'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
