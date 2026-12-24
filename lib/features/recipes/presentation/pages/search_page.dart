import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/routes/app_routes.dart';
import 'package:pisa/core/theme/app_colors.dart';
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
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: 8),
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: scheme.outline),
            ),
            child: TextField(
              controller: controller.queryCtrl,
              autofocus: true,
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                hintText: 'search_hint'.tr,
                prefixIcon: Icon(
                  Icons.search_rounded,
                  size: 20,
                  color: scheme.onSurfaceVariant,
                ),
                suffixIcon: IconButton(
                  onPressed: controller.clearFilters,
                  icon: const Icon(Icons.close_rounded, size: 18),
                  tooltip: 'filter_Reset'.tr,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 6),
          // Mode Selector Pills
          SizedBox(
            height: 44,
            child: Obx(
              () => ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _SearchModeChip(
                    label: 'filter_all'.tr,
                    selected: controller.mode.value == RecipeSearchMode.all,
                    onTap: () => controller.setMode(RecipeSearchMode.all),
                  ),
                  const SizedBox(width: 8),
                  _SearchModeChip(
                    label: 'Recipes',
                    selected: controller.mode.value == RecipeSearchMode.name,
                    onTap: () => controller.setMode(RecipeSearchMode.name),
                  ),
                  const SizedBox(width: 8),
                  _SearchModeChip(
                    label: 'select_category'.tr,
                    selected:
                        controller.mode.value == RecipeSearchMode.category,
                    onTap: () => controller.setMode(RecipeSearchMode.category),
                  ),
                  const SizedBox(width: 8),
                  _SearchModeChip(
                    label: 'detail_ingredient'.tr,
                    selected:
                        controller.mode.value == RecipeSearchMode.ingredient,
                    onTap: () =>
                        controller.setMode(RecipeSearchMode.ingredient),
                  ),
                ],
              ),
            ),
          ),

          // Contextual category / ingredient chips
          Obx(() {
            final isKhmer = themeCtrl.isKhmer;
            if (controller.mode.value == RecipeSearchMode.category &&
                controller.categories.isNotEmpty) {
              return Padding(
                padding: const EdgeInsets.only(top: 6),
                child: SizedBox(
                  height: 42,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: controller.categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (_, index) {
                      final cat = controller.categories[index];
                      final selected =
                          controller.selectedCategory.value == cat.nameEn;
                      return FilterChip(
                        label: Text(cat.localizedName(isKhmer)),
                        selected: selected,
                        onSelected: (_) =>
                            controller.selectCategory(cat.nameEn),
                      );
                    },
                  ),
                ),
              );
            }

            if (controller.mode.value == RecipeSearchMode.ingredient &&
                controller.ingredients.isNotEmpty) {
              return Padding(
                padding: const EdgeInsets.only(top: 6),
                child: SizedBox(
                  height: 42,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: controller.ingredients.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (_, index) {
                      final ing = controller.ingredients[index];
                      final selected =
                          controller.selectedIngredients.contains(ing.nameEn);
                      return FilterChip(
                        label: Text(ing.localizedName(isKhmer)),
                        selected: selected,
                        onSelected: (_) =>
                            controller.toggleIngredient(ing.nameEn),
                      );
                    },
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          }),

          // Live Result Count Bar
          Obx(() {
            if (controller.isLoading.value && controller.results.isEmpty) {
              return const SizedBox.shrink();
            }
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
              child: Row(
                children: [
                  Text(
                    '${controller.results.length} recipes',
                    style: textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
          }),

          // Results Grid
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
                  actionLabel: 'filter_Reset'.tr,
                  onAction: controller.clearFilters,
                );
              }

              final isKhmer = themeCtrl.isKhmer;
              final profileId = authCtrl.currentUser.value?.userProfileId;

              return GridView.builder(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.74,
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

class _SearchModeChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SearchModeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: selected
              ? (isDark ? AppColors.accentGold : AppColors.primary)
              : scheme.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected ? Colors.transparent : scheme.outline,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: selected
                ? (isDark ? const Color(0xFF09090B) : Colors.white)
                : scheme.onSurface,
          ),
        ),
      ),
    );
  }
}
