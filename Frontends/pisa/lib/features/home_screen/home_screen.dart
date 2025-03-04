import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/data/category.dart';
import 'package:pisa/features/details/detail_screen.dart';
import 'package:pisa/features/home_screen/controller/home_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int clickedIndex = -1;
  CarouselSliderController? carouselController = CarouselSliderController();
  var controller = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: SvgPicture.asset(
          'assets/images/svg/PISA_logo.svg',
          colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
        backgroundColor: AppColor.secondaryColor,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          setState(() {
            clickedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 15),
                child: scrollCategory(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Popular Recipe',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColor.secondaryColor,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'View All',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColor.secondaryColor,
                          ),
                        ),
                        SizedBox(width: 5),
                        SvgPicture.asset(
                          'assets/icons/arrowright.svg',
                          colorFilter: ColorFilter.mode(
                            AppColor.secondaryColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Stack(
                  children: [
                    CarouselSlider.builder(
                      carouselController: carouselController,
                      itemCount: 15,
                      itemBuilder: (BuildContext context, int itemIndex,
                          int pageViewIndex) {
                        return Bounceable(
                          onTap: () {
                            carouselController!.jumpToPage(itemIndex);
                          },
                          child: Stack(
                            children: [
                              Container(
                                width: MediaQuery.sizeOf(context).width * 0.8,
                                height:
                                    MediaQuery.sizeOf(context).height * 0.20,
                                color: AppColor.textSecondaryColor,
                                child: Obx(
                                  () => CachedNetworkImage(
                                    imageUrl: controller.imgurl.value,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  color: AppColor.textSecondaryColor
                                      .withOpacity(0.5),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 3, horizontal: 16),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                          height: MediaQuery.sizeOf(context)
                                                  .height *
                                              0.05,
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.3,
                                          child: Obx(
                                            () => Text(
                                              controller.title.value,
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: TextStyle(
                                                color: AppColor.primaryColor,
                                                fontSize: 24,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            ElevatedButton(
                                              onPressed: () {},
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    AppColor.secondaryColor,
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 16,
                                                    vertical: 3),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                ),
                                              ),
                                              child: Text(
                                                'DETAILS',
                                                style: TextStyle(
                                                  color: AppColor.primaryColor,
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                              icon: SvgPicture.asset(
                                                  'assets/icons/heart.svg',
                                                  width: 24,
                                                  height: 24,
                                                  color:
                                                      AppColor.secondaryColor),
                                              onPressed: () {
                                                carouselController
                                                    ?.previousPage(
                                                  duration: Duration(
                                                      milliseconds: 300),
                                                  curve: Curves.easeInOut,
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      options: CarouselOptions(
                        height: MediaQuery.sizeOf(context).height * 0.2,
                        enlargeCenterPage: true,
                        autoPlay: true,
                        aspectRatio: 16 / 9,
                        viewportFraction: 0.8,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 25),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'FOOD',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColor.secondaryColor,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'View All',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColor.secondaryColor,
                          ),
                        ),
                        SizedBox(width: 5),
                        SvgPicture.asset(
                          'assets/icons/arrowright.svg',
                          colorFilter: ColorFilter.mode(
                            AppColor.secondaryColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: MediaQuery.sizeOf(context).height * 0.20,
                padding: const EdgeInsets.only(top: 5),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Bounceable(
                      onTap: () => Get.to(DetailScreen()),
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 16,
                          right: index == 9 ? 16 : 0,
                        ),
                        child: Stack(
                          children: [
                            Container(
                              height: MediaQuery.sizeOf(context).height * 0.20,
                              width: MediaQuery.sizeOf(context).width * 0.35,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                image: DecorationImage(
                                  image: CachedNetworkImageProvider(
                                    'https://cafeindochinerestaurant.com/wp-content/uploads/2023/07/33-1.webp',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Container(
                              height: MediaQuery.sizeOf(context).height * 0.25,
                              width: MediaQuery.sizeOf(context).width * 0.35,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: AppColor.textSecondaryColor
                                    .withOpacity(0.25),
                              ),
                            ),
                            Positioned(
                              top: 0,
                              left: 0,
                              right: 0,
                              child: Container(
                                height: 36,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(12),
                                    topRight: Radius.circular(12),
                                  ),
                                  color: AppColor.textSecondaryColor
                                      .withOpacity(0.3),
                                ),
                                child: Center(
                                  child: Text(
                                    'ឆាម្រះព្រៅ',
                                    style: TextStyle(
                                      color: AppColor.primaryColor,
                                      fontSize: 24,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 52,
                              left: 7,
                              right: 7,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 20,
                                    width: 50,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(2),
                                      gradient: LinearGradient(
                                        colors: [
                                          Color(0xFF00BF8F),
                                          Color(0xFF3498DB),
                                        ], // Hex colors
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        '10 min',
                                        style: TextStyle(
                                          color: AppColor.primaryColor,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    height: 20,
                                    width: 60,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(2),
                                      gradient: LinearGradient(
                                        colors: [
                                          Color(0xFF00BF8F),
                                          Color(0xFF3498DB),
                                        ], // Hex colors
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                        '100 views',
                                        style: TextStyle(
                                          color: AppColor.primaryColor,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              bottom: 16,
                              left: 7,
                              right: 0,
                              child: Container(
                                height: 25,
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColor.texttieraryColor
                                          .withOpacity(0.5),
                                      blurRadius: 5,
                                      spreadRadius: 0,
                                      offset: Offset(-5, 0),
                                    ),
                                  ],
                                  color: AppColor.secondaryColor,
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(12),
                                    bottomLeft: Radius.circular(12),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2),
                                  child: Row(
                                    children: [
                                      Text(
                                        'Read',
                                        style: TextStyle(
                                          color: AppColor.primaryColor,
                                          fontSize: 12,
                                        ),
                                      ),
                                      SizedBox(width: 5),
                                      SvgPicture.asset(
                                        'assets/icons/cart.svg',
                                        colorFilter: ColorFilter.mode(
                                          AppColor.primaryColor,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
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
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 25),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'INGREDIENTS',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColor.secondaryColor,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'View All',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColor.secondaryColor,
                          ),
                        ),
                        SizedBox(width: 5),
                        SvgPicture.asset(
                          'assets/icons/arrowright.svg',
                          colorFilter: ColorFilter.mode(
                            AppColor.secondaryColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: MediaQuery.sizeOf(context).height * 0.2,
                padding: const EdgeInsets.only(top: 5),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        left: 16,
                        right: index == 9 ? 16 : 0,
                      ),
                      child: Stack(
                        children: [
                          Container(
                            height: MediaQuery.sizeOf(context).height * 0.20,
                            width: MediaQuery.sizeOf(context).width * 0.35,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                image: CachedNetworkImageProvider(
                                  'https://cafeindochinerestaurant.com/wp-content/uploads/2023/07/33-1.webp',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Container(
                            height: MediaQuery.sizeOf(context).height * 0.25,
                            width: MediaQuery.sizeOf(context).width * 0.35,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color:
                                  AppColor.textSecondaryColor.withOpacity(0.25),
                            ),
                          ),
                          Positioned(
                            top: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              height: 36,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                ),
                                color: AppColor.textSecondaryColor
                                    .withOpacity(0.3),
                              ),
                              child: Center(
                                child: Text(
                                  'ឆាម្រះព្រៅ',
                                  style: TextStyle(
                                    color: AppColor.primaryColor,
                                    fontSize: 24,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 52,
                            left: 7,
                            right: 7,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  height: 20,
                                  width: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(2),
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xFF00BF8F),
                                        Color(0xFF3498DB),
                                      ], // Hex colors
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '10 min',
                                      style: TextStyle(
                                        color: AppColor.primaryColor,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  height: 20,
                                  width: 60,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(2),
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xFF00BF8F),
                                        Color(0xFF3498DB),
                                      ], // Hex colors
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      '100 views',
                                      style: TextStyle(
                                        color: AppColor.primaryColor,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            bottom: 16,
                            left: 7,
                            right: 0,
                            child: Container(
                              height: 25,
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColor.texttieraryColor
                                        .withOpacity(0.5),
                                    blurRadius: 5,
                                    spreadRadius: 0,
                                    offset: Offset(-5, 0),
                                  ),
                                ],
                                color: AppColor.secondaryColor,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  bottomLeft: Radius.circular(12),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                child: Row(
                                  children: [
                                    Text(
                                      'Read',
                                      style: TextStyle(
                                        color: AppColor.primaryColor,
                                        fontSize: 12,
                                      ),
                                    ),
                                    SizedBox(width: 5),
                                    SvgPicture.asset(
                                      'assets/icons/cart.svg',
                                      colorFilter: ColorFilter.mode(
                                        AppColor.primaryColor,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget scrollCategory() {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.04,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.separated(
        itemCount: category.length,
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) => SizedBox(width: 10),
        itemBuilder: (context, index) {
          return Bounceable(
            scaleFactor: 0.8,
            onTap: () {
              setState(() {
                clickedIndex = (clickedIndex == index) ? -1 : index;
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
              decoration: BoxDecoration(
                color: AppColor.primaryColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: clickedIndex == index
                      ? AppColor.secondaryColor
                      : AppColor.textSecondaryColor,
                  width: 2,
                ),
              ),
              child: Center(
                child: category[index]['assets']!.isEmpty
                    ? Text(
                        "${category[index]['name']}",
                        style: TextStyle(
                          color: clickedIndex == index
                              ? AppColor.secondaryColor
                              : AppColor.textSecondaryColor,
                          fontSize: 20,
                        ),
                      )
                    : Row(
                        children: [
                          SvgPicture.asset(
                            category[index]['assets']!,
                            width: 30,
                            height: 30,
                            colorFilter: ColorFilter.mode(
                              clickedIndex == index
                                  ? AppColor.secondaryColor
                                  : AppColor.textSecondaryColor,
                              BlendMode.srcIn,
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            "${category[index]['name']}",
                            style: TextStyle(
                              color: clickedIndex == index
                                  ? AppColor.secondaryColor
                                  : AppColor.textSecondaryColor,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          );
        },
      ),
    );
  }
}
