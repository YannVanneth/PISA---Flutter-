import 'package:pisa/features/favorites/domain/entities/favorite_entity.dart';

abstract class FavoriteRepository {
  Future<List<FavoriteEntity>> getFavorites(int profileId);

  Future<bool> addFavorite({required int recipeId, required int profileId});

  Future<bool> removeFavorite({required int recipeId, required int profileId});
}
