import 'package:pisa/features/favorites/data/datasources/favorite_remote_datasource.dart';
import 'package:pisa/features/favorites/domain/entities/favorite_entity.dart';
import 'package:pisa/features/favorites/domain/repositories/favorite_repository.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteRemoteDataSource _remote;

  FavoriteRepositoryImpl({FavoriteRemoteDataSource? remote})
      : _remote = remote ?? FavoriteRemoteDataSource();

  @override
  Future<List<FavoriteEntity>> getFavorites(int profileId) =>
      _remote.getFavorites(profileId);

  @override
  Future<bool> addFavorite({
    required int recipeId,
    required int profileId,
  }) =>
      _remote.addFavorite(recipeId: recipeId, profileId: profileId);

  @override
  Future<bool> removeFavorite({
    required int recipeId,
    required int profileId,
  }) =>
      _remote.removeFavorite(recipeId: recipeId, profileId: profileId);
}
