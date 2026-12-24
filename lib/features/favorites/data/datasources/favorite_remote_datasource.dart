import 'package:pisa/core/network/api_client.dart';
import 'package:pisa/features/favorites/domain/entities/favorite_entity.dart';
import 'package:pisa/features/recipes/data/models/recipe_models.dart';

class FavoriteRemoteDataSource {
  final ApiClient _api;

  FavoriteRemoteDataSource({ApiClient? api})
      : _api = api ?? ApiClient.instance;

  Future<List<FavoriteEntity>> getFavorites(int profileId) async {
    final response = await _api.dio.get('/v1/favorites');

    final body = response.data;
    if (response.statusCode == 200 && body is Map && body['data'] is List) {
      return (body['data'] as List).whereType<Map<String, dynamic>>().map((e) {
        final rawRecipe = e['recipe'];
        final recipeMap = rawRecipe is Map<String, dynamic>
            ? rawRecipe
            : const <String, dynamic>{};

        return FavoriteEntity(
          id: int.tryParse('${e['id'] ?? 0}') ?? 0,
          recipeId: int.tryParse('${e['recipe_id'] ?? 0}') ?? 0,
          profileId: int.tryParse('${e['user_id'] ?? 0}') ?? 0,
          isFavorite: true,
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
      '/v1/favorites',
      data: {'recipe_id': recipeId},
    );
    return response.statusCode == 200 || response.statusCode == 201;
  }

  Future<bool> removeFavorite({
    required int recipeId,
    required int profileId,
  }) async {
    final response = await _api.dio.delete('/v1/favorites/$recipeId');
    return response.statusCode == 204 || response.statusCode == 200;
  }
}
