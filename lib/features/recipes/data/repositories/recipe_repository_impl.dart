import 'package:dio/dio.dart';
import 'package:pisa/features/recipes/data/datasources/recipe_remote_datasource.dart';
import 'package:pisa/features/recipes/domain/entities/recipe_entities.dart';
import 'package:pisa/features/recipes/domain/repositories/recipe_repository.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  final RecipeRemoteDataSource _remote;

  RecipeRepositoryImpl({RecipeRemoteDataSource? remote})
      : _remote = remote ?? RecipeRemoteDataSource();

  @override
  Future<List<RecipeEntity>> getRecipes({
    int page = 1,
    int perPage = 10,
    int? categoryId,
    String? sortRating,
  }) =>
      _remote.getRecipes(
        page: page,
        perPage: perPage,
        categoryId: categoryId,
        sortRating: sortRating,
      );

  @override
  Future<List<RecipeEntity>> searchAll(
    String query, {
    CancelToken? cancelToken,
  }) =>
      _remote.searchAll(query, cancelToken: cancelToken);

  @override
  Future<List<RecipeEntity>> searchByName(
    String query, {
    CancelToken? cancelToken,
  }) =>
      _remote.searchByName(query, cancelToken: cancelToken);

  @override
  Future<List<RecipeEntity>> searchByCategory(
    String category, {
    CancelToken? cancelToken,
  }) =>
      _remote.searchByCategory(category, cancelToken: cancelToken);

  @override
  Future<List<RecipeEntity>> searchByIngredients(
    List<String> ingredients, {
    CancelToken? cancelToken,
  }) =>
      _remote.searchByIngredients(ingredients, cancelToken: cancelToken);

  @override
  Future<List<CategoryEntity>> getCategories() => _remote.getCategories();

  @override
  Future<List<IngredientEntity>> getIngredients() => _remote.getIngredients();

  @override
  Future<List<CommentEntity>> getComments(int recipeId) =>
      _remote.getComments(recipeId);

  @override
  Future<void> postComment({
    required int recipeId,
    required String content,
    int? parentCommentId,
  }) =>
      _remote.postComment(
        recipeId: recipeId,
        content: content,
        parentCommentId: parentCommentId,
      );

  @override
  Future<bool> toggleCommentReaction({
    required int commentId,
    required bool isLiked,
  }) =>
      _remote.toggleCommentReaction(commentId: commentId, isLiked: isLiked);

  @override
  Future<void> submitRating({
    required int recipeId,
    required int profileId,
    required int ratingValue,
  }) =>
      _remote.submitRating(
        recipeId: recipeId,
        profileId: profileId,
        ratingValue: ratingValue,
      );

  @override
  Future<double> getAverageRating(int recipeId) =>
      _remote.getAverageRating(recipeId);
}
