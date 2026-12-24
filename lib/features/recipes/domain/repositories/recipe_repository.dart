import 'package:dio/dio.dart';
import 'package:pisa/features/recipes/domain/entities/recipe_entities.dart';

abstract class RecipeRepository {
  Future<List<RecipeEntity>> getRecipes({
    int page = 1,
    int perPage = 10,
    int? categoryId,
    String? sortRating,
  });

  Future<List<RecipeEntity>> searchAll(String query, {CancelToken? cancelToken});

  Future<List<RecipeEntity>> searchByName(String query, {CancelToken? cancelToken});

  Future<List<RecipeEntity>> searchByCategory(
    String category, {
    CancelToken? cancelToken,
  });

  Future<List<RecipeEntity>> searchByIngredients(
    List<String> ingredients, {
    CancelToken? cancelToken,
  });

  Future<List<CategoryEntity>> getCategories();

  Future<List<IngredientEntity>> getIngredients();

  Future<List<CommentEntity>> getComments(int recipeId);

  Future<void> postComment({
    required int recipeId,
    required String content,
    int? parentCommentId,
  });

  Future<bool> toggleCommentReaction({
    required int commentId,
    required bool isLiked,
  });

  Future<void> submitRating({
    required int recipeId,
    required int profileId,
    required int ratingValue,
  });

  Future<double> getAverageRating(int recipeId);
}
