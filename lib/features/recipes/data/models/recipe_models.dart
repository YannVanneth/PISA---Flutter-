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
      id: int.tryParse('${json['id'] ?? 0}') ?? 0,
      nameKm: json['name_km']?.toString() ?? '',
      nameEn: json['name_en']?.toString() ?? '',
      imageUrl: json['image_url']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name_km': nameKm,
        'name_en': nameEn,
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
      id: int.tryParse('${json['id'] ?? 0}') ?? 0,
      recipeId: int.tryParse('${json['recipe_id'] ?? 0}') ?? 0,
      nameEn: json['name_en']?.toString() ?? '',
      nameKm: json['name_km']?.toString() ?? '',
      quantity: json['quantity']?.toString() ?? '',
      unitEn: json['unit_en']?.toString() ?? '',
      unitKm: json['unit_km']?.toString() ?? '',
      imageUrl: json['image_url']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'recipe_id': recipeId,
        'name_en': nameEn,
        'name_km': nameKm,
        'quantity': quantity,
        'unit_en': unitEn,
        'unit_km': unitKm,
        'image_url': imageUrl,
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
      recipeId: int.tryParse('${json['recipe_id'] ?? 0}') ?? 0,
      stepNumber: int.tryParse('${json['step_number'] ?? 0}') ?? 0,
      instructionKm: json['instruction_km']?.toString() ?? '',
      instructionEn: json['instruction_en']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'recipe_id': recipeId,
        'step_number': stepNumber,
        'instruction_km': instructionKm,
        'instruction_en': instructionEn,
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
    if (raw is List) {
      return raw.map((e) => e.toString()).where((s) => s.isNotEmpty).toList();
    }
    if (raw is String && raw.isNotEmpty) {
      return [raw];
    }
    return const [];
  }

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      id: int.tryParse('${json['id'] ?? 0}') ?? 0,
      titleKm: json['title_km']?.toString() ?? '',
      titleEn: json['title_en']?.toString() ?? '',
      descriptionKm: json['description_km']?.toString() ?? '',
      descriptionEn: json['description_en']?.toString() ?? '',
      imageUrls: _parseImageUrls(json['image_urls']),
      videoUrl: json['video_url']?.toString() ?? '',
      viewCount: int.tryParse('${json['view_count'] ?? 0}') ?? 0,
      duration: json['duration']?.toString() ?? '',
      category: json['category'] is Map<String, dynamic>
          ? CategoryModel.fromJson(json['category'] as Map<String, dynamic>)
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
    return CommentModel(
      id: int.tryParse('${json['id'] ?? 0}') ?? 0,
      recipeId: int.tryParse('${json['recipe_id'] ?? 0}') ?? 0,
      author: UserModel.fromJson(
        (json['author'] as Map<String, dynamic>?) ?? const {},
      ),
      parentCommentId: json['parent_comment_id'] != null
          ? int.tryParse('${json['parent_comment_id']}')
          : null,
      reactCount: int.tryParse('${json['react_count'] ?? 0}') ?? 0,
      content: json['content']?.toString() ?? '',
      isLiked: json['is_liked'] == true,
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
      id: int.tryParse('${json['id'] ?? 0}') ?? 0,
      recipeId: int.tryParse('${json['recipe_id'] ?? 0}') ?? 0,
      ratingValue: int.tryParse('${json['user_rating'] ?? json['rating_value'] ?? 0}') ?? 0,
      averageRating: (json['average_rating'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
