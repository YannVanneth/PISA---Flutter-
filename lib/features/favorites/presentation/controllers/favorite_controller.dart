import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:pisa/features/favorites/domain/entities/favorite_entity.dart';
import 'package:pisa/features/favorites/domain/repositories/favorite_repository.dart';

class FavoriteController extends GetxController {
  final FavoriteRepository repository;

  FavoriteController({required this.repository});

  final RxList<FavoriteEntity> favorites = <FavoriteEntity>[].obs;
  final RxMap<int, bool> favoriteIds = <int, bool>{}.obs;
  final RxBool isLoading = false.obs;

  bool isFavorite(int recipeId) => favoriteIds[recipeId] == true;

  Future<void> loadFavorites(int profileId) async {
    isLoading.value = true;
    try {
      final list = await repository.getFavorites(profileId);
      favorites.assignAll(list);
      favoriteIds
        ..clear()
        ..addEntries(list.map((e) => MapEntry(e.recipeId, e.isFavorite)));
    } catch (e) {
      debugPrint('FavoriteController loadFavorites error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleFavorite({
    required int recipeId,
    required int profileId,
  }) async {
    final previous = isFavorite(recipeId);
    favoriteIds[recipeId] = !previous;

    try {
      final ok = previous
          ? await repository.removeFavorite(
              recipeId: recipeId,
              profileId: profileId,
            )
          : await repository.addFavorite(
              recipeId: recipeId,
              profileId: profileId,
            );

      if (!ok) {
        favoriteIds[recipeId] = previous;
        return;
      }

      if (previous) {
        favorites.removeWhere((item) => item.recipeId == recipeId);
      } else {
        await loadFavorites(profileId);
      }
    } catch (e) {
      favoriteIds[recipeId] = previous;
      debugPrint('FavoriteController toggleFavorite error: $e');
    }
  }
}
