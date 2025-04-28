import 'package:cached_network_image/cached_network_image.dart';
import 'package:enhanced_paginated_view/enhanced_paginated_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m3_carousel/m3_carousel.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/core/widgets/pisa_widgets.dart';
import 'package:pisa/features/filter_screen/controller/filter_controller.dart';
import 'package:pisa/features/notification/controller/notification_controller.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/translations/pisa_localizations.dart';
import 'package:pisa/widgets/pisa_food_item_card.dart';
import 'package:soft_edge_blur/soft_edge_blur.dart';

import '../../favorite_screen/controller/favorite_controller.dart';
import '../controller/home_controller.dart';
import '../model/recipe_model.dart';
import '../model/user_model.dart';

class HomeView extends GetView<HomeController> {
  UserModel account;

  HomeView({super.key, UserModel? account}) : account = account ?? UserModel();

  @override
  Widget build(BuildContext context) {
    Get.find<FavoriteController>().loadFavorites(account.userProfileId ?? 0);
    Get.put(HomeController(account: account));
    Get.lazyPut(()=> FilterController());
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    controller.greetingTime();
    return GetBuilder(
      init: controller,
      builder: (_) => Scaffold(
        backgroundColor: isDarkMode ? Colors.black : AppColor.secondaryColor,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(top: 15, bottom: 0),
            child: SingleChildScrollView(
              child: SizedBox(
                height: Get.height,
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: _appBar(context),
                    ),
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: 15,
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: _body(controller, context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _searchField(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Hero(
      tag: 'search_field',
      child: Material(
        type: MaterialType.transparency,
        child: Container(
          decoration: BoxDecoration(
            color: isDarkMode ? Colors.grey[800] : AppColor.primaryColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: TextField(
            autofocus: true,
            readOnly: true,
            style: TextStyle(
              color: isDarkMode ? Colors.white : AppColor.secondaryColor,
            ),
            onTap: () => Get.toNamed(RoutesName.search ,arguments: account),
            decoration: InputDecoration(
              hintText: 'home_search'.tr,
              hintStyle: TextStyle(
                color:
                    isDarkMode ? Colors.grey[400] : AppColor.textSecondaryColor,
              ),
              prefixIcon: Icon(
                Icons.search,
                weight: 0.1,
                color: isDarkMode ? Colors.grey[400] : null,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: isDarkMode
                      ? Colors.grey[600]!
                      : AppColor.texttieraryColor,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: isDarkMode
                      ? Colors.grey[600]!
                      : AppColor.texttieraryColor,
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              filled: true,
              fillColor: isDarkMode ? Colors.grey[800] : AppColor.primaryColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget _appBar(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    Widget header() {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  controller.greeting.value,
                  style: TextStyle(
                      color: isDarkMode ? Colors.white : AppColor.primaryColor),
                ),
                Bounceable(
                  onTap: controller.navigateToNotification,
                  child: Stack(
                    children: [
                      Icon(
                        size: 28,
                        Icons.notifications_none,
                        color:
                            isDarkMode ? Colors.white : AppColor.primaryColor,
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Obx(
                          () => Get.find<NotificationController>()
                                      .countUnreadNotifications() >
                                  0
                              ? Container(
                                  padding: EdgeInsets.all(
                                      Get.find<NotificationController>()
                                                  .countUnreadNotifications() >=
                                              10
                                          ? 3
                                          : 5),
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Text(
                                    Get.find<NotificationController>()
                                        .countUnreadNotifications()
                                        .toString(),
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                    ),
                                  ),
                                )
                              : SizedBox(),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            Text(
              "${account.firstName ?? "User"} !",
              style: TextStyle(
                fontSize: 28,
                color: isDarkMode ? Colors.white : AppColor.primaryColor,
                fontWeight: isDarkMode ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      height: Get.height * 0.18,
      child: Column(
        spacing: 20,
        children: [
          header(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 13),
            child: _searchField(context),
          ),
        ],
      ),
    );
  }

  Widget _body(HomeController controller, BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    Widget carouselFoodCard(
        {required String imageURL, String title = "សម្លកកូរ"}) {
      return SizedBox(
        height: Get.height * 0.3,
        child: Stack(
          children: [
            SoftEdgeBlur(
              edges: [
                EdgeBlur(
                  tintColor: Colors.black38,
                  type: EdgeType.bottomEdge,
                  size: 100,
                  sigma: 20,
                  controlPoints: [
                    ControlPoint(
                      position: 0.5,
                      type: ControlPointType.visible,
                    ),
                    ControlPoint(
                      position: 1,
                      type: ControlPointType.transparent,
                    )
                  ],
                )
              ],
              child: CachedNetworkImage(
                imageUrl: imageURL,
                height: Get.height * 0.3,
                width: Get.width,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    PisaWidgets.loadingImagePlaceholder(),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            ),
            Positioned(
              bottom: 0,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 28,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    Widget listCard(
        {required String imageURL,
        required String title,
        required String duration,
        required RecipeModel recipe}) {
      return Bounceable(
        onTap: () => controller.navigateToDetail(recipe, account),
        child: Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            color: isDarkMode ? Colors.grey.shade900 : AppColor.primaryColor,
            borderRadius: BorderRadius.all(
              Radius.circular(5),
            ),
            border: isDarkMode
                ? Border.all(color: Colors.grey.shade800, width: 0.5)
                : null,
          ),
          child: SizedBox(
            width: Get.width * 0.35,
            height: Get.height * 0.25,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Expanded(
                  flex: 3,
                  child: CachedNetworkImage(
                    imageUrl: imageURL,
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        PisaWidgets.loadingImagePlaceholder(),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      spacing: 5,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? Colors.white
                                : AppColor.secondaryColor,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.alarm,
                              color: isDarkMode
                                  ? Colors.grey.shade400
                                  : AppColor.textSecondaryColor,
                              size: 14,
                            ),
                            Text(
                              "$duration ${'home_duration'.tr}",
                              style: TextStyle(
                                color: isDarkMode
                                    ? Colors.grey.shade400
                                    : AppColor.textSecondaryColor,
                                fontSize: 12,
                              ),
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Icon(
                                    Icons.arrow_forward_ios_sharp,
                                    color: AppColor.secondaryColor,
                                    size: 14,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    Widget categoryCarouselSection() {
      final filterController = Get.find<FilterController>();

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (filterController.grillRecipes.isEmpty) {
          filterController.fetchCategoryRecipes(
              5, filterController.grillRecipes);
        }
      });

      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "home_dessert_category".tr,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode
                      ? AppColor.primaryColor
                      : AppColor.secondaryColor,
                ),
              ),
              Bounceable(
                onTap: () {
                  filterController.applyCategory(5);
                  Get.toNamed(RoutesName.filterscreen, arguments: account);
                },
                child: Text(
                  "home_see_all".tr,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode
                        ? AppColor.primaryColor
                        : AppColor.secondaryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Obx(() {
            if (filterController.grillRecipes.isEmpty) {
              return SizedBox(
                height: 200,
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColor.secondaryColor,
                  ),
                ),
              );
            }

            return M3Carousel(
              scrollAnimationDuration: 1,
              freeScroll: true,
              width: Get.width,
              height: 200,
              type: "hero",
              heroAlignment: "left",
              onTap: (int tapIndex) {
                final recipe = filterController.grillRecipes[tapIndex];
                controller.navigateToDetail(recipe, account);
              },
              children: List<Widget>.generate(
                filterController.grillRecipes.length,
                (index) {
                  final recipe = filterController.grillRecipes[index];
                  final title = controller.getLocalizedTitle(recipe);
                  return controller.isCarouselLoading.value
                      ? PisaWidgets.loadingCarouselCard()
                      : carouselFoodCard(
                          imageURL: recipe.recipesImageUrl.first,
                          title: title,
                        );
                },
              ),
            );
          }),
        ],
      );
    }

    Widget chefCard(RecipeModel item) {
      final title = controller.getLocalizedTitle(item);
      return Stack(
        children: [
          SoftEdgeBlur(
            edges: [
              EdgeBlur(
                tintColor: Colors.black38,
                type: EdgeType.bottomEdge,
                size: 60,
                sigma: 14,
                controlPoints: [
                  ControlPoint(
                    position: 0.5,
                    type: ControlPointType.visible,
                  ),
                  ControlPoint(
                    position: 1,
                    type: ControlPointType.transparent,
                  )
                ],
              )
            ],
            child: Container(
              clipBehavior: Clip.hardEdge,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
              child: CachedNetworkImage(
                imageUrl: item.recipesImageUrl.first,
                height: Get.height * 0.2,
                width: Get.width * 0.3,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    PisaWidgets.loadingImagePlaceholder(),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      );
    }

    Widget listCardSection() {
      var filterController = Get.find<FilterController>();
      return Column(
        spacing: 15,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("home_popular_recipe".tr,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode
                        ? AppColor.primaryColor
                        : AppColor.secondaryColor,
                  )),
              Bounceable(
                onTap: () {
                  filterController.applyCategory(null,
                      fromHomeNavigation: true);
                  Get.toNamed(RoutesName.filterscreen, arguments: account);
                },
                child: Text(
                  "home_see_all".tr,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode
                        ? AppColor.primaryColor
                        : AppColor.secondaryColor,
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 200,
            child: ListView.separated(
                itemCount: controller.popularRecipes.length,
                scrollDirection: Axis.horizontal,
                separatorBuilder: (context, index) => SizedBox(
                      width: 15,
                    ),
                itemBuilder: (context, index) {
                  final item = controller.popularRecipes[index];
                  var nameRecipe = controller.getLocalizedTitle(item);
                  return Bounceable(
                    onTap: () => controller.navigateToDetail(item, account),
                    child: listCard(
                        recipe: item,
                        title: nameRecipe,
                        duration: item.recipesDuration,
                        imageURL: item.recipesImageUrl.first),
                  );
                }),
          ),
        ],
      );
    }

    Widget chefHighlight() {
      final filterController = Get.find<FilterController>();
      final controller = Get.find<HomeController>();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (filterController.friedRecipes.isEmpty) {
          filterController.fetchCategoryRecipes(
              3, filterController.friedRecipes);
        }
      });

      return Column(
        spacing: 15,
        children: [
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("home_popular_recipe".tr,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: isDarkMode
                            ? AppColor.primaryColor
                            : AppColor.secondaryColor,
                      )),
                  Bounceable(
                    onTap: () {
                      Get.toNamed(RoutesName.filterscreen, arguments: account);
                    },
                    child: Text(
                      "home_see_all".tr,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: isDarkMode
                            ? AppColor.primaryColor
                            : AppColor.secondaryColor,
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 15),
              Obx(
                () => SizedBox(
                  height: 180,
                  child: ListView.separated(
                      // itemCount: controller.popularRecipes.length,
                      itemCount: filterController.friedRecipes.length,
                      scrollDirection: Axis.horizontal,
                      separatorBuilder: (context, index) => SizedBox(width: 15),
                      itemBuilder: (context, index) {
                        final item = filterController.friedRecipes[index];
                        var nameRecipe = controller.getLocalizedTitle(item);
                        return controller.isLoadingFried.value
                            ? PisaWidgets.loadingListScreen()
                            : Bounceable(
                                onTap: () =>
                                    controller.navigateToDetail(item, account),
                                child: listCard(
                                    recipe: item,
                                    title: nameRecipe,
                                    duration: item.recipesDuration,
                                    imageURL: item.recipesImageUrl.first),
                              );
                      }),
                ),
              ),
            ],
          ),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "home_fried_category".tr,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode
                          ? AppColor.primaryColor
                          : AppColor.secondaryColor,
                    ),
                  ),
                  Bounceable(
                    onTap: () {
                      filterController.applyCategory(3);
                      Get.toNamed(RoutesName.filterscreen, arguments: account);
                    },
                    child: Text(
                      "home_see_all".tr,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: isDarkMode
                            ? AppColor.primaryColor
                            : AppColor.secondaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              //         Obx(() {
              // if (filterController.friedRecipes.isEmpty) {
              // return SizedBox(
              // height: 180,
              // child: Center(
              // child: CircularProgressIndicator(
              // color: AppColor.secondaryColor,
              // ),
              // ),
              // );
              // }
              // });
              //     Row(
              //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //       children: [
              //         Text(
              //           "home_fried_category".tr,
              //           style: TextStyle(
              //             fontSize: 16,
              //             fontWeight: FontWeight.w500,
              //             color: isDarkMode
              //                 ? AppColor.primaryColor
              //                 : AppColor.secondaryColor,
              //           ),
              //         ),
              //         Bounceable(
              //           onTap: () {
              //             filterController.applyCategory(3);
              //             Get.toNamed(RoutesName.filterscreen, arguments: account);
              //           },
              //           child: Text(
              //             "home_see_all".tr,
              //             style: TextStyle(
              //               fontSize: 16,
              //               fontWeight: FontWeight.w500,
              //               color: isDarkMode
              //                   ? AppColor.primaryColor
              //                   : AppColor.secondaryColor,
              //             ),
              //           ),
              //         ),
            ],
          ),
          //     const SizedBox(height: 15),
          Obx(() {
            // Show loading indicator when list is empty and first loading
            if (filterController.friedRecipes.isEmpty) {
              return SizedBox(
                height: 180,
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColor.secondaryColor,
                  ),
                ),
              );
            }

            return SizedBox(
              height: 180,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: filterController.friedRecipes.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final recipe = filterController.friedRecipes[index];
                  return Bounceable(
                    onTap: () => controller.navigateToDetail(recipe, account),
                    child: chefCard(recipe),
                  );
                },
              ),
            );
          }),
        ],
      );
    }

    Widget listCard2() {
      final filterController = Get.find<FilterController>();
      final controller = Get.find<HomeController>();

      WidgetsBinding.instance.addPostFrameCallback(
        (_) {
          if (filterController.soupRecipes.isEmpty) {
            filterController.fetchCategoryRecipes(
                1, filterController.soupRecipes);
          }
        },
      );

      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'home_soup_category'.tr,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode
                        ? AppColor.primaryColor
                        : AppColor.secondaryColor,
                  ),
                ),
                Bounceable(
                  onTap: () {
                    filterController.applyCategory(1);
                    Get.toNamed(RoutesName.filterscreen, arguments: account);
                  },
                  child: Text(
                    "home_see_all".tr,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode
                          ? AppColor.primaryColor
                          : AppColor.secondaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          Container(
            height: Get.height * 0.35,
            width: Get.width,
            padding: const EdgeInsets.symmetric(vertical: 10),
            color: isDarkMode ? Colors.black : AppColor.secondaryColor,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "home_khmer_food".tr,
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode
                          ? AppColor.primaryColor
                          : AppColor.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Obx(() {
                    if (filterController.soupRecipes.isEmpty) {
                      return Expanded(
                        child: SizedBox(
                          height: Get.height * 0.25,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: isDarkMode
                                  ? Colors.white
                                  : AppColor.primaryColor,
                            ),
                          ),
                        ),
                      );
                    }

                    return SizedBox(
                      height: 180,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: filterController.friedRecipes.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final recipe = filterController.friedRecipes[index];
                          return controller.isLoadingPopular.value
                              ? PisaWidgets.loadingListScreen()
                              : chefCard(recipe);
                        },
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      );
    }

    // Widget listCard2() {
    //   final filterController = Get.find<FilterController>();
    //   final controller = Get.find<HomeController>();
    //
    //   WidgetsBinding.instance.addPostFrameCallback(
    //     (_) {
    //       if (filterController.soupRecipes.isEmpty) {
    //         filterController.fetchCategoryRecipes(
    //             1, filterController.soupRecipes);
    //       }
    //     },
    //   );
    //
    //   return Column(
    //     children: [
    //       Padding(
    //         padding: const EdgeInsets.symmetric(horizontal: 16),
    //         child: Row(
    //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //           children: [
    //             Text(
    //               'home_soup_category'.tr,
    //               style: TextStyle(
    //                 fontSize: 16,
    //                 fontWeight: FontWeight.w500,
    //                 color: isDarkMode
    //                     ? AppColor.primaryColor
    //                     : AppColor.secondaryColor,
    //               ),
    //             ),
    //             Bounceable(
    //               onTap: () {
    //                 filterController.applyCategory(1);
    //                 Get.toNamed(RoutesName.filterscreen, arguments: account);
    //               },
    //               child: Text(
    //                 "home_see_all".tr,
    //                 style: TextStyle(
    //                   fontSize: 16,
    //                   fontWeight: FontWeight.w500,
    //                   color: isDarkMode
    //                       ? AppColor.primaryColor
    //                       : AppColor.secondaryColor,
    //                 ),
    //               ),
    //             ),
    //           ],
    //         ),
    //       ),
    //       const SizedBox(height: 5),
    //       Container(
    //         height: Get.height * 0.35,
    //         width: Get.width,
    //         padding: const EdgeInsets.symmetric(vertical: 10),
    //         color: isDarkMode ? Colors.black : AppColor.secondaryColor,
    //         child: Padding(
    //           padding: const EdgeInsets.symmetric(horizontal: 10),
    //           child: Row(
    //             crossAxisAlignment: CrossAxisAlignment.center,
    //             children: [
    //               Text(
    //                 "home_khmer_food".tr,
    //                 style: GoogleFonts.kantumruyPro(
    //                   fontSize: 20,
    //                   fontWeight: FontWeight.w500,
    //                   color: isDarkMode
    //                       ? AppColor.primaryColor
    //                       : AppColor.primaryColor,
    //                 ),
    //               ),
    //               const SizedBox(width: 10),
    //               Obx(() {
    //                 if (filterController.soupRecipes.isEmpty) {
    //                   return Expanded(
    //                     child: SizedBox(
    //                       height: Get.height * 0.25,
    //                       child: Center(
    //                         child: CircularProgressIndicator(
    //                           color: isDarkMode
    //                               ? Colors.white
    //                               : AppColor.primaryColor,
    //                         ),
    //                       ),
    //                     ),
    //                   );
    //                 }
    //
    //                 return Expanded(
    //                   child: SizedBox(
    //                     height: Get.height * 0.25,
    //                     child: ListView.separated(
    //                       scrollDirection: Axis.horizontal,
    //                       itemCount: filterController.soupRecipes.length,
    //                       separatorBuilder: (_, __) =>
    //                           const SizedBox(width: 10),
    //                       itemBuilder: (context, index) {
    //                         final recipe = filterController.soupRecipes[index];
    //                         final title = controller.getLocalizedTitle(recipe);
    //                         return controller.isLoadingPopular.value
    //                             ? PisaWidgets.loadingListScreen()
    //                             : listCard(
    //                                 recipe: recipe,
    //                                 duration: recipe.recipesDuration,
    //                                 title: title,
    //                                 imageURL: recipe.recipesImageUrl.first,
    //                               );
    //                       },
    //                     ),
    //                   ),
    //                 );
    //               }),
    //             ],
    //           ),
    //         ),
    //       ),
    //     ],
    //   );
    // }

    return Container(
      width: Get.width,
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.black : AppColor.primaryColor,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18), topRight: Radius.circular(18)),
        border: isDarkMode
            ? Border.all(color: Colors.grey.shade900, width: 0.5)
            : null,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 15,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: categoryCarouselSection(),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Container(),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: chefHighlight(),
          ),
          // listCard2(),
          // listCard3(),
          Column(
            children: [
              listCard3(),
              const SizedBox(
                height: 125,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget listCard3() {
    Widget listCardItem(RecipeModel item) {
      final recipeId = item.recipesId;
      String recipestitle;
      if (PISATranslations.locale == Language.english.lang) {
        recipestitle = item.recipesTitleEn;
      } else {
        recipestitle = item.recipesTitleKm;
      }
      final favController = Get.find<FavoriteController>();

      return ValueListenableBuilder<bool>(
        valueListenable: favController.getFavoriteNotifier(recipeId),
        builder: (context, isFav, _) {
          return PisaFoodItemCard(
            onTap: () => controller.navigateToDetail(item, account),
            heroTag: "heroTag_$recipeId",
            imageUrl: item.recipesImageUrl.isNotEmpty
                ? item.recipesImageUrl.first
                : '',
            name: recipestitle,
            duration: 11,
            rating: 4.5,
            isFavorite: ValueNotifier<bool>(isFav),
            onFavoritePressed: (newVal) async {
              await favController.toggleFavorite(
                  recipeId, account.userProfileId ?? 0);
            },
          );
        },
      );
    }

    var filterController = Get.find<FilterController>();
    var homeController = Get.find<HomeController>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        spacing: 15,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "all_recipes".tr,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Get.isDarkMode
                      ? AppColor.primaryColor
                      : AppColor.secondaryColor,
                ),
              ),
              Bounceable(
                onTap: () {
                  filterController.selectedCategoryId.value = 0;
                  filterController.recipes.value = homeController.recipes;
                  Get.toNamed(RoutesName.filterscreen, arguments: account);
                  Future.delayed(Duration(milliseconds: 100), () {
                    filterController.fetchRecipes().catchError((e) {
                      debugPrint("Error fetching recipes: $e");
                    });
                  });
                },
                child: Text(
                  "home_see_all".tr,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Get.isDarkMode
                        ? AppColor.primaryColor
                        : AppColor.secondaryColor,
                  ),
                ),
              )
            ],
          ),
          Obx(() {
            return EnhancedPaginatedView(
              onLoadMore: (page) async {
                if (controller.hasMore.value &&
                    !controller.isLoadingMore.value) {
                  await controller.loadMoreRecipes();
                }
              },
              onRefresh: controller.refreshRecipes,
              itemsPerPage: controller.perPage,
              delegate: EnhancedDelegate(
                listOfData: controller.recipes,
                status: controller.isLoading.value
                    ? EnhancedStatus.loading
                    : controller.isLoadingMore.value
                        ? EnhancedStatus.loading
                        : EnhancedStatus.loaded,
              ),
              builder: (items, physics, reverse, shrinkWrap) {
                return NotificationListener<ScrollNotification>(
                  onNotification: (notification) {
                    if (notification is ScrollEndNotification) {
                      final metrics = notification.metrics;
                      final limit =
                          metrics.maxScrollExtent - metrics.viewportDimension;

                      if (metrics.pixels >= limit &&
                          controller.hasMore.value &&
                          !controller.isLoadingMore.value) {
                        controller.loadMoreRecipes();
                      }
                    }
                    return false;
                  },
                  child: SizedBox(
                    height: Get.height,
                    child: ListView.builder(
                      itemCount:
                          items.length + (controller.hasMore.value ? 1 : 0),
                      physics: AlwaysScrollableScrollPhysics(),
                      addAutomaticKeepAlives: false,
                      addRepaintBoundaries: false,
                      addSemanticIndexes: false,
                      itemBuilder: (context, index) {
                        if (index >= items.length) {
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: controller.isLoadingMore.value
                                  ? CircularProgressIndicator()
                                  : SizedBox.shrink(),
                            ),
                          );
                        }
                        return controller.isLoadingRecipes.value
                            ? PisaWidgets.loadingAllRecipesList()
                            : Padding(
                                padding: EdgeInsets.symmetric(vertical: 8),
                                child: listCardItem(items[index]),
                              );
                      },
                    ),
                  ),
                );
              },
              hasReachedMax: !controller.hasMore.value,
            );
          }),
        ],
      ),
    );
  }
}
