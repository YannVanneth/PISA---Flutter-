import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/routes/app_routes.dart';
import 'package:pisa/core/theme/theme_controller.dart';
import 'package:pisa/core/widgets/recipe_card.dart';
import 'package:pisa/core/widgets/state_views.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';
import 'package:pisa/features/favorites/presentation/controllers/favorite_controller.dart';
import 'package:pisa/features/recipes/presentation/controllers/filter_controller.dart';

class FilterPage extends GetView<FilterController> {
  const FilterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authCtrl = Get.find<AuthController>();
    final favCtrl = Get.find<FavoriteController>();
    final themeCtrl = Get.find<ThemeController>();

    return Scaffold(
      appBar: AppBar(title: Obx(() => Text(controller.title.value))),
      body: Obx(() {
        if (controller.isLoading.value && controller.recipes.isEmpty) {
          return const SingleChildScrollView(child: RecipeShimmerGrid());
        }

        if (controller.recipes.isEmpty) {
          return EmptyStateView(
            icon: Icons.restaurant_menu_rounded,
            title: 'search_not_found'.tr,
            subtitle: 'search_not_found_desc'.tr,
          );
        }

        final isKhmer = themeCtrl.isKhmer;
        final profileId = authCtrl.currentUser.value?.userProfileId;

        return RefreshIndicator(
          onRefresh: controller.loadInitial,
          child: CustomScrollView(
            controller: controller.scrollController,
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 0.76,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final recipe = controller.recipes[index];
                      return Obx(
                        () => RecipeCard(
                          title: recipe.localizedTitle(isKhmer),
                          imageUrl: recipe.primaryImageUrl,
                          duration: recipe.duration,
                          category: recipe.category.localizedName(isKhmer),
                          isFavorite: favCtrl.isFavorite(recipe.id),
                          onTap: () => Get.toNamed(
                            AppRoutes.recipeDetail,
                            arguments: recipe,
                          ),
                          onFavoriteTap: profileId == null
                              ? null
                              : () => favCtrl.toggleFavorite(
                                    recipeId: recipe.id,
                                    profileId: profileId,
                                  ),
                        ),
                      );
                    },
                    childCount: controller.recipes.length,
                  ),
                ),
              ),
              if (controller.isLoadingMore.value)
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}
