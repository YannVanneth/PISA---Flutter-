import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';
import 'package:pisa/features/favorites/presentation/controllers/favorite_controller.dart';
import 'package:pisa/features/recipes/domain/entities/recipe_entities.dart';
import 'package:pisa/features/recipes/domain/repositories/recipe_repository.dart';

class HomeController extends GetxController {
  final RecipeRepository repository;

  HomeController({required this.repository});

  final ScrollController scrollController = ScrollController();

  final RxList<RecipeEntity> popularRecipes = <RecipeEntity>[].obs;
  final RxList<RecipeEntity> recipes = <RecipeEntity>[].obs;
  final RxBool isLoadingPopular = true.obs;
  final RxBool isLoadingRecipes = true.obs;
  final RxBool isLoadingMore = false.obs;
  final RxBool hasMore = true.obs;
  final RxString errorMessage = ''.obs;
  final RxInt activeQuickFilter = 0.obs; // 0=All, 1=Quick<=25m, 2=Soup, 3=Stir-Fry, 4=Grill

  List<RecipeEntity> get filteredRecipes {
    switch (activeQuickFilter.value) {
      case 1:
        return recipes.where((r) {
          final mins = int.tryParse(r.duration.replaceAll(RegExp(r'[^0-9]'), '')) ?? 99;
          return mins <= 25;
        }).toList();
      case 2:
        return recipes.where((r) => r.category.id == 1).toList();
      case 3:
        return recipes.where((r) => r.category.id == 2).toList();
      case 4:
        return recipes.where((r) => r.category.id == 3).toList();
      default:
        return recipes;
    }
  }

  int _currentPage = 1;
  static const int _perPage = 10;

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
    loadAll();
  }

  @override
  void onClose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.onClose();
  }

  String get greetingKey {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) return 'HomeScreen_Good_Morning';
    if (hour >= 12 && hour < 18) return 'HomeScreen_Good_Afternoon';
    if (hour >= 18 && hour < 21) return 'HomeScreen_Good_Evening';
    return 'HomeScreen_Good_Night';
  }

  Future<void> loadAll() async {
    errorMessage.value = '';
    final profileId = Get.find<AuthController>().currentUser.value?.userProfileId;
    await Future.wait([
      if (profileId != null)
        Get.find<FavoriteController>().loadFavorites(profileId),
      loadPopular(),
      loadRecipes(),
    ]);
  }

  Future<void> loadPopular() async {
    isLoadingPopular.value = true;
    try {
      final list = await repository.getRecipes(
        page: 1,
        perPage: _perPage,
        sortRating: 'desc',
      );
      popularRecipes.assignAll(list);
    } catch (e) {
      debugPrint('HomeController loadPopular error: $e');
    } finally {
      isLoadingPopular.value = false;
    }
  }

  Future<void> loadRecipes() async {
    isLoadingRecipes.value = true;
    errorMessage.value = '';
    _currentPage = 1;
    hasMore.value = true;
    try {
      final list = await repository.getRecipes(
        page: _currentPage,
        perPage: _perPage,
      );
      recipes.assignAll(list);
      if (list.length < _perPage) {
        hasMore.value = false;
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoadingRecipes.value = false;
    }
  }

  Future<void> loadMore() async {
    if (isLoadingMore.value || !hasMore.value) return;
    isLoadingMore.value = true;
    try {
      final nextPage = _currentPage + 1;
      final list = await repository.getRecipes(
        page: nextPage,
        perPage: _perPage,
      );
      if (list.isNotEmpty) {
        recipes.addAll(list);
        _currentPage = nextPage;
      }
      if (list.length < _perPage) {
        hasMore.value = false;
      }
    } catch (e) {
      debugPrint('HomeController loadMore error: $e');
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
