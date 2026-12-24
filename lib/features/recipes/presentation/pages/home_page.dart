import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pisa/core/routes/app_routes.dart';
import 'package:pisa/core/theme/app_colors.dart';
import 'package:pisa/core/theme/theme_controller.dart';
import 'package:pisa/core/utils/app_assets.dart';
import 'package:pisa/core/widgets/recipe_card.dart';
import 'package:pisa/core/widgets/state_views.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';
import 'package:pisa/features/favorites/presentation/controllers/favorite_controller.dart';
import 'package:pisa/features/notifications/presentation/controllers/notification_controller.dart';
import 'package:pisa/features/recipes/domain/entities/recipe_entities.dart';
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

  static final _categories = [
    _QuickCategory(
      id: 1,
      labelKey: 'home_soup_category',
      iconAsset: appAssets.icons.soup,
    ),
    _QuickCategory(
      id: 2,
      labelKey: 'home_fried_category',
      iconAsset: appAssets.icons.fry,
    ),
    _QuickCategory(
      id: 3,
      labelKey: 'home_grill_category',
      iconAsset: appAssets.icons.grill,
    ),
    _QuickCategory(
      id: 4,
      labelKey: 'home_bakery_category',
      iconAsset: appAssets.icons.bakery,
    ),
    _QuickCategory(
      id: 0,
      labelKey: 'home_other_category',
      iconAsset: appAssets.icons.others,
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
        bottom: false,
        child: RefreshIndicator(
          onRefresh: homeCtrl.loadAll,
          child: CustomScrollView(
            controller: homeCtrl.scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // Clean Editorial Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 14, 16, 10),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(13),
                        child: Image.asset(
                          appAssets.icon.pisaLogo,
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
                                '${homeCtrl.greetingKey.tr}, ${user?.firstName ?? 'Chef'}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                "What's cooking today?",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.3,
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                      Obx(() {
                        final unread = notiCtrl.unreadCount;
                        return Container(
                          decoration: BoxDecoration(
                            color: scheme.surface,
                            shape: BoxShape.circle,
                            border: Border.all(color: scheme.outline),
                          ),
                          child: IconButton(
                            onPressed: () =>
                                Get.toNamed(AppRoutes.notifications),
                            icon: Badge(
                              isLabelVisible: unread > 0,
                              backgroundColor: AppColors.accentAmber,
                              label: Text('$unread'),
                              child: const Icon(
                                Icons.notifications_none_rounded,
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),

              // Minimalist Search Bar
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 6, 20, 18),
                  child: Material(
                    color: scheme.surface,
                    borderRadius: BorderRadius.circular(16),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => Get.toNamed(AppRoutes.search),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 13,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: scheme.outline),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.search_rounded,
                              color: scheme.onSurfaceVariant,
                              size: 21,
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
                            Container(
                              padding: const EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: scheme.surfaceContainerHighest,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                Icons.tune_rounded,
                                size: 17,
                                color: scheme.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Sleek Obsidian Magazine Hero Card
              SliverToBoxAdapter(
                child: Obx(() {
                  if (homeCtrl.popularRecipes.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  final featured = homeCtrl.popularRecipes.first;
                  final isKhmer = themeCtrl.isKhmer;
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    child: _FeaturedHeroCard(
                      recipe: featured,
                      isKhmer: isKhmer,
                      onTap: () => Get.toNamed(
                        AppRoutes.recipeDetail,
                        arguments: featured,
                      ),
                    ),
                  );
                }),
              ),

              // Clean Category Pills
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 46,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final cat = _categories[index];
                      return Material(
                        color: scheme.surface,
                        borderRadius: BorderRadius.circular(24),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(24),
                          onTap: () => Get.toNamed(
                            AppRoutes.filter,
                            arguments: {
                              'title': cat.labelKey.tr,
                              'categoryId': cat.id == 0 ? null : cat.id,
                            },
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: scheme.outline),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(
                                  cat.iconAsset,
                                  width: 17,
                                  height: 17,
                                  colorFilter: const ColorFilter.mode(
                                    AppColors.accentAmber,
                                    BlendMode.srcIn,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  cat.labelKey.tr,
                                  style: textTheme.labelMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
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
                  padding: const EdgeInsets.fromLTRB(20, 24, 14, 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'home_popular_recipe'.tr,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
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
                        child: Text(
                          'home_see_all'.tr,
                          style: const TextStyle(
                            color: AppColors.accentAmber,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Popular Horizontal Carousel
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 228,
                  child: Obx(() {
                    if (homeCtrl.isLoadingPopular.value &&
                        homeCtrl.popularRecipes.isEmpty) {
                      return ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: 3,
                        separatorBuilder: (_, _) => const SizedBox(width: 14),
                        itemBuilder: (_, _) => Container(
                          width: 180,
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      );
                    }

                    final isKhmer = themeCtrl.isKhmer;
                    final profileId =
                        authCtrl.currentUser.value?.userProfileId;

                    return ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: homeCtrl.popularRecipes.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 14),
                      itemBuilder: (context, index) {
                        final recipe = homeCtrl.popularRecipes[index];
                        return SizedBox(
                          width: 182,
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

              // All Recipes Section Header + Live Quick Filters
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
                      child: Text(
                        'all_recipes'.tr,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 38,
                      child: Obx(() {
                        final active = homeCtrl.activeQuickFilter.value;
                        const labels = [
                          'All',
                          'Quick ≤25m',
                          'Soup',
                          'Stir-Fry',
                          'Grill',
                        ];
                        final isDark =
                            Theme.of(context).brightness == Brightness.dark;
                        return ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: labels.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 8),
                          itemBuilder: (_, idx) {
                            final selected = active == idx;
                            return GestureDetector(
                              onTap: () => homeCtrl.activeQuickFilter.value = idx,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 180),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? (isDark
                                          ? AppColors.accentGold
                                          : AppColors.primary)
                                      : scheme.surface,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: selected
                                        ? Colors.transparent
                                        : scheme.outline,
                                  ),
                                ),
                                child: Text(
                                  labels[idx],
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: selected
                                        ? (isDark
                                            ? const Color(0xFF09090B)
                                            : Colors.white)
                                        : scheme.onSurface,
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      }),
                    ),
                    const SizedBox(height: 14),
                  ],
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
                final visibleRecipes = homeCtrl.filteredRecipes;

                if (visibleRecipes.isEmpty) {
                  return SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 100),
                      child: EmptyStateView(
                        icon: Icons.filter_list_off_rounded,
                        title: 'search_not_found'.tr,
                        subtitle: 'Try selecting another quick filter.',
                        actionLabel: 'Show All',
                        onAction: () => homeCtrl.activeQuickFilter.value = 0,
                      ),
                    ),
                  );
                }

                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 108),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.74,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final recipe = visibleRecipes[index];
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
                      childCount: visibleRecipes.length,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeaturedHeroCard extends StatelessWidget {
  final RecipeEntity recipe;
  final bool isKhmer;
  final VoidCallback onTap;

  const _FeaturedHeroCard({
    required this.recipe,
    required this.isKhmer,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 176,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF18181B),
              Color(0xFF27272A),
              Color(0xFF312A22),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.16),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (recipe.primaryImageUrl != null &&
                recipe.primaryImageUrl!.isNotEmpty)
              Opacity(
                opacity: 0.32,
                child: AppNetworkImage(url: recipe.primaryImageUrl),
              ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accentGold,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.auto_awesome_rounded,
                              size: 12,
                              color: Color(0xFF09090B),
                            ),
                            SizedBox(width: 4),
                            Text(
                              "CHEF'S PICK",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.6,
                                color: Color(0xFF09090B),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.schedule_rounded,
                              size: 13,
                              color: AppColors.accentGold,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${recipe.duration.isEmpty ? '25' : recipe.duration} ${'home_duration'.tr}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              recipe.localizedTitle(isKhmer),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.titleLarge?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.3,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              recipe.localizedDescription(isKhmer),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodySmall?.copyWith(
                                color: Colors.white.withValues(alpha: 0.78),
                                height: 1.35,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Cook',
                              style: TextStyle(
                                color: Color(0xFF09090B),
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 14,
                              color: Color(0xFF09090B),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
