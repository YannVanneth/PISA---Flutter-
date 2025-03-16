import 'package:cached_network_image/cached_network_image.dart';
import 'package:enhanced_paginated_view/enhanced_paginated_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:get/get.dart';
import 'package:m3_carousel/m3_carousel.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/features/details/detail_screen.dart';
import 'package:pisa/features/search_screen/search_screen.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:soft_edge_blur/soft_edge_blur.dart';

import '../controller/home_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: HomeController(),
      builder: (controller) => Scaffold(
        backgroundColor: AppColor.secondaryColor,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(top: 15, bottom: 0),
            child: SingleChildScrollView(
              child: SizedBox(
                height: Get.height,
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: _appBar(),
                    ),
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: 15,
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: _body(controller),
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

  Widget _searchField() {
    return GestureDetector(
      onTap: () {
        Get.to(
          () => SearchScreen(),
          transition: Transition.fadeIn,
          duration: Duration(milliseconds: 500),
        );
      },
      child: Hero(
        tag: 'search',
        child: Material(
          type: MaterialType.transparency,
          child: AbsorbPointer(
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.primaryColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: TextField(
                autofocus: true,
                readOnly: true,
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(
                    Icons.search,
                    weight: 0.1,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: AppColor.primaryColor,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: AppColor.primaryColor,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  filled: true,
                  fillColor: AppColor.primaryColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _appBar() {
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
                  "Good Morning",
                  style: TextStyle(color: AppColor.primaryColor),
                ),
                Bounceable(
                  onTap: () => Get.toNamed(RoutesName.notification),
                  child: Icon(
                    Icons.notifications_none,
                    color: AppColor.primaryColor,
                  ),
                )
              ],
            ),
            Text(
              "User !",
              style: TextStyle(fontSize: 28, color: AppColor.primaryColor),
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
          child: _searchField(),
        ),
      ],
    );
  }

  Widget _body(HomeController controller) {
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
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    Widget listCard() {
      return Bounceable(
        onTap: () => Get.toNamed(RoutesName.details),
        child: Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            color: AppColor.primaryColor,
            borderRadius: BorderRadius.all(
              Radius.circular(5),
            ),
          ),
          child: SizedBox(
            width: Get.width * 0.35,
            height: Get.height * 0.25,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 5,
              children: [
                Expanded(
                  flex: 3,
                  child: CachedNetworkImage(
                    imageUrl: carousel[0],
                    fit: BoxFit.cover,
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
                          "ម្ជូរសាច់គោ",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColor.secondaryColor,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.alarm,
                              color: AppColor.textSecondaryColor,
                              size: 14,
                            ),
                            Text(
                              " 10 នាទី",
                              style: TextStyle(
                                color: AppColor.textSecondaryColor,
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
              Text("Popular",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  )),
              Bounceable(
                onTap: () => Get.toNamed(RoutesName.filterscreen),
                child: Text("See all",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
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
              Text(
                "Popular",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColor.secondaryColor,
                ),
              ),
              Row(
                spacing: 5,
                children: [
                  Text(
                    "See all",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColor.secondaryColor,
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 24,
                    color: AppColor.secondaryColor,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(
            height: 200,
            child: ListView.separated(
              itemCount: 10,
              scrollDirection: Axis.horizontal,
              separatorBuilder: (context, index) => SizedBox(
                width: 15,
              ),
              itemBuilder: (context, index) => Bounceable(
                  onTap: () => Get.to(DetailScreen()), child: listCard()),
            ),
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
                  )),
              Row(
                spacing: 5,
                children: [
                  Text(
                    "See all",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColor.secondaryColor,
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 24,
                    color: AppColor.secondaryColor,
                  ),
                ],
              ),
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
        padding: EdgeInsets.symmetric(vertical: 20),
        color: AppColor.secondaryColor,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              SizedBox(
                width: Get.width * 0.25,
                child: Text(
                  "Khmer Food",
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: SizedBox(
                  height: Get.height * 0.25,
                  child: ListView.separated(
                    itemBuilder: (context, index) => listCard(),
                    separatorBuilder: (context, index) => SizedBox(
                      width: 10,
                    ),
                    itemCount: 10,
                    scrollDirection: Axis.horizontal,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    Widget listCard3() {
      Widget listCardItem(HomeController controller) {
        return Bounceable(
          onTap: () {
            Get.toNamed(RoutesName.details);
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: AppColor.primaryColor,
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, 3),
                  color: AppColor.textSecondaryColor.withOpacity(0.2),
                  blurRadius: 1,
                  // blurStyle: BlurStyle.outer
                  spreadRadius: 0.1,
                ),
              ],
            ),
            width: Get.width,
            height: Get.height * 0.1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  spacing: 16,
                  children: [
                    SizedBox(
                      height: Get.height * 0.1,
                      width: Get.width * 0.2,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: Image.network(
                          controller.imgurl.value,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 5,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        spacing: 5,
                        children: [
                          Text(
                            controller.title.value,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: AppColor.secondaryColor,
                            ),
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.alarm,
                                color: AppColor.textSecondaryColor,
                                size: 14,
                              ),
                              Text(
                                " រយៈពេល 10 នាទី",
                                style: TextStyle(
                                  color: AppColor.textSecondaryColor,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.star,
                                color: Color(0xFFFCD400),
                                size: 14,
                              ),
                              Text(
                                "4.5",
                                style: TextStyle(
                                  color: AppColor.textSecondaryColor,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: AppColor.secondaryColor,
                ),
              ],
            ),
          ),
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
                  "Khmer Food",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Bounceable(
                  onTap: () => Get.toNamed(RoutesName.filterscreen),
                  child: Row(
                    spacing: 5,
                    children: [
                      Text(
                        "See all",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColor.secondaryColor,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 24,
                        color: AppColor.secondaryColor,
                      ),
                    ],
                  ),
                )
              ],
            ),
            EnhancedPaginatedView(
              hasReachedMax: true,
              onRefresh: () async {
                await Future.delayed(const Duration(milliseconds: 300));
                // Your refresh logic here
                return Future.value();
              },
              onLoadMore: (page) async {
                // Load more data
                return Future.value();
              },
              itemsPerPage: 15,
              delegate: EnhancedDelegate(
                listOfData: List.generate(20, (index) => index),
                status: EnhancedStatus.loaded,
              ),
              builder: (items, physics, reverse, shrinkWrap) {
                return ListView.separated(
                  itemCount: 10,
                  physics: physics,
                  shrinkWrap: shrinkWrap,
                  reverse: reverse,
                  itemBuilder: (context, index) {
                    return listCardItem(controller);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(
                      height: 15,
                    );
                  },
                );
              },
            ),
          ],
        ),
      );
    }

    return Container(
      width: Get.width,
      decoration: BoxDecoration(
        color: AppColor.primaryColor,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18), topRight: Radius.circular(18)),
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
