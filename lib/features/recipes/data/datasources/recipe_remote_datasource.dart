import 'package:dio/dio.dart';
import 'package:pisa/core/error/exceptions.dart';
import 'package:pisa/core/network/api_client.dart';
import 'package:pisa/features/recipes/data/models/recipe_models.dart';

class RecipeRemoteDataSource {
  final ApiClient _api;

  RecipeRemoteDataSource({ApiClient? api}) : _api = api ?? ApiClient.instance;

  List<RecipeModel> _parseRecipeList(dynamic body) {
    final list = body is Map && body['data'] is List
        ? body['data'] as List
        : (body is List ? body : const []);
    final seen = <int>{};
    final result = <RecipeModel>[];
    for (final item in list.whereType<Map<String, dynamic>>()) {
      final model = RecipeModel.fromJson(item);
      if (seen.add(model.id)) {
        result.add(model);
      }
    }
    return result;
  }

  Future<List<RecipeModel>> getRecipes({
    int page = 1,
    int perPage = 10,
    int? categoryId,
    String? sortRating,
  }) async {
    try {
      final response = await _api.dio.get(
        '/v1/recipes',
        queryParameters: {
          'page': page,
          'per_page': perPage,
          if (categoryId != null && categoryId > 0) 'category_id': categoryId,
          if (sortRating == 'desc') 'sort': 'rating',
        },
      );

      if (response.statusCode != 200) {
        throw ServerException(
          'Failed to load recipes',
          statusCode: response.statusCode,
        );
      }

      return _parseRecipeList(response.data);
    } on DioException catch (e) {
      throw ServerException(
        e.message ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<List<RecipeModel>> searchAll(
    String query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _api.dio.get(
      '/v1/recipes',
      queryParameters: {'q': query, 'per_page': 50},
      cancelToken: cancelToken,
    );
    return _parseRecipeList(response.data);
  }

  Future<List<RecipeModel>> searchByName(
    String query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _api.dio.get(
      '/v1/recipes',
      queryParameters: {'name': query, 'per_page': 50},
      cancelToken: cancelToken,
    );
    return _parseRecipeList(response.data);
  }

  Future<List<RecipeModel>> searchByCategory(
    String category, {
    CancelToken? cancelToken,
  }) async {
    final response = await _api.dio.get(
      '/v1/recipes',
      queryParameters: {'category': category, 'per_page': 50},
      cancelToken: cancelToken,
    );
    return _parseRecipeList(response.data);
  }

  Future<List<RecipeModel>> searchByIngredients(
    List<String> ingredients, {
    CancelToken? cancelToken,
  }) async {
    final response = await _api.dio.get(
      '/v1/recipes',
      queryParameters: {
        'ingredients': ingredients.join(','),
        'per_page': 50,
      },
      cancelToken: cancelToken,
    );
    return _parseRecipeList(response.data);
  }

  Future<List<CategoryModel>> getCategories() async {
    final response = await _api.dio.get('/v1/categories');
    final body = response.data;
    final list = body is Map && body['data'] is List ? body['data'] as List : const [];
    final seen = <String>{};
    final result = <CategoryModel>[];
    for (final item in list.whereType<Map<String, dynamic>>()) {
      final model = CategoryModel.fromJson(item);
      if (seen.add('${model.nameEn}|${model.nameKm}')) {
        result.add(model);
      }
    }
    return result;
  }

  Future<List<IngredientModel>> getIngredients() async {
    final response = await _api.dio.get('/v1/ingredients');
    final body = response.data;
    final list = body is Map && body['data'] is List ? body['data'] as List : const [];
    final seen = <String>{};
    final result = <IngredientModel>[];
    for (final item in list.whereType<Map<String, dynamic>>()) {
      final model = IngredientModel.fromJson(item);
      if (seen.add('${model.nameEn}|${model.nameKm}')) {
        result.add(model);
      }
    }
    return result;
  }

  Future<List<CommentModel>> getComments(int recipeId) async {
    final response = await _api.dio.get('/v1/recipes/$recipeId/comments');
    final body = response.data;
    if (body is Map && body['data'] is List) {
      return (body['data'] as List)
          .whereType<Map<String, dynamic>>()
          .map(CommentModel.fromJson)
          .toList();
    }
    return const [];
  }

  Future<void> postComment({
    required int recipeId,
    required String content,
    int? parentCommentId,
  }) async {
    await _api.dio.post(
      '/v1/recipes/$recipeId/comments',
      data: {
        'content': content,
        'parent_comment_id': ?parentCommentId,
      },
    );
  }

  Future<bool> toggleCommentReaction({
    required int commentId,
    required bool isLiked,
  }) async {
    final response = await _api.dio.put(
      '/v1/comments/$commentId/reaction',
      data: {'is_liked': isLiked},
    );
    return response.statusCode == 200;
  }

  Future<void> submitRating({
    required int recipeId,
    required int profileId,
    required int ratingValue,
  }) async {
    await _api.dio.put(
      '/v1/recipes/$recipeId/rating',
      data: {'rating_value': ratingValue},
    );
  }

  Future<double> getAverageRating(int recipeId) async {
    final response = await _api.dio.get('/v1/recipes/$recipeId/rating');
    final body = response.data;
    if (body is Map &&
        body['data'] is Map &&
        body['data']['average_rating'] is num) {
      return (body['data']['average_rating'] as num).toDouble();
    }
    return 0.0;
  }
}
