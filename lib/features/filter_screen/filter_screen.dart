import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_icon.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/core/widgets/pisa_widgets.dart';
import 'package:pisa/features/filter_screen/controller/filter_controller.dart';
import 'package:pisa/features/home_screen/model/user_model.dart';
import 'package:waterfall_flow/waterfall_flow.dart';

import '../favorite_screen/controller/favorite_controller.dart';
import '../home_screen/model/recipe_model.dart';

class FilterScreen extends GetView<FilterController> {
  @override
  Widget build(BuildContext context) {
    final filterController = Get.find<FilterController>();
    final account = Get.arguments as UserModel;

    return Scaffold(
      appBar: AppBar(
        title: Obx(() {
          if (filterController.isLoading.value &&
              filterController.recipes.isEmpty) {
            return Text("${'filter_loading'.tr}...");
          }
          var categoryName = controller.getLocalizedCategory(filterController.recipes.first);
          return Obx(() => Text(
              filterController.selectedCategoryId.value == 0
                  ? (filterController.sortRating.value == 'desc'
                  ? 'filter_popular'.tr
                  : 'filter_allrecipes'.tr)
                  : (filterController.recipes.isNotEmpty
                  ? categoryName
                  : 'category_label'.trParams({
                'id': filterController.selectedCategoryId.value.toString()
              }))
          ));

        }),
      ),
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
          child: Obx(() {
            // Show loading indicator when first loading
            if (filterController.isLoading.value &&
                filterController.recipes.isEmpty) {
              return Center(child: CircularProgressIndicator());
            }

            if (filterController.hasError?.value == true &&
                filterController.recipes.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(filterController.errorMessage?.value ??
                        'Failed to load recipes'),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => filterController.fetchRecipes(page: 1),
                      child: Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            // Show empty state
            if (filterController.recipes.isEmpty) {
              return Center(
                child: Text('No recipes found for this category'),
              );
            }

            // Show recipes with waterfall layout
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Container(
                    padding: EdgeInsets.only(top: 10),
                    height: MediaQuery.of(context).size.height * 0.8,
                    child: WaterfallFlow.builder(
                      controller: filterController.scrollController,
                      padding: const EdgeInsets.all(5.0),
                      gridDelegate: SliverWaterfallFlowDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10.0,
                        mainAxisSpacing: 10.0,
                        lastChildLayoutTypeBuilder: (index) =>
                        index == filterController.recipes.length
                            ? LastChildLayoutType.foot
                            : LastChildLayoutType.none,
                      ),
                      itemBuilder: (context, index) {
                        if (index == filterController.recipes.length) {
                          return filterController.isLoading.value
                              ? const Center(child: CircularProgressIndicator())
                              : SizedBox.shrink();
                        }
                        final item = filterController.recipes[index];
                        return content(item, account);
                      },
                      itemCount: filterController.recipes.length +
                          (filterController.hasMore.value ? 1 : 0),
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget content(RecipeModel item, UserModel account) {
    final favController = Get.find<FavoriteController>();
    final recipeId = item.recipesId;
    final title = controller.getLocalizedTitle(item);

    final isItemFavorite = favController.getFavoriteNotifier(recipeId).value.obs;

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(
                  Radius.circular(10),
                ),
              ),
              child: Bounceable(
                scaleFactor:0.6,
                onTap: () {
                  controller.navigateToDetail(item, account);
                },
                child: CachedNetworkImage(
                    imageUrl: item.recipesImageUrl.first,
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) => Container(
                      color: AppColor.texttieraryColor,
                      height: Get.height * 0.2,
                      child: Center(
                        child: Icon(
                          Icons.error,
                          color: AppColor.secondaryColor,
                          size: 24,
                        ),
                      ),
                    )
                ),
              ),
            ),
            Positioned(
              right: 5,
              top: 5,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: Container(
                    width: 40,
                    height: 40,
                    color: Colors.white.withOpacity(0.5),
                    child: IconButton(
                      onPressed: () async {
                        try {
                          isItemFavorite.value = !isItemFavorite.value;

                          await favController.toggleFavorite(
                              recipeId, account.userProfileId ?? 0);

                          favController.getFavoriteNotifier(recipeId).value = isItemFavorite.value;
                        } catch (e) {
                          isItemFavorite.value = !isItemFavorite.value;

                          print("Error toggling favorite: $e");
                          Get.snackbar(
                            'Error',
                            'Failed to update favorite status',
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: Colors.red.withOpacity(0.8),
                            colorText: Colors.white,
                          );
                        }
                      },
                      icon: Obx(() => SvgPicture.asset(
                        isItemFavorite.value
                            ? 'assets${PisaIcon.fillHeart}'
                            : 'assets${PisaIcon.heartNoFill}',
                        height: 24,
                        width: 24,
                        colorFilter: ColorFilter.mode(
                          AppColor.secondaryColor,
                          BlendMode.srcIn,
                        ),
                      )),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        Text(
          '${'filter_duration'.tr} ${item.recipesDuration ?? ''} ${'filter_minutes'.tr}',
          style: TextStyle(
            color: AppColor.textSecondaryColor,
          ),
        ),
        Text(
          title,
          style: TextStyle(
            color: AppColor.secondaryColor,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(
          height: 5,
        ),
      ],
    );
  }
}
