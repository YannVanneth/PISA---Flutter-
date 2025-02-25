import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/data/category.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int clickedIndex = -1;
  CarouselSliderController? carouselController = CarouselSliderController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: scrollCategory(),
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
                                width: MediaQuery.sizeOf(context).width,
                                color: AppColor.textSecondaryColor,
                                child: CachedNetworkImage(
                                  imageUrl:
                                      'https://walkaboutmonkey.com/wp-content/uploads/2019/02/Prahok-Ktiss2-optimized.jpg',
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  color: AppColor.textSecondaryColor
                                      // ignore: deprecated_member_use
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
                                          child: Text(
                                            'ឆាម្រះព្រៅ',
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                            style: TextStyle(
                                              color: AppColor.primaryColor,
                                              fontSize: 24,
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
                        height: MediaQuery.sizeOf(context).height * 0.25,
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
                padding: const EdgeInsets.only(left: 16, right: 16, top: 20),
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
