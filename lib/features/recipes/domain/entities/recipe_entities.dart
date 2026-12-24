import 'package:pisa/features/auth/domain/entities/user_entity.dart';

class CategoryEntity {
  final int id;
  final String nameKm;
  final String nameEn;
  final String? imageUrl;

  const CategoryEntity({
    required this.id,
    required this.nameKm,
    required this.nameEn,
    this.imageUrl,
  });

  String localizedName(bool isKhmer) =>
      isKhmer && nameKm.isNotEmpty ? nameKm : nameEn;
}

class IngredientEntity {
  final int id;
  final int recipeId;
  final String nameEn;
  final String nameKm;
  final String quantity;
  final String unitEn;
  final String unitKm;
  final String imageUrl;

  const IngredientEntity({
    required this.id,
    required this.recipeId,
    required this.nameEn,
    required this.nameKm,
    required this.quantity,
    required this.unitEn,
    required this.unitKm,
    required this.imageUrl,
  });

  String localizedName(bool isKhmer) =>
      isKhmer && nameKm.isNotEmpty ? nameKm : nameEn;

  String localizedUnit(bool isKhmer) =>
      isKhmer && unitKm.isNotEmpty ? unitKm : unitEn;
}

class CookingStepEntity {
  final int recipeId;
  final int stepNumber;
  final String instructionKm;
  final String instructionEn;

  const CookingStepEntity({
    required this.recipeId,
    required this.stepNumber,
    required this.instructionKm,
    required this.instructionEn,
  });

  String localizedInstruction(bool isKhmer) =>
      isKhmer && instructionKm.isNotEmpty ? instructionKm : instructionEn;
}

class RecipeEntity {
  final int id;
  final String titleKm;
  final String titleEn;
  final String descriptionKm;
  final String descriptionEn;
  final List<String> imageUrls;
  final String videoUrl;
  final int viewCount;
  final String duration;
  final CategoryEntity category;
  final List<IngredientEntity> ingredients;
  final List<CookingStepEntity> cookingSteps;

  const RecipeEntity({
    required this.id,
    required this.titleKm,
    required this.titleEn,
    required this.descriptionKm,
    required this.descriptionEn,
    required this.imageUrls,
    required this.videoUrl,
    required this.viewCount,
    required this.duration,
    required this.category,
    required this.ingredients,
    required this.cookingSteps,
  });

  String? get primaryImageUrl => imageUrls.isNotEmpty ? imageUrls.first : null;

  String localizedTitle(bool isKhmer) =>
      isKhmer && titleKm.isNotEmpty ? titleKm : titleEn;

  String localizedDescription(bool isKhmer) =>
      isKhmer && descriptionKm.isNotEmpty ? descriptionKm : descriptionEn;
}

class CommentEntity {
  final int id;
  final int recipeId;
  final UserEntity author;
  final int? parentCommentId;
  final int reactCount;
  final String content;
  final bool isLiked;
  final DateTime timestamp;
  final List<CommentEntity> replies;

  const CommentEntity({
    required this.id,
    required this.recipeId,
    required this.author,
    this.parentCommentId,
    this.reactCount = 0,
    required this.content,
    this.isLiked = false,
    required this.timestamp,
    this.replies = const [],
  });

  CommentEntity copyWith({
    int? reactCount,
    bool? isLiked,
    List<CommentEntity>? replies,
  }) {
    return CommentEntity(
      id: id,
      recipeId: recipeId,
      author: author,
      parentCommentId: parentCommentId,
      reactCount: reactCount ?? this.reactCount,
      content: content,
      isLiked: isLiked ?? this.isLiked,
      timestamp: timestamp,
      replies: replies ?? this.replies,
    );
  }
}

class RatingEntity {
  final int id;
  final int recipeId;
  final int ratingValue;
  final double averageRating;

  const RatingEntity({
    required this.id,
    required this.recipeId,
    required this.ratingValue,
    required this.averageRating,
  });
}
