import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/features/recipes/domain/entities/recipe_entities.dart';
import 'package:pisa/features/recipes/domain/repositories/recipe_repository.dart';

class FilterController extends GetxController {
  final RecipeRepository repository;

  FilterController({required this.repository});

  final ScrollController scrollController = ScrollController();

  final RxList<RecipeEntity> recipes = <RecipeEntity>[].obs;
  final RxBool isLoading = true.obs;
  final RxBool isLoadingMore = false.obs;
  final RxBool hasMore = true.obs;
  final RxString title = ''.obs;

  int? _categoryId;
  String? _sortRating;
  int _page = 1;
  static const int _perPage = 10;

  @override
  void onInit() {
    super.onInit();
    final args = (Get.arguments as Map?) ?? const {};
    title.value = args['title']?.toString() ?? 'all_recipes'.tr;
    _categoryId = args['categoryId'] as int?;
    _sortRating = args['sortRating'] as String?;

    scrollController.addListener(_onScroll);
    loadInitial();
  }

  @override
  void onClose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.onClose();
  }

  Future<void> loadInitial() async {
    isLoading.value = true;
    _page = 1;
    hasMore.value = true;
    try {
      final list = await repository.getRecipes(
        page: _page,
        perPage: _perPage,
        categoryId: _categoryId,
        sortRating: _sortRating,
      );
      recipes.assignAll(list);
      if (list.length < _perPage) hasMore.value = false;
    } catch (e) {
      debugPrint('FilterController loadInitial error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMore() async {
    if (isLoadingMore.value || !hasMore.value) return;
    isLoadingMore.value = true;
    try {
      final nextPage = _page + 1;
      final list = await repository.getRecipes(
        page: nextPage,
        perPage: _perPage,
        categoryId: _categoryId,
        sortRating: _sortRating,
      );
      if (list.isNotEmpty) {
        recipes.addAll(list);
        _page = nextPage;
      }
      if (list.length < _perPage) hasMore.value = false;
    } catch (e) {
      debugPrint('FilterController loadMore error: $e');
    } finally {
      isLoadingMore.value = false;
    }
  }

  void _onScroll() {
    if (!scrollController.hasClients) return;
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 240) {
      loadMore();
    }
  }
}
