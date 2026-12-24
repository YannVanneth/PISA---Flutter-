import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pisa/core/routes/app_routes.dart';
import 'package:pisa/core/theme/theme_controller.dart';
import 'package:pisa/core/utils/app_assets.dart';
import 'package:pisa/core/widgets/recipe_card.dart';
import 'package:pisa/core/widgets/state_views.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';
import 'package:pisa/features/favorites/presentation/controllers/favorite_controller.dart';
import 'package:pisa/features/notifications/presentation/controllers/notification_controller.dart';
import 'package:pisa/features/recipes/presentation/controllers/home_controller.dart';

class _QuickCategory {
  final int id;
  final String labelKey;
  final String iconAsset;

  const _QuickCategory({
    required this.id,
    required this.labelKey,
    required this.iconAsset,
  });
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const _categories = [
    _QuickCategory(
      id: 1,
      labelKey: 'home_soup_category',
      iconAsset: AppAssets.soupIcon,
    ),
    _QuickCategory(
      id: 2,
      labelKey: 'home_fried_category',
      iconAsset: AppAssets.fryIcon,
    ),
    _QuickCategory(
      id: 3,
      labelKey: 'home_grill_category',
      iconAsset: AppAssets.grillIcon,
    ),
    _QuickCategory(
      id: 4,
      labelKey: 'home_bakery_category',
      iconAsset: AppAssets.bakeryIcon,
    ),
    _QuickCategory(
      id: 0,
      labelKey: 'home_other_category',
      iconAsset: AppAssets.othersIcon,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final homeCtrl = Get.find<HomeController>();
    final authCtrl = Get.find<AuthController>();
    final favCtrl = Get.find<FavoriteController>();
    final notiCtrl = Get.find<NotificationController>();
    final themeCtrl = Get.find<ThemeController>();

    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: homeCtrl.loadAll,
          child: CustomScrollView(
            controller: homeCtrl.scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          AppAssets.logo,
                          width: 42,
                          height: 42,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Obx(() {
                          final user = authCtrl.currentUser.value;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                homeCtrl.greetingKey.tr,
                                style: textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                user?.fullName ?? 'PISA Chef',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                      Obx(() {
                        final unread = notiCtrl.unreadCount;
                        return IconButton(
                          onPressed: () => Get.toNamed(AppRoutes.notifications),
                          icon: Badge(
                            isLabelVisible: unread > 0,
                            label: Text('$unread'),
                            child: const Icon(Icons.notifications_outlined),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),

              // Search Bar (tappable -> SearchPage)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => Get.toNamed(AppRoutes.search),
                    child: Ink(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: scheme.outline),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.search_rounded,
                            color: scheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'home_search'.tr,
                              style: textTheme.bodyMedium?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.tune_rounded,
                            size: 20,
                            color: scheme.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Quick Categories
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 92,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final cat = _categories[index];
                      return InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => Get.toNamed(
                          AppRoutes.filter,
                          arguments: {
                            'title': cat.labelKey.tr,
                            'categoryId': cat.id == 0 ? null : cat.id,
                          },
                        ),
                        child: Container(
                          width: 78,
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 6,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.surface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: scheme.outline),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: scheme.primaryContainer
                                      .withValues(alpha: 0.7),
                                  shape: BoxShape.circle,
                                ),
                                child: SvgPicture.asset(
                                  cat.iconAsset,
                                  width: 22,
                                  height: 22,
                                  colorFilter: ColorFilter.mode(
                                    scheme.primary,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                cat.labelKey.tr,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.labelSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Popular Section Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 12, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'home_popular_recipe'.tr,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextButton(
                        onPressed: () => Get.toNamed(
                          AppRoutes.filter,
                          arguments: {
                            'title': 'home_popular_recipe'.tr,
                            'sortRating': 'desc',
                          },
                        ),
                        child: Text('home_see_all'.tr),
                      ),
                    ],
                  ),
                ),
              ),

              // Popular Horizontal Carousel
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 220,
                  child: Obx(() {
                    if (homeCtrl.isLoadingPopular.value &&
                        homeCtrl.popularRecipes.isEmpty) {
                      return ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: 3,
                        separatorBuilder: (_, _) => const SizedBox(width: 14),
                        itemBuilder: (_, _) => Container(
                          width: 175,
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      );
                    }

                    final isKhmer = themeCtrl.isKhmer;
                    final profileId =
                        authCtrl.currentUser.value?.userProfileId;

                    return ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: homeCtrl.popularRecipes.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 14),
                      itemBuilder: (context, index) {
                        final recipe = homeCtrl.popularRecipes[index];
                        return SizedBox(
                          width: 178,
                          child: Obx(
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
                          ),
                        );
                      },
                    );
                  }),
                ),
              ),

              // All Recipes Section Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 22, 16, 10),
                  child: Text(
                    'all_recipes'.tr,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              // All Recipes Grid
              Obx(() {
                if (homeCtrl.isLoadingRecipes.value &&
                    homeCtrl.recipes.isEmpty) {
                  return const SliverToBoxAdapter(child: RecipeShimmerGrid());
                }

                if (homeCtrl.errorMessage.value.isNotEmpty &&
                    homeCtrl.recipes.isEmpty) {
                  return SliverToBoxAdapter(
                    child: EmptyStateView(
                      icon: Icons.error_outline_rounded,
                      title: 'Could not load recipes',
                      subtitle: homeCtrl.errorMessage.value,
                      actionLabel: 'retry'.tr,
                      onAction: homeCtrl.loadAll,
                    ),
                  );
                }

                final isKhmer = themeCtrl.isKhmer;
                final profileId = authCtrl.currentUser.value?.userProfileId;

                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.76,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final recipe = homeCtrl.recipes[index];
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
                      childCount: homeCtrl.recipes.length,
                    ),
                  ),
                );
              }),

              // Pagination loader
              SliverToBoxAdapter(
                child: Obx(() {
                  if (!homeCtrl.isLoadingMore.value) {
                    return const SizedBox(height: 16);
                  }
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
