import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/translations/pisa_localizations.dart';

import '../../home_screen/controller/home_controller.dart';
import '../../home_screen/model/recipe_model.dart';

class FilterController extends GetxController {
  final HomeController homeController = Get.find<HomeController>();

  var recipes = <RecipeModel>[].obs;

  var friedRecipes = <RecipeModel>[].obs;
  var soupRecipes = <RecipeModel>[].obs;
  var allRecipes = <RecipeModel>[].obs;
  var grillRecipes = <RecipeModel>[].obs;

  var isLoading = false.obs;
  var hasMore = true.obs;
  var hasError = false.obs;
  var errorMessage = ''.obs;
  var currentPage = 1;
  RxInt selectedCategoryId = RxInt(0);
  late ScrollController scrollController;
  var _isRequestInProgress = false;

  final isLoadingAll = true.obs;

  @override
  void onInit() {
    super.onInit();
    scrollController = ScrollController();
    scrollController.addListener(_scrollListener);
    Future.delayed(Duration(milliseconds: 100), () => fetchRecipes());
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void _scrollListener() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      loadMore();
    }
  }

  void resetPagination() {
    currentPage = 1;
    hasMore.value = true;
    hasError.value = false;
    errorMessage.value = '';
    recipes.clear();
  }

  Future<void> fetchRecipes({int page = 1}) async {
    // Guard against concurrent requests
    if (_isRequestInProgress) {
      print('Request already in progress, skipping');
      return;
    }

    try {
      _isRequestInProgress = true;
      isLoading.value = true;
      hasError.value = false;
      final categoryIdParam =
          selectedCategoryId.value > 0 ? selectedCategoryId.value : null;

      var fetchedRecipes = await homeController.fetchRecipesForPage(
        page,
        categoryId: categoryIdParam,
      );

      if (page == 1) {
        recipes.clear();
        recipes.addAll(fetchedRecipes);
      } else {
        final existingIds = recipes.map((e) => e.recipesId).toSet();
        final newRecipes = fetchedRecipes
            .where((r) => !existingIds.contains(r.recipesId))
            .toList();

        if (newRecipes.isNotEmpty) {
          recipes.addAll(newRecipes);
          print(
              'Added ${newRecipes.length} new recipes. Total: ${recipes.length}');
        } else {
          print('No new unique recipes found on page $page');
        }
      }

      currentPage = page;
      hasMore.value = fetchedRecipes.isNotEmpty;
    } catch (e) {
      hasError.value = true;
      errorMessage.value = 'Failed to load recipes. Please try again.';
      print('Failed to fetch recipes: $e');
    } finally {
      isLoading.value = false;
      _isRequestInProgress = false;
      isLoadingAll.value = false;
    }
  }

  Future<void> fetchCategoryRecipes(
      int categoryId, RxList<RecipeModel> targetList,
      {int page = 1}) async {
    try {
      var fetchedRecipes = await homeController.fetchRecipesForPage(
        page,
        categoryId: categoryId,
      );

      targetList.clear();
      targetList.addAll(fetchedRecipes);
      print(
          'Fetched ${fetchedRecipes.length} recipes for category $categoryId');
    } catch (e) {
      print('Failed to fetch recipes for category $categoryId: $e');
    } finally {
      isLoadingAll.value = false;
    }
  }

  Future<void> fetchAllRecipes({int page = 1}) async {
    try {
      var fetchedRecipes = await homeController.fetchRecipesForPage(page);
      allRecipes.clear();
      allRecipes.addAll(fetchedRecipes);
      print('Fetched ${fetchedRecipes.length} recipes for all categories');
    } catch (e) {
      print('Failed to fetch all recipes: $e');
    }
  }

  Future<void> retryFetch() async {
    if (recipes.isEmpty) {
      fetchRecipes(page: 1);
    } else {
      fetchRecipes(page: currentPage);
    }
  }

  void applyCategory(int? categoryId) {
    if (selectedCategoryId.value == (categoryId ?? 0)) {
      print('Same category selected, skipping reload');
      return;
    }
    resetPagination();

    selectedCategoryId.value = categoryId ?? 0;

    fetchRecipes(page: 1);

    print('Applied category filter: ${selectedCategoryId.value}');
  }

  void loadMore() {
    if (hasMore.value && !isLoading.value && !_isRequestInProgress) {
      final nextPage = currentPage + 1;
      fetchRecipes(page: nextPage);
    }
  }

  String getLocalizedTitle(RecipeModel recipe) {
    if (PISATranslations.locale == Language.english.lang) {
      return recipe.recipesTitleEn;
    } else {
      return recipe.recipesTitleKm;
    }
  }

  void updateFavoriteStatusInLists(int recipeId) {
    for (var recipe in recipes) {
      if (recipe.recipesId == recipeId) {
        break;
      }
    }

    for (var recipe in friedRecipes) {
      if (recipe.recipesId == recipeId) {
        break;
      }
    }

    for (var recipe in soupRecipes) {
      if (recipe.recipesId == recipeId) {
        break;
      }
    }

    for (var recipe in allRecipes) {
      if (recipe.recipesId == recipeId) {
        break;
      }
    }

    for (var recipe in grillRecipes) {
      if (recipe.recipesId == recipeId) {
        break;
      }
    }
  }

  String getLocalizedCategory(RecipeModel recipe) {
    if (PISATranslations.locale == Language.english.lang) {
      return recipe.recipeCategory.recipeCategoriesEn;
    } else {
      return recipe.recipeCategory.recipeCategoriesKm;
    }
  }
}
