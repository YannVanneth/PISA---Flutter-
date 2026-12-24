import 'package:pisa/features/recipes/domain/entities/recipe_entities.dart';

class FavoriteEntity {
  final int id;
  final int recipeId;
  final int profileId;
  final bool isFavorite;
  final RecipeEntity recipe;

  const FavoriteEntity({
    required this.id,
    required this.recipeId,
    required this.profileId,
    required this.isFavorite,
    required this.recipe,
  });
}
