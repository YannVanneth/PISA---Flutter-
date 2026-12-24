import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/features/recipes/domain/entities/recipe_entities.dart';
import 'package:pisa/features/recipes/domain/repositories/recipe_repository.dart';

enum RecipeSearchMode { all, name, category, ingredient }

class RecipeSearchController extends GetxController {
  final RecipeRepository repository;

  RecipeSearchController({required this.repository});

  final TextEditingController queryCtrl = TextEditingController();

  final RxList<RecipeEntity> results = <RecipeEntity>[].obs;
  final RxList<CategoryEntity> categories = <CategoryEntity>[].obs;
  final RxList<IngredientEntity> ingredients = <IngredientEntity>[].obs;
  final RxList<String> selectedIngredients = <String>[].obs;
  final RxString selectedCategory = ''.obs;
  final Rx<RecipeSearchMode> mode = RecipeSearchMode.all.obs;
  final RxBool isLoading = false.obs;

  Timer? _debounce;
  CancelToken? _cancelToken;

  @override
  void onInit() {
    super.onInit();
    queryCtrl.addListener(_onQueryChanged);
    _loadInitial();
  }

  @override
  void onClose() {
    queryCtrl.removeListener(_onQueryChanged);
    _debounce?.cancel();
    _cancelToken?.cancel();
    queryCtrl.dispose();
    super.onClose();
  }

  Future<void> _loadInitial() async {
    isLoading.value = true;
    try {
      final fetched = await Future.wait([
        repository.getRecipes(page: 1, perPage: 12),
        repository.getCategories(),
        repository.getIngredients(),
      ]);
      results.assignAll(fetched[0] as List<RecipeEntity>);
      categories.assignAll(fetched[1] as List<CategoryEntity>);
      ingredients.assignAll(fetched[2] as List<IngredientEntity>);
    } catch (e) {
      debugPrint('RecipeSearchController init error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void setMode(RecipeSearchMode newMode) {
    mode.value = newMode;
    _triggerSearch();
  }

  void selectCategory(String categoryName) {
    selectedCategory.value = categoryName;
    mode.value = RecipeSearchMode.category;
    _triggerSearch();
  }

  void toggleIngredient(String ingredientName) {
    if (selectedIngredients.contains(ingredientName)) {
      selectedIngredients.remove(ingredientName);
    } else {
      selectedIngredients.add(ingredientName);
    }
    mode.value = RecipeSearchMode.ingredient;
    _triggerSearch();
  }

  void clearFilters() {
    queryCtrl.clear();
    selectedCategory.value = '';
    selectedIngredients.clear();
    mode.value = RecipeSearchMode.all;
    _loadDefaultRecipes();
  }

  void _onQueryChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _triggerSearch);
  }

  Future<void> _loadDefaultRecipes() async {
    isLoading.value = true;
    try {
      results.assignAll(await repository.getRecipes(page: 1, perPage: 12));
    } catch (_) {}
    isLoading.value = false;
  }

  Future<void> _triggerSearch() async {
    _cancelToken?.cancel();
    _cancelToken = CancelToken();

    final query = queryCtrl.text.trim();
    if (mode.value == RecipeSearchMode.all && query.isEmpty) {
      await _loadDefaultRecipes();
      return;
    }
    if (mode.value == RecipeSearchMode.name && query.isEmpty) {
      await _loadDefaultRecipes();
      return;
    }
    if (mode.value == RecipeSearchMode.category &&
        selectedCategory.value.isEmpty) {
      await _loadDefaultRecipes();
      return;
    }
    if (mode.value == RecipeSearchMode.ingredient &&
        selectedIngredients.isEmpty) {
      await _loadDefaultRecipes();
      return;
    }

    isLoading.value = true;
    try {
      final list = switch (mode.value) {
        RecipeSearchMode.all =>
          await repository.searchAll(query, cancelToken: _cancelToken),
        RecipeSearchMode.name =>
          await repository.searchByName(query, cancelToken: _cancelToken),
        RecipeSearchMode.category => await repository.searchByCategory(
            selectedCategory.value,
            cancelToken: _cancelToken,
          ),
        RecipeSearchMode.ingredient => await repository.searchByIngredients(
            selectedIngredients.toList(),
            cancelToken: _cancelToken,
          ),
      };
      results.assignAll(list);
    } on DioException catch (e) {
      if (e.type != DioExceptionType.cancel) {
        results.clear();
      }
    } catch (_) {
      results.clear();
    } finally {
      isLoading.value = false;
    }
  }
}
