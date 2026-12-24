import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/routes/app_routes.dart';
import 'package:pisa/core/theme/app_colors.dart';
import 'package:pisa/core/theme/theme_controller.dart';
import 'package:pisa/core/widgets/recipe_card.dart';
import 'package:pisa/core/widgets/state_views.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';
import 'package:pisa/features/favorites/presentation/controllers/favorite_controller.dart';
import 'package:pisa/features/navigation/presentation/controllers/navigation_controller.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favCtrl = Get.find<FavoriteController>();
    final authCtrl = Get.find<AuthController>();
    final themeCtrl = Get.find<ThemeController>();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text('nav_favorite'.tr),
            const SizedBox(width: 10),
            Obx(() {
              final count = favCtrl.favorites.length;
              if (count == 0) return const SizedBox.shrink();
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$count',
                  style: textTheme.labelSmall?.copyWith(
                    color: AppColors.accentAmber,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              );
            }),
          ],
        ),
      ),
      body: Obx(() {
        final profileId = authCtrl.currentUser.value?.userProfileId;

        if (favCtrl.isLoading.value && favCtrl.favorites.isEmpty) {
          return const SingleChildScrollView(child: RecipeShimmerGrid());
        }

        if (favCtrl.favorites.isEmpty) {
          return RefreshIndicator(
            onRefresh: () async {
              if (profileId != null) await favCtrl.loadFavorites(profileId);
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.62,
                  child: EmptyStateView(
                    icon: Icons.favorite_border_rounded,
                    title: 'fav_no_favorite'.tr,
                    subtitle: 'fav_no_favorite_desc'.tr,
                    actionLabel: 'Explore Recipes',
                    onAction: () {
                      if (Get.isRegistered<NavigationController>()) {
                        Get.find<NavigationController>().changeTab(0);
                      }
                    },
                  ),
                ),
              ],
            ),
          );
        }

        final isKhmer = themeCtrl.isKhmer;
        return RefreshIndicator(
          onRefresh: () async {
            if (profileId != null) await favCtrl.loadFavorites(profileId);
          },
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 108),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 0.74,
            ),
            itemCount: favCtrl.favorites.length,
            itemBuilder: (context, index) {
              final fav = favCtrl.favorites[index];
              final recipe = fav.recipe;
              return RecipeCard(
                title: recipe.localizedTitle(isKhmer),
                imageUrl: recipe.primaryImageUrl,
                duration: recipe.duration,
                category: recipe.category.localizedName(isKhmer),
                isFavorite: true,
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
              );
            },
          ),
        );
      }),
    );
  }
}
