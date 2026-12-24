import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:pisa/core/error/exceptions.dart';
import 'package:pisa/core/network/api_client.dart';
import 'package:pisa/features/recipes/data/models/recipe_models.dart';

class RecipeRemoteDataSource {
  final ApiClient _api;

  RecipeRemoteDataSource({ApiClient? api}) : _api = api ?? ApiClient.instance;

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
          'sort_rating': ?sortRating,
        },
        options: Options(responseType: ResponseType.plain),
      );

      if (response.statusCode != 200) {
        throw ServerException(
          'Failed to load recipes',
          statusCode: response.statusCode,
        );
      }

      final raw = response.data.toString();
      final decoded = _safeDecodeJson(raw);
      if (decoded is Map<String, dynamic> && decoded['data'] is List) {
        return (decoded['data'] as List)
            .whereType<Map<String, dynamic>>()
            .map(RecipeModel.fromJson)
            .toList();
      }
      return const [];
    } on DioException catch (e) {
      throw ServerException(
        e.message ?? 'Network error',
        statusCode: e.response?.statusCode,
      );
    }
  }

  dynamic _safeDecodeJson(String raw) {
    try {
      return jsonDecode(raw);
    } catch (_) {
      final cleaned = raw
          .replaceAll(RegExp(r'\\u[0-9a-fA-F]{1,3}(?![0-9a-fA-F])'), '')
          .replaceAll(RegExp(r'",\s*}'), '"}')
          .replaceAll(RegExp(r'",\s*]'), '"]');
      return jsonDecode(cleaned);
    }
  }

  List<RecipeModel> _parseRecipeList(dynamic data) {
    final list = data is List
        ? data
        : (data is Map && data['data'] is List ? data['data'] as List : const []);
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

  Future<List<RecipeModel>> searchAll(
    String query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _api.dio.get(
      '/v1/search',
      queryParameters: {'ingredients': query},
      cancelToken: cancelToken,
    );
    return _parseRecipeList(response.data);
  }

  Future<List<RecipeModel>> searchByName(
    String query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _api.dio.get(
      '/v1/search/recipes',
      queryParameters: {'recipeName': query},
      cancelToken: cancelToken,
    );
    return _parseRecipeList(response.data);
  }

  Future<List<RecipeModel>> searchByCategory(
    String category, {
    CancelToken? cancelToken,
  }) async {
    final response = await _api.dio.get(
      '/v1/search/categoryies',
      queryParameters: {'category': category},
      cancelToken: cancelToken,
    );
    return _parseRecipeList(response.data);
  }

  Future<List<RecipeModel>> searchByIngredients(
    List<String> ingredients, {
    CancelToken? cancelToken,
  }) async {
    final response = await _api.dio.get(
      '/v1/search/ingredients',
      queryParameters: {'ingredients': ingredients},
      cancelToken: cancelToken,
    );
    return _parseRecipeList(response.data);
  }

  Future<List<CategoryModel>> getCategories() async {
    final response = await _api.dio.get('/v1/recipeCategories');
    if (response.data is! List) return const [];
    final seen = <String>{};
    final result = <CategoryModel>[];
    for (final item in (response.data as List).whereType<Map<String, dynamic>>()) {
      final model = CategoryModel.fromJson(item);
      if (seen.add('${model.nameEn}|${model.nameKm}')) {
        result.add(model);
      }
    }
    return result;
  }

  Future<List<IngredientModel>> getIngredients() async {
    final response = await _api.dio.get('/v1/ingredients');
    if (response.data is! List) return const [];
    final seen = <String>{};
    final result = <IngredientModel>[];
    for (final item in (response.data as List).whereType<Map<String, dynamic>>()) {
      final model = IngredientModel.fromJson(item);
      if (seen.add('${model.nameEn}|${model.nameKm}')) {
        result.add(model);
      }
    }
    return result;
  }

  Future<List<CommentModel>> getComments(int recipeId) async {
    final response = await _api.dio.get(
      '/v1/comment/index',
      queryParameters: {'recipe_id': recipeId},
    );
    final data = response.data;
    if (data is Map && data['data'] is List) {
      return (data['data'] as List)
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
      '/v1/comment/handleComment',
      data: {
        'recipes_id': recipeId,
        'contents': content,
        'parent_comment_id': ?parentCommentId,
      },
    );
  }

  Future<bool> toggleCommentReaction({
    required int commentId,
    required bool isLiked,
  }) async {
    final response = await _api.dio.post(
      '/v1/comment/reaction',
      data: {
        'comment_id': commentId,
        'is_liked': isLiked,
      },
    );
    return response.statusCode == 200;
  }

  Future<void> submitRating({
    required int recipeId,
    required int profileId,
    required int ratingValue,
  }) async {
    await _api.dio.post(
      '/v1/set-rating/ratings',
      queryParameters: {
        'recipes_id': recipeId,
        'profile_id': profileId,
        'rating_value': ratingValue,
      },
    );
  }

  Future<double> getAverageRating(int recipeId) async {
    final response = await _api.dio.get(
      '/v1/set-rating/show-by-recipe/',
      queryParameters: {'recipes_id': recipeId},
    );
    final data = response.data;
    if (data is Map && data['average_rating'] is num) {
      return (data['average_rating'] as num).toDouble();
    }
    return 0.0;
  }
}
