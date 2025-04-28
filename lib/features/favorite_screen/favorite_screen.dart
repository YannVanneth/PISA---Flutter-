import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_icon.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/features/home_screen/model/recipe_model.dart';
import 'package:pisa/features/home_screen/model/user_model.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/widgets/pisa_food_item_card.dart';
import 'package:waterfall_flow/waterfall_flow.dart';

import 'controller/favorite_controller.dart';

class FavoriteScreen extends GetView<FavoriteController> {
  UserModel account;

  FavoriteScreen({super.key, UserModel? account})
      : account = account ?? UserModel();

  @override
  Widget build(BuildContext context) {
    return GetX(
      init: FavoriteController(),
      initState: (_) {
        Get.find<FavoriteController>().loadFavorites(account.userProfileId!);
      },
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(
            'favorite'.tr,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: controller.padding.value,
            vertical: 16,
          ),
          child: bodyRecipesCard(),
        ),
      ),
    );
  }

  Widget body(FavoriteController controller) {
    return SizedBox(
      width: Get.width,
      child: ListView.separated(
        itemCount: controller.favoriteList.length,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          final favItem = controller.favoriteList[index];

          if (favItem.recipemodel.isNull ||
              favItem.recipemodel.recipesImageUrl.isEmpty) {
            return const Center(child: Text("No Image Available"));
          }

          if (favItem.isNull) {
            return const Center(child: Text("No Data"));
          }

          final isFavorite = ValueNotifier<bool>(
            favItem.favoriteStatus == 1,
          );

          return PisaFoodItemCard(
            imageUrl: favItem.recipemodel.recipesImageUrl.first,
            name: favItem.recipemodel.recipesTitleEn,
            duration: 10,
            rating: 4.5,
            onTap: () {
              Get.toNamed(
                RoutesName.details,
                arguments: favItem.recipemodel,
              );
            },
            isFavorite: isFavorite,
            onFavoritePressed: (isFav) {
              controller.removeFavorite(
                favItem.recipesId,
                account.userProfileId!,
              );
              controller.update();
            },
            heroTag: 'wishlist_${favItem.recipesId}_$index',
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 16),
      ),
    );
  }

  Widget bodyRecipesCard() {
    return controller.favoriteList.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.heart_broken,
                  size: 48,
                ),
                SizedBox(height: 10),
                Text(
                  'fav_no_favorite'.tr,
                  style: TextStyle(
                    color: AppColor.textSecondaryColor,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          )
        : CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.only(top: 10),
                  height: Get.height * 0.8,
                  child: WaterfallFlow.builder(
                    padding: const EdgeInsets.all(5.0),
                    gridDelegate:
                        SliverWaterfallFlowDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10.0,
                      mainAxisSpacing: 10.0,
                      lastChildLayoutTypeBuilder: (index) =>
                          index == controller.favoriteList.length
                              ? LastChildLayoutType.foot
                              : LastChildLayoutType.none,
                    ),
                    itemBuilder: (context, index) {
                      if (index == controller.favoriteList.length) {
                        return controller.isLoading.value
                            ? const Center(child: CircularProgressIndicator())
                            : SizedBox.shrink();
                      }
                      final item = controller.favoriteList[index];
                      return content(item.recipemodel, account);
                    },
                    itemCount: controller.favoriteList.length +
                        (controller.hasMore.value ? 1 : 0),
                  ),
                ),
              ),
            ],
          );
  }

  Widget content(RecipeModel item, UserModel account) {
    final favController = Get.find<FavoriteController>();
    final recipeId = item.recipesId;
    final title = controller.getLocalizedTitle(item);

    final isItemFavorite =
        favController.getFavoriteNotifier(recipeId).value.obs;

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
                scaleFactor: 0.6,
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
                        )),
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

                          favController.getFavoriteNotifier(recipeId).value =
                              isItemFavorite.value;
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
