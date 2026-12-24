import 'package:get/get.dart';
import 'package:pisa/features/recipes/data/repositories/recipe_repository_impl.dart';
import 'package:pisa/features/recipes/domain/repositories/recipe_repository.dart';
import 'package:pisa/features/recipes/presentation/controllers/filter_controller.dart';
import 'package:pisa/features/recipes/presentation/controllers/home_controller.dart';
import 'package:pisa/features/recipes/presentation/controllers/recipe_detail_controller.dart';
import 'package:pisa/features/recipes/presentation/controllers/search_controller.dart';

class RecipeCoreBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<RecipeRepository>()) {
      Get.put<RecipeRepository>(RecipeRepositoryImpl(), permanent: true);
    }
  }
}

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    RecipeCoreBinding().dependencies();
    Get.lazyPut(
      () => HomeController(repository: Get.find<RecipeRepository>()),
    );
  }
}

class FilterBinding extends Bindings {
  @override
  void dependencies() {
    RecipeCoreBinding().dependencies();
    Get.lazyPut(
      () => FilterController(repository: Get.find<RecipeRepository>()),
    );
  }
}

class SearchBinding extends Bindings {
  @override
  void dependencies() {
    RecipeCoreBinding().dependencies();
    Get.lazyPut(
      () => RecipeSearchController(repository: Get.find<RecipeRepository>()),
    );
  }
}

class RecipeDetailBinding extends Bindings {
  @override
  void dependencies() {
    RecipeCoreBinding().dependencies();
    Get.lazyPut(
      () => RecipeDetailController(repository: Get.find<RecipeRepository>()),
    );
  }
}
