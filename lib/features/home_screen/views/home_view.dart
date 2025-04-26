import 'package:cached_network_image/cached_network_image.dart';
import 'package:enhanced_paginated_view/enhanced_paginated_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m3_carousel/m3_carousel.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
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
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: 98,
                      ),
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
            onTap: () => Get.toNamed(RoutesName.search),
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

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 20,
      children: [
        header(),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 13),
          child: _searchField(context),
        ),
      ],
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
                imageUrl: controller.imgurl.value,
                height: Get.height * 0.3,
                width: Get.width,
                fit: BoxFit.cover,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(),
                ),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            ),
            Positioned(
              bottom: 0,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Text(
                  title,
                  style: TextStyle(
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
                    placeholder: (context, url) => Center(
                      child: CircularProgressIndicator(
                        color: isDarkMode
                            ? Colors.grey.shade900
                            : Colors.grey.shade200,
                      ),
                    ),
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
                              " $duration នាទី",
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

    Widget carouselSection() {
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
                    color: isDarkMode ? Colors.white : Colors.black,
                  )),
              Bounceable(
                onTap: () => Get.toNamed(RoutesName.filterscreen),
                child: Text("home_see_all".tr,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color:
                          isDarkMode ? AppColor.secondaryColor : Colors.black,
                    )),
              )
            ],
          ),
          M3Carousel(
            scrollAnimationDuration: 1,
            freeScroll: true,
            width: Get.width,
            height: 200,
            type: "hero",
            heroAlignment: "left",
            onTap: (int tapIndex) {
              Get.toNamed(RoutesName.details);
            },
            children: List<Widget>.generate(
              carousel.length,
              (index) => carouselFoodCard(imageURL: carousel[index]),
            ),
          ),
        ],
      );
    }

    Widget listCardSection() {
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
                    color: isDarkMode ? Colors.white : Colors.black,
                  )),
              Text("home_see_all".tr,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? AppColor.secondaryColor : Colors.black,
                  ))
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

                  return Bounceable(
                    onTap: () => controller.navigateToDetail(item, account),
                    child: listCard(
                        recipe: item,
                        title: item.recipesTitleEn,
                        duration: item.recipesDuration,
                        imageURL: item.recipesImageUrl.first),
                  );
                }),
          ),
        ],
      );
    }

    Widget chefHighlight() {
      Widget chefCard() {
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
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(12),
                    ),
                  ),
                  child: CachedNetworkImage(
                    imageUrl:
                        "https://i.pinimg.com/736x/ad/d6/ed/add6ed5af7c8c2fd0a9ba6f404bee905.jpg",
                    height: 180,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                )),
            Positioned(
                bottom: 0,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Text(
                    "Chef Name",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                )),
          ],
        );
      }

      return Column(
        spacing: 15,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Chef Highlights",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white : Colors.black,
                  )),
              Text("See all",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? AppColor.secondaryColor : Colors.black,
                  )),
            ],
          ),
          SizedBox(
            height: 180,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => chefCard(),
              separatorBuilder: (context, index) => SizedBox(
                width: 10,
              ),
              itemCount: 10,
            ),
          )
        ],
      );
    }

    Widget listCard2() {
      return Container(
        height: Get.height * 0.3,
        width: Get.width,
        padding: EdgeInsets.symmetric(vertical: 20),
        color: isDarkMode ? Colors.black : AppColor.secondaryColor,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              SizedBox(
                  width: Get.width * 0.25,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "home_khmer_food".tr,
                        style: GoogleFonts.kantumruyPro(
                          fontSize: 28,
                          fontWeight: FontWeight.w500,
                          color:
                              isDarkMode ? Colors.white : AppColor.primaryColor,
                        ),
                      ),
                    ],
                  )),
              Row(
                spacing: 15,
                children: [
                  // for (var i in List.generate(10, (index) => index))
                  //   listCard(
                  //      recipe: ,
                  //       duration: "10",
                  //       title: "Apple",
                  //       imageURL:
                  //           "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRUaoato1UHQO1tmi4gYZzm4aH3QDNneQKZMQ&s")
                ],
              )

              // SizedBox(
              //   height: Get.height * 0.25,
              //   child: ListView.separated(
              //     itemBuilder: (context, index) => listCard(),
              //     separatorBuilder: (context, index) => SizedBox(
              //       width: 10,
              //     ),
              //     itemCount: 10,
              //     scrollDirection: Axis.horizontal,
              //   ),
              // ),
            ],
          ),
        ),
      );
    }

    Widget listCard3() {
      Widget listCardItem(RecipeModel item) {
        String recipestitle;
        if (PISATranslations.locale == Language.english.lang) {
          recipestitle = item.recipesTitleEn;
        } else {
          recipestitle = item.recipesTitleKm;
        }
        final favController = Get.find<FavoriteController>();
        bool isFavorite = item.favorites.isNotEmpty
            ? item.favorites.first.favoriteStatus == 1
            : false;
        final isFavoriteNotifier = ValueNotifier<bool>(item.favorites.isNotEmpty
            ? item.favorites.first.favoriteStatus == 1
            : false);
        return PisaFoodItemCard(
          onTap: () => controller.navigateToDetail(item, account),
          heroTag: "heroTag_${item.recipesId}",
          imageUrl:
              item.recipesImageUrl.isNotEmpty ? item.recipesImageUrl.first : '',
          name: recipestitle,
          duration: 11,
          rating: 4.5,
          isFavorite: isFavoriteNotifier,
          onFavoritePressed: (isFav) {
            // isFavoriteNotifier =!isFavoriteNotifier;
            // favController.addToFavorite(
            //     item.recipesId, account.userProfileId!);
            favController.toggleFavorite(
                item.recipesId, account.userProfileId!);
          },
        );
      }

      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          spacing: 15,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "home_khmer_food".tr,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black,
                  ),
                ),
                Bounceable(
                  onTap: () => Get.toNamed(RoutesName.filterscreen),
                  child: Text(
                    "home_see_all".tr,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColor.secondaryColor
                          : Colors.black,
                    ),
                  ),
                )
              ],
            ),
            Obx(() {
              if (controller.isLoading.value && controller.recipes.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              if (controller.hasError.value) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(controller.errorMessage.value),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: controller.loadRecipes,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              // Empty state
              if (controller.recipes.isEmpty) {
                return const Center(child: Text('No recipes available'));
              }

              return EnhancedPaginatedView(
                hasReachedMax: !controller.hasMore.value,
                onRefresh: () async {
                  print('Refreshing data...');
                  await controller.refreshRecipes();
                },
                onLoadMore: (_) async {
                  if (controller.hasMore.value &&
                      !controller.isLoadingMore.value) {
                    print('Attempting to load more data...');
                    await controller.loadMoreRecipes();
                    print(
                        'Load more completed. Has more: ${controller.hasMore.value}');
                  }
                },
                itemsPerPage: controller.perPage,
                delegate: EnhancedDelegate(
                  listOfData: controller.recipes,
                  status: controller.isLoading.value
                      ? EnhancedStatus.loading
                      : (controller.isLoadingMore.value
                          ? EnhancedStatus.loading
                          : EnhancedStatus.loaded),
                ),
                builder: (items, physics, reverse, shrinkWrap) {
                  return RefreshIndicator(
                    onRefresh: () async => controller.refreshRecipes(),
                    child: CustomScrollView(
                      physics: physics,
                      reverse: reverse,
                      shrinkWrap: shrinkWrap,
                      slivers: [
                        SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              if (index >= items.length) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 15),
                                  child: Center(
                                    child: controller.isLoadingMore.value
                                        ? const CircularProgressIndicator()
                                        : Bounceable(
                                            onTap: () =>
                                                controller.loadMoreRecipes(),
                                            child: Text('Load More'),
                                          ),
                                  ),
                                );
                              }
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                child: listCardItem(items[index]),
                              );
                            },
                            childCount: items.length +
                                (controller.hasMore.value ? 1 : 0),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            }),
          ],
        ),
      );
    }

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
            child: carouselSection(),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: listCardSection(),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: chefHighlight(),
          ),
          listCard2(),
          listCard3(),
        ],
      ),
    );
  }
}

List<String> carousel = [
  "https://mysiemreaptours.com/wp-content/uploads/2024/08/15-Must-Try-Khmer-Recipes-That-Will-Make-Your-Taste-Buds-Dance.jpg",
  "https://restaurant-siemreap.com/wp-content/uploads/2019/03/khmer-food.jpg",
  "https://dynamic-media-cdn.tripadvisor.com/media/photo-o/10/8a/b0/49/shrim-crispy-noodle-salad.jpg?w=900&h=500&s=1",
];
