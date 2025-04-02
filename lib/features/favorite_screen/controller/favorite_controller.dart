import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pisa/features/favorite_screen/model/favorite_model.dart';
import 'package:pisa/features/home_screen/model/user_model.dart';

import '../../../core/constants/pisa_server.dart';
import '../../home_screen/model/recipe_model.dart';

class FavoriteController extends GetxController {
  var imageUrl =
      'https://www.siemreap.net/wp-content/uploads/2023/05/Butterfly-Pea-Restaurant.jpeg.webp'
          .obs;
  var name = 'អាម៉ុកត្រីផ្លាធូ'.obs;
  var padding = 16.0.obs;
  var description =
      'មុខម្ហូបដែលមានរស់ជាតិឈ្ងុយឆ្ងាញ់មួយនៅក្នុងប្រទេសកម្ពុជា'.obs;
  var serverFavorite = PisaServer();
  var isLoading = false.obs;
  var favClick = false.obs;
  var favoriteList = <FavoriteModel>[];
  final favoriteStatus = <String, bool>{}.obs;
  final _favoriteSet = <String>{}.obs;
  final RxMap<int, bool> _favorites = <int, bool>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  bool isFavorite(int recipeId) => _favorites[recipeId] ?? false;

  Future<void> loadFavorites() async {
    try {
      isLoading(true);
      final response = await serverFavorite.dio.get(
        "${serverFavorite.baseURL}/v1/favorite/profile",
        queryParameters: {'per_page': 10, 'page': 1, 'profile_id': 3},
      );

      if (response.statusCode == 200) {
        _processFavoriteResponse(response.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load favorites');
    } finally {
      isLoading(false);
    }
  }

  void _processFavoriteResponse(Map<String, dynamic> data) {
    _favoriteSet.clear();
    _favorites.clear();

    final favorites = data['data'] as List? ?? [];
    for (final fav in favorites.cast<Map<String, dynamic>>()) {
      final recipeId = fav['recipes_id'] as int;
      final profileId = fav['profile_id'] as int;
      final status = fav['favorite_status'] == 1;

      _favoriteSet.add('${recipeId}_$profileId');
      _favorites[recipeId] = status;
    }
  }

  Future<void> toggleFavorite(int recipeId, int profileId) async {
    final currentlyFavorite = isFavorite(recipeId);

    try {
      // Optimistically update UI
      _favorites[recipeId] = !currentlyFavorite;

      // Call appropriate API endpoint
      final success = currentlyFavorite
          ? await _removeFavorite(recipeId, profileId)
          : await _addFavorite(recipeId, profileId);

      if (!success) {
        // Revert if API failed
        _favorites[recipeId] = currentlyFavorite;
        throw Exception('Failed to toggle favorite');
      }

      // Update local set
      if (currentlyFavorite) {
        _favoriteSet.remove('${recipeId}_$profileId');
      } else {
        _favoriteSet.add('${recipeId}_$profileId');
      }

      Get.snackbar(
          'Success',
          currentlyFavorite ? 'Removed from favorites' : 'Added to favorites'
      );
    } catch (e) {
      Get.snackbar('Error', e.toString());
      rethrow;
    }
  }

  Future<bool> _addFavorite(int recipeId, int profileId) async {
    final response = await serverFavorite.dio.post(
      '${serverFavorite.baseURL}/v1/favorite/add',
      data: {
        "recipes_id": recipeId,
        "profile_id": profileId,
        "favorite_status": 1,
      },
    );
    return response.statusCode == 200 || response.statusCode == 201;
  }

  Future<bool> _removeFavorite(int recipeId, int profileId) async {
    final response = await serverFavorite.dio.delete(
      '${serverFavorite.baseURL}/v1/favorite/remove',
      data: {"recipes_id": recipeId, "profile_id": profileId},
    );
    return response.statusCode == 200;
  }
}
