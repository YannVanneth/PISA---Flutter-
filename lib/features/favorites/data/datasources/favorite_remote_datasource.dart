import 'package:pisa/core/network/api_client.dart';
import 'package:pisa/features/favorites/domain/entities/favorite_entity.dart';
import 'package:pisa/features/recipes/data/models/recipe_models.dart';

class FavoriteRemoteDataSource {
  final ApiClient _api;

  FavoriteRemoteDataSource({ApiClient? api})
      : _api = api ?? ApiClient.instance;

  Future<List<FavoriteEntity>> getFavorites(int profileId) async {
    final response = await _api.dio.get(
      '/v1/favorite/profile',
      queryParameters: {
        'per_page': 50,
        'page': 1,
        'profile_id': profileId,
      },
    );

    final data = response.data;
    if (response.statusCode == 200 && data is Map && data['data'] is List) {
      return (data['data'] as List).whereType<Map<String, dynamic>>().map((e) {
        final rawRecipe = e['recipe'];
        final recipeMap = rawRecipe is Map<String, dynamic>
            ? rawRecipe
            : (rawRecipe is List &&
                    rawRecipe.isNotEmpty &&
                    rawRecipe.first is Map<String, dynamic>
                ? rawRecipe.first as Map<String, dynamic>
                : const <String, dynamic>{});

        return FavoriteEntity(
          id: int.tryParse('${e['recipes_favorite_id'] ?? 0}') ?? 0,
          recipeId: int.tryParse('${e['recipes_id'] ?? 0}') ?? 0,
          profileId: int.tryParse('${e['profile_id'] ?? 0}') ?? 0,
          isFavorite: e['favorite_status'] == 1,
          recipe: RecipeModel.fromJson(recipeMap),
        );
      }).toList();
    }
    return const [];
  }

  Future<bool> addFavorite({
    required int recipeId,
    required int profileId,
  }) async {
    final response = await _api.dio.post(
      '/v1/favorite/add',
      data: {
        'recipes_id': recipeId,
        'profile_id': profileId,
        'favorite_status': 1,
      },
    );
    return response.statusCode == 200 || response.statusCode == 201;
  }

  Future<bool> removeFavorite({
    required int recipeId,
    required int profileId,
  }) async {
    final response = await _api.dio.delete(
      '/v1/favorite/remove',
      data: {'recipes_id': recipeId, 'profile_id': profileId},
    );
    return response.statusCode == 200;
  }
}
