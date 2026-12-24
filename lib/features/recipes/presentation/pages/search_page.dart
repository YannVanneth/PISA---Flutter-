import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/routes/app_routes.dart';
import 'package:pisa/core/theme/theme_controller.dart';
import 'package:pisa/core/widgets/recipe_card.dart';
import 'package:pisa/core/widgets/state_views.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';
import 'package:pisa/features/favorites/presentation/controllers/favorite_controller.dart';
import 'package:pisa/features/recipes/presentation/controllers/search_controller.dart';

class SearchPage extends GetView<RecipeSearchController> {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authCtrl = Get.find<AuthController>();
    final favCtrl = Get.find<FavoriteController>();
    final themeCtrl = Get.find<ThemeController>();
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: controller.queryCtrl,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'search_hint'.tr,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            filled: false,
            contentPadding: EdgeInsets.zero,
          ),
        ),
        actions: [
          IconButton(
            onPressed: controller.clearFilters,
            icon: const Icon(Icons.clear_rounded),
            tooltip: 'filter_Reset'.tr,
          ),
        ],
      ),
      body: Column(
        children: [
          // Mode chips
          SizedBox(
            height: 48,
            child: Obx(
              () => ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  ChoiceChip(
                    label: Text('filter_all'.tr),
                    selected: controller.mode.value == RecipeSearchMode.all,
                    onSelected: (_) => controller.setMode(RecipeSearchMode.all),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: const Text('Recipes'),
                    selected: controller.mode.value == RecipeSearchMode.name,
                    onSelected: (_) =>
                        controller.setMode(RecipeSearchMode.name),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text('select_category'.tr),
                    selected:
                        controller.mode.value == RecipeSearchMode.category,
                    onSelected: (_) =>
                        controller.setMode(RecipeSearchMode.category),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text('detail_ingredient'.tr),
                    selected:
                        controller.mode.value == RecipeSearchMode.ingredient,
                    onSelected: (_) =>
                        controller.setMode(RecipeSearchMode.ingredient),
                  ),
                ],
              ),
            ),
          ),

          // Contextual category / ingredient filter chips
          Obx(() {
            final isKhmer = themeCtrl.isKhmer;
            if (controller.mode.value == RecipeSearchMode.category &&
                controller.categories.isNotEmpty) {
              return SizedBox(
                height: 46,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: controller.categories.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (_, index) {
                    final cat = controller.categories[index];
                    final selected =
                        controller.selectedCategory.value == cat.nameEn;
                    return FilterChip(
                      label: Text(cat.localizedName(isKhmer)),
                      selected: selected,
                      onSelected: (_) => controller.selectCategory(cat.nameEn),
                    );
                  },
                ),
              );
            }

            if (controller.mode.value == RecipeSearchMode.ingredient &&
                controller.ingredients.isNotEmpty) {
              return SizedBox(
                height: 46,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: controller.ingredients.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (_, index) {
                    final ing = controller.ingredients[index];
                    final selected =
                        controller.selectedIngredients.contains(ing.nameEn);
                    return FilterChip(
                      label: Text(ing.localizedName(isKhmer)),
                      selected: selected,
                      onSelected: (_) => controller.toggleIngredient(ing.nameEn),
                    );
                  },
                ),
              );
            }
            return const SizedBox.shrink();
          }),

          Divider(height: 1, color: scheme.outline),

          // Results
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value && controller.results.isEmpty) {
                return const SingleChildScrollView(child: RecipeShimmerGrid());
              }

              if (controller.results.isEmpty) {
                return EmptyStateView(
                  icon: Icons.search_off_rounded,
                  title: 'search_not_found'.tr,
                  subtitle: 'search_not_found_desc'.tr,
                );
              }

              final isKhmer = themeCtrl.isKhmer;
              final profileId = authCtrl.currentUser.value?.userProfileId;

              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.76,
                ),
                itemCount: controller.results.length,
                itemBuilder: (context, index) {
                  final recipe = controller.results[index];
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
              );
            }),
          ),
        ],
      ),
    );
  }
}
