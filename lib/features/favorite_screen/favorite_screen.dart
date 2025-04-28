import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/features/home_screen/model/user_model.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/widgets/pisa_food_item_card.dart';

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
        Get.find<FavoriteController>()
            .loadFavorites(account.userProfileId!);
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
          child: body(controller),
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

          if (favItem.recipemodel.isEmpty ||
              favItem.recipemodel.first.recipesImageUrl.isEmpty) {
            return const Center(child: Text("No Image Available"));
          }

          if (favItem.isNull) {
            return const Center(child: Text("No Data"));
          }

          final isFavorite = ValueNotifier<bool>(
            favItem.favoriteStatus == 1,
          );

          return PisaFoodItemCard(
            imageUrl: favItem.recipemodel.first.recipesImageUrl.first,
            name: favItem.recipemodel.first.recipesTitleEn,
            duration: 10,
            rating: 4.5,
            onTap: () {
              Get.toNamed(
                RoutesName.details,
                arguments: favItem.recipemodel.first,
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
}
