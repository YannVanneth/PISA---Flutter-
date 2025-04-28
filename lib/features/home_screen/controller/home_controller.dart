import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_server.dart';
import 'package:pisa/features/favorite_screen/controller/favorite_controller.dart';
import 'package:pisa/features/favorite_screen/model/favorite_model.dart';
import 'package:pisa/features/notification/controller/notification_controller.dart';
import 'package:pisa/translations/pisa_localizations.dart';

import '../../../routes/app_routes.dart';
import '../../notification/utils/notificationHelper.dart';
import '../model/recipe_model.dart';
import '../model/user_model.dart';

enum LoadStatus { initial, loading, loaded, error }

class HomeController extends GetxController {
  final UserModel account;

  HomeController({required this.account});

  var imgurl =
      "https://i.pinimg.com/736x/88/aa/9c/88aa9c78a8c4704bea98e776fdb32863.jpg"
          .obs;
  var title = "ឆាឡុកឡាក់".obs;
  final greeting = "អរុណសួស្តី".obs;
  final unReadNotification = 0.obs;
  final List<RecipeModel> popularRecipes = <RecipeModel>[].obs;

  var soupRecipes = <RecipeModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  final hasError = false.obs;
  final RxBool isMaxReached = false.obs;
  final Rx<LoadStatus> status = Rx<LoadStatus>(LoadStatus.initial);

  final RxList<RecipeModel> recipes = <RecipeModel>[].obs;
  var favoriteList = <FavoriteModel>[].obs;
  late ScrollController scrollController;

  final isLoadingMore = false.obs;
  var currentPage = 1.obs;
  final int perPage = 10;
  final hasMore = true.obs;
  var isFavorite = false.obs;

  var isEnglish = false.obs;

  var homeServer = PisaServer();

  final isCarouselLoading = true.obs;
  final isLoadingPopular = true.obs;
  final isLoadingFried = true.obs;
  final isLoadingRecipes = true.obs;
  final scrollAllController = ScrollController();
  @override
  void onInit() {
    super.onInit();
    greetingTime();
    loadPopular();
    loadInitialData();
    scrollController = ScrollController();
    scrollController.addListener(_scrollListener);
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void _scrollListener() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      if (hasMore.value && !isLoadingMore.value) {
        loadMoreRecipes();
      }
    }
  }

  Future<void> loadInitialData() async {
    try {
      isLoading.value = true;
      hasError.value = false;
      currentPage.value = 1;
      hasMore.value = true;

      // Load favorites first
      if (account.userProfileId != null) {
        await Get.find<FavoriteController>()
            .loadFavorites(account.userProfileId!);
      }

      await loadRecipes();
    } catch (e) {
      errorMessage.value = "Error: ${e.toString()}";
      hasError.value = true;
      print('Error in loadInitialData: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadPopular() async {
    try {
      final data = await fetchRecipesForPage(1, sortRating: 'desc');

      popularRecipes.clear();
      popularRecipes.addAll(data);

      update();
    } catch (e) {
      print("!! Error Popular $e");
    } finally {
      isLoadingPopular.value = false;
    }
  }

  Future<void> updateUnReadNotification() async {
    unReadNotification(
        Get.find<NotificationController>().countUnreadNotifications());
  }

  void greetingTime() {
    var time = DateTime.now().hour;
    if (time >= 6 && time < 12) {
      greeting('HomeScreen_Good_Morning'.tr);
    } else if (time >= 12 && time < 18) {
      greeting('HomeScreen_Good_Afternoon'.tr);
    } else if (time >= 18 && time < 21) {
      greeting('HomeScreen_Good_Evening'.tr);
    } else {
      greeting('HomeScreen_Good_Night'.tr);
    }
  }

  // Future<List<RecipeModel>> fetchRecipesForPage(int page, {int? categoryId}) async {
  //   try {
  //     final response = await homeServer.dio.get(
  //       '${homeServer.baseURL}/v1/recipes',
  //       queryParameters: {
  //         'page': page,
  //         'per_page': perPage,
  //         if (categoryId != null && categoryId > 0) 'category_id': categoryId,
  //       },
  //       options: Options(
  //         responseType: ResponseType.plain,
  //         headers: {
  //           'Content-Type': 'application/json',
  //           'Accept': 'application/json',
  //         },
  //         validateStatus: (status) => status! < 500,
  //       ),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       // Get the raw response string
  //       final String responseStr = response.data.toString();
  //
  //       // Better JSON cleaning - replace all problematic Unicode escape sequences
  //       final cleanedStr = responseStr
  //           .replaceAll(RegExp(r'\\u[0-9a-fA-F]{1,3}(?![0-9a-fA-F])'), '�') // Fix truncated Unicode
  //           .replaceAll(RegExp(r'([^\\])\\(?![\\/"bfnrtu])'), r'$1\\\\') // Fix unescaped backslashes
  //           .replaceAll(RegExp(r'([^\\])\\([^\\/"bfnrtu])'), r'$1\\$2') // Fix invalid escapes
  //           .replaceAll(RegExp(r'",\s*}'), '"}') // Fix trailing commas in objects
  //           .replaceAll(RegExp(r'",\s*]'), '"]'); // Fix trailing commas in arrays
  //
  //       Map<String, dynamic> decodedData;
  //       try {
  //         decodedData = json.decode(cleanedStr);
  //       } catch (e) {
  //         print('JSON decode failed after cleaning: $e');
  //
  //         // Last resort - strip out all non-ASCII characters
  //         final asciiOnly = responseStr.replaceAll(RegExp(r'[^\x00-\x7F]'), '');
  //         try {
  //           decodedData = json.decode(asciiOnly);
  //         } catch (e) {
  //           print('ASCII-only JSON decode also failed: $e');
  //           throw Exception('Unable to parse server response');
  //         }
  //       }
  //
  //       if (decodedData.containsKey('data') && decodedData['data'] is List) {
  //         final List<dynamic> recipesJson = decodedData['data'];
  //         final List<RecipeModel> newRecipes =
  //         recipesJson.map((json) => RecipeModel.fromJson(json)).toList();
  //
  //         final meta = decodedData['meta'];
  //         if (meta != null) {
  //           print('Loaded page ${meta['current_page']} of ${meta['last_page']}, items: ${newRecipes.length}');
  //         }
  //
  //         // Log the IDs of recipes we're returning
  //         for (var recipe in newRecipes) {
  //           print('Recipe id in home : ${recipe.recipesId}');
  //         }
  //
  //         return newRecipes;
  //       } else {
  //         print('No data array found in response');
  //         return [];
  //       }
  //     } else {
  //       print('Error: HTTP status ${response.statusCode}');
  //       throw Exception('Server returned ${response.statusCode}');
  //     }
  //   } on DioException catch (e) {
  //     print('Dio error loading recipes: $e');
  //     throw Exception('Network error: ${e.message}');
  //   } catch (e) {
  //     print('Error loading recipes: $e');
  //     throw Exception('Failed to load recipes');
  //   }
  // }
  Future<List<RecipeModel>> fetchRecipesForPage(
    int page, {
    int? categoryId,
    String? sortRating,
  }) async {
    try {
      final response = await homeServer.dio.get(
        '${homeServer.baseURL}/v1/recipes',
        queryParameters: {
          'page': page,
          'per_page': perPage,
          if (categoryId != null && categoryId > 0) 'category_id': categoryId,
          if (sortRating != null) 'sort_rating': sortRating,
        },
        options: Options(
          responseType: ResponseType.plain,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
          },
          validateStatus: (status) => status! < 500,
        ),
      );
      print("Status code : ${response.statusCode}");
      if (response.statusCode == 200) {
        final String responseStr = response.data.toString();
        final cleanedStr = responseStr
            .replaceAll(RegExp(r'\\u[0-9a-fA-F]{1,3}(?![0-9a-fA-F])'), '�')
            .replaceAll(RegExp(r'([^\\])\\(?![\\/"bfnrtu])'), r'$1\\\\')
            .replaceAll(RegExp(r'([^\\])\\([^\\/"bfnrtu])'), r'$1\\$2')
            .replaceAll(RegExp(r'",\s*}'), '"}')
            .replaceAll(RegExp(r'",\s*]'), '"]');

        Map<String, dynamic> decodedData;
        try {
          decodedData = json.decode(cleanedStr);
        } catch (e) {
          print('JSON decode failed after cleaning: $e');
          final asciiOnly = responseStr.replaceAll(RegExp(r'[^\x00-\x7F]'), '');
          try {
            decodedData = json.decode(asciiOnly);
          } catch (e) {
            print('ASCII-only JSON decode also failed: $e');
            throw Exception('Unable to parse server response');
          }
        }

        if (decodedData.containsKey('data') && decodedData['data'] is List) {
          final List<dynamic> recipesJson = decodedData['data'];
          final List<RecipeModel> newRecipes =
              recipesJson.map((json) => RecipeModel.fromJson(json)).toList();

          final meta = decodedData['meta'];
          if (meta != null) {
            print(
                'Loaded page ${meta['current_page']} of ${meta['last_page']}, items: ${newRecipes.length}');
          }
          for (var recipe in newRecipes) {
            print('Recipe id in home : ${recipe.recipesId}');
          }

          return newRecipes;
        } else {
          print('No data array found in response');
          return [];
        }
      } else {
        print('Error: HTTP status ${response.statusCode}');
        throw Exception('Server returned ${response.statusCode}');
      }
    } on DioException catch (e) {
      print('Dio error loading recipes: $e');
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      print('Error loading recipes: $e');
      throw Exception('Failed to load recipes');
    } finally {
      isLoading.value = false;
      isLoadingPopular.value = false;
      isLoadingFried.value = false;
      isLoadingRecipes.value = false;
      isCarouselLoading.value = false;
    }
  }

  Future<void> loadRecipes() async {
    try {
      isLoading.value = true;
      currentPage.value = 1;
      hasMore.value = true;

      final newRecipes = await fetchRecipesForPage(1);
      recipes.assignAll(newRecipes);
      if (newRecipes.length < perPage) {
        hasMore.value = false;
      }
    } catch (e) {
      errorMessage.value = 'Failed to load recipes: $e';
      hasError.value = true;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMore(int page) async {
    if (!hasMore.value || isLoadingMore.value) {
      isMaxReached.value = true;
      return;
    }
    isLoadingMore.value = true;
    status.value = LoadStatus.loading;
    try {
      final List<RecipeModel> newRecipes = await fetchRecipesForPage(page);

      if (newRecipes.isEmpty) {
        hasMore.value = false;
        isMaxReached.value = true;
      } else {
        if (page == 1) {
          recipes.addAll(newRecipes);
        } else {
          recipes.addAll(newRecipes);
        }
        currentPage.value = page;
      }
      status.value = LoadStatus.loaded;
    } catch (e) {
      print('Error loading more recipes: $e');
      status.value = LoadStatus.error;
      errorMessage.value = 'Failed to load more recipes. Please try again.';
      hasError.value = true;
      if (page > 1) {
        // Don't update currentPage since the operation failed
      }
      Get.snackbar(
        'Error',
        'Failed to load more recipes. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 3),
      );
    } finally {
      isLoadingMore.value = false;
    }
  }

  Future<void> loadMoreRecipes() async {
    if (isLoadingMore.value || !hasMore.value) return;

    try {
      isLoadingMore.value = true;
      final nextPage = currentPage.value + 1;

      print("Fetching page $nextPage");
      final newRecipes = await fetchRecipesForPage(nextPage);

      if (newRecipes.isEmpty || newRecipes.length < perPage) {
        hasMore.value = false;
        print("No more recipes available");
      } else {
        recipes.addAll(newRecipes);
        currentPage.value = nextPage;
        print("Added ${newRecipes.length} recipes. Total: ${recipes.length}");
      }
    } catch (e) {
      print("Load more error: $e");
      errorMessage.value = "Load failed";
      // Optionally retry after delay
      await Future.delayed(Duration(seconds: 2));
      if (hasMore.value) await loadMoreRecipes();
    } finally {
      isLoadingMore.value = false;
    }
  }

  Future<void> refreshRecipes() async {
    try {
      isLoading.value = true;
      currentPage.value = 1;
      hasMore.value = true;

      final newRecipes = await fetchRecipesForPage(currentPage.value);
      recipes.assignAll(newRecipes);
      if (newRecipes.length < perPage) {
        hasMore.value = false;
      }
      status.value = LoadStatus.loaded;
    } catch (e) {
      print("Refresh error: $e");
      errorMessage.value = "Failed to refresh recipes";
      hasError.value = true;
      status.value = LoadStatus.error;
    } finally {
      isLoading.value = false;
    }
  }

  String getLocalizedTitle(RecipeModel recipe) {
    if (PISATranslations.locale == Language.english.lang) {
      return recipe.recipesTitleEn;
    } else {
      return recipe.recipesTitleKm;
    }
  }

  String getLocalizedCategory(RecipeModel recipe) {
    if (PISATranslations.locale == Language.english.lang) {
      return recipe.recipeCategory.recipeCategoriesEn;
    } else {
      return recipe.recipeCategory.recipeCategoriesKm;
    }
  }

  void navigateToDetail(RecipeModel recipe, UserModel account) {
    Get.toNamed(RoutesName.details, arguments: {
      'recipe': recipe.toJson(),
      'account': account.toJson(),
    });
  }

  void navigateToNotification() async {
    await NotificationHelper.loadNotification();
    Get.toNamed(RoutesName.notification);
  }
}
