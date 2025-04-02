import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/widgets/pisa_food_item_card.dart';

import 'controller/favorite_controller.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    return GetX(
      init: FavoriteController(),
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
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return PisaFoodItemCard(
            imageUrl: controller.imageUrl.value,
            name: controller.name.value,
            duration: 10,
            rating: 4.5,
            onTap: () {
              Get.toNamed(RoutesName.details);
            },
            onFavoritePressed: (value) {},
            heroTag: 'wishlist_${controller.imageUrl.value}_$index',
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemCount: 10,
      ),
    );
  }
}
