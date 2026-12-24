import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/routes/app_routes.dart';
import 'package:pisa/core/theme/theme_controller.dart';
import 'package:pisa/core/widgets/recipe_card.dart';
import 'package:pisa/core/widgets/state_views.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';
import 'package:pisa/features/favorites/presentation/controllers/favorite_controller.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favCtrl = Get.find<FavoriteController>();
    final authCtrl = Get.find<AuthController>();
    final themeCtrl = Get.find<ThemeController>();

    return Scaffold(
      appBar: AppBar(title: Text('nav_favorite'.tr)),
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
                  height: MediaQuery.of(context).size.height * 0.65,
                  child: EmptyStateView(
                    icon: Icons.favorite_border_rounded,
                    title: 'fav_no_favorite'.tr,
                    subtitle: 'fav_no_favorite_desc'.tr,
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
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 0.76,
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
