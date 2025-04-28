import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pisa/features/favorite_screen/model/favorite_model.dart';
import 'package:pisa/features/home_screen/model/user_model.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/translations/pisa_localizations.dart';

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
  var favoriteList = <FavoriteModel>[].obs;
  final favoriteStatus = <String, bool>{}.obs;
  final _favoriteSet = <String>{}.obs;
  final RxMap<int, bool> _favorites = <int, bool>{}.obs;
  bool isLoaded = false;
  final Map<int, ValueNotifier<bool>> _favoriteNotifiers = {};
  var hasMore = false.obs;

  @override
  void onInit() {
    super.onInit();
    favoriteList;
  }
  @override
  void dispose() {
    super.dispose();
    for (final notifier in _favoriteNotifiers.values) {
      notifier.dispose();
    }
    _favoriteNotifiers.clear();
  }

  bool isFavorite(int recipeId) => _favorites[recipeId] ?? false;

  Future<void> loadFavorites(int profileId) async {
    try {
      isLoading(true);
      var response = await serverFavorite.dio.get(
        "${serverFavorite.baseURL}/v1/favorite/profile",
        queryParameters: {
          'per_page': 10,
          'page': 1,
          'profile_id': profileId,
        },
        options: Options(
          headers: {
            HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
          },
        ),
      );
      if (response.statusCode == 200) {
        _favoriteNotifiers.keys.forEach(_loadFavoriteStatus);
        _processFavoriteResponse(response.data);
      }
    } catch (e) {
      print("error load favorite $e");
    } finally {
      isLoading(false);
    }
  }
  void _processFavoriteResponse(Map<String, dynamic> data) {
    _favoriteSet.clear();
    _favorites.clear();
    favoriteList.clear();

    final favorites = data['data'] as List? ?? [];
    for (final fav in favorites.cast<Map<String, dynamic>>()) {
      final recipeId = fav['recipes_id'] as int;
      final profileId = fav['profile_id'] as int;
      final status = fav['favorite_status'] == 1;

      favoriteList.add(FavoriteModel.fromJson(fav));
      _favoriteSet.add('${recipeId}_$profileId');
      _favorites[recipeId] = status;
    }
  }
  ValueNotifier<bool> getFavoriteNotifier(int recipeId) {
    if (!_favoriteNotifiers.containsKey(recipeId)) {
      _favoriteNotifiers[recipeId] = ValueNotifier<bool>(false);
      // Immediately load the actual status
      _loadFavoriteStatus(recipeId);
    }

    return _favoriteNotifiers[recipeId]!;
  }
  void _loadFavoriteStatus(int recipeId) {
    // Get the current status
    final isFavorite = isFavoriteRecipe(recipeId);
    // Update the notifier if it exists
    if (_favoriteNotifiers.containsKey(recipeId)) {
      _favoriteNotifiers[recipeId]!.value = isFavorite;
    }
  }

  Future<void> toggleFavorite(int recipeId, int profileId) async {
    final currentlyFavorite = isFavorite(recipeId);
    try {
      _favorites[recipeId] = !currentlyFavorite;

      final success = currentlyFavorite
          ? await removeFavorite(recipeId, profileId)
          : await addFavorite(recipeId, profileId);

      if (!success) {
        favClick.value = false;
        _favorites[recipeId] = currentlyFavorite;
        throw Exception('Failed to toggle favorite');
      }
      else{
        favClick.value = true;
      }

      if (currentlyFavorite) {
        _favoriteSet.remove('${recipeId}_$profileId');
      } else {
        _favoriteSet.add('${recipeId}_$profileId');
      }
      await loadFavorites(profileId);
    } catch (e) {
      Get.snackbar('Error', e.toString());
      rethrow;
    }
  }
  bool isFavoriteRecipe(int recipeId) {
    print("Recipe id in home : $recipeId");
    return favoriteList.where((fav) => fav.recipesId == recipeId)
        .firstOrNull?.favoriteStatus == 1;
  }
  Future<void> loadFavoritesOnce(int userProfileId) async {
    if (!isLoaded) {
      await loadFavorites(userProfileId);
      isLoaded = true;
      update();
    }
  }

  Future<bool> addFavorite(int recipeId, int profileId) async {
    final response = await serverFavorite.dio.post(
      '${serverFavorite.baseURL}/v1/favorite/add',
      data: {
        "recipes_id": recipeId,
        "profile_id": profileId,
        "favorite_status": 1,
      },
      options: Options(
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
        },
      ),
    );
    if(response.statusCode == 200 || response.statusCode == 201){
      Get.snackbar("Success", "Add to favorite!");
      favoriteList.add(FavoriteModel(
        profileId: profileId,
        recipesId: recipeId,
        favoriteStatus: 1, recipemodel: RecipeModel.empty(),
        // other fields as needed
      ));

      await loadFavorites(profileId);
    }
    return response.statusCode == 200 || response.statusCode == 201;
  }

  Future<bool> removeFavorite(int recipeId, int profileId) async {
    final response = await serverFavorite.dio.delete(
      '${serverFavorite.baseURL}/v1/favorite/remove',
      data: {"recipes_id": recipeId, "profile_id": profileId},
      options: Options(
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
        },
      ),
    );
    if(response.statusCode == 200){
      Get.snackbar("Success", "Remove from favorite!");
      favoriteList.removeWhere((item) => item.recipesId == recipeId);
      await loadFavorites(profileId);
    }
    return response.statusCode == 200;
  }
  void navigateToDetail(RecipeModel recipe, UserModel account) {
    try {
      Get.toNamed(RoutesName.details, arguments: {
        'recipe': recipe.toJson(),
        'account': account.toJson(),
      });
    } catch (e) {
      print("navigate error $e");
    }
  }
  String getLocalizedTitle(RecipeModel recipe) {
    if (PISATranslations.locale == Language.english.lang) {
      return recipe.recipesTitleEn;
    } else {
      return recipe.recipesTitleKm;
    }
  }
}
