import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:get/get.dart';
import 'package:m3_carousel/m3_carousel.dart';
import 'package:pisa/features/details/detail_screen.dart';
import 'package:pisa/features/notification/views/notification_screen.dart';
import 'package:soft_edge_blur/soft_edge_blur.dart';

import '../controller/home_controller.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: HomeController(),
      builder: (controller) => Scaffold(
        backgroundColor: Color(0xFF2E9959),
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
                      child: _body(),
                    ),
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: 150,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          landscapeLayout: BottomNavigationBarLandscapeLayout.linear,
          selectedItemColor: Color(0xFF2E9959),
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.group),
              label: 'Community',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.messenger_outline),
              label: 'Chat',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Setting',
            ),
          ],
        ),
      ),
    );
  }

  Widget _searchField() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search',
        prefixIcon: Icon(
          Icons.search,
          weight: 0.1,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: Color(0xFFE1DDDD),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: Color(0xFFE1DDDD),
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        filled: true,
        fillColor: Colors.white,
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
                  style: TextStyle(color: Colors.white),
                ),
                Bounceable(
                  onTap: () => Get.to(NotificationScreen()),
                  child: Icon(
                    Icons.notifications_none,
                    color: Colors.white,
                  ),
                )
              ],
            ),
            Text(
              "User !",
              style: TextStyle(fontSize: 28, color: Colors.white),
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

  Widget _body() {
    Widget carouselFoodCard(
        {required String imageURL, String title = "សម្លកកូរ"}) {
      return SizedBox(
        height: 300,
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
                height: 300,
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

    Widget listCard({double width = 139, double height = 95}) {
      return Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(11),
          ),
        ),
        child: Stack(
          children: [
            SizedBox(
              width: width,
              height: height,
            ),
            Positioned(
              top: 0,
              child: CachedNetworkImage(
                imageUrl: carousel[0],
                fit: BoxFit.cover,
                height: height + 30,
                width: width,
              ),
            ),
            Positioned(
              bottom: 0,
              child: Container(
                width: Get.width,
                color: Color(0xFFD9D9D9),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Title",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          )),
                      Text(
                        "description",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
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
              Text("See all",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ))
            ],
          ),
          M3Carousel(
            scrollAnimationDuration: 1,
            freeScroll: true,
            width: Get.width,
            height: 200,
            type: "hero",
            heroAlignment: "left",
            onTap: (int tapIndex) {},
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
              Text("Popular",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  )),
              Text("See all",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ))
            ],
          ),
          SizedBox(
            height: 150,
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
              Text("See all",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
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
        padding: EdgeInsets.symmetric(vertical: 25),
        color: Color(0xFF2E9959),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              SizedBox(
                width: 100,
                child: Text(
                  "Khmer Food",
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: SizedBox(
                  height: 150,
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
      Widget listCardItem() {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey.shade400,
              width: 1,
            ),
            borderRadius: BorderRadius.all(
              Radius.circular(12),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              Container(
                height: 90,
                width: 90,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(
                    Radius.circular(12),
                  ),
                ),
                child: CachedNetworkImage(
                  imageUrl: carousel[0],
                  fit: BoxFit.cover,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Text("Title"),
                  Text("Description"),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: Color(0xFFFCD400),
                          ),
                          Text("4.5")
                        ],
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.alarm,
                            color: Color(0xFF686868),
                          ),
                          Text("10m")
                        ],
                      ),
                    ],
                  )
                ],
              )
            ],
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
                Text(
                  "See all",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                )
              ],
            ),
            Column(
              spacing: 10,
              children: [
                for (int i = 0; i < 10; i++) listCardItem(),
              ],
            )
          ],
        ),
      );
    }

    return Container(
      width: Get.width,
      decoration: BoxDecoration(
        color: Colors.white,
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
  "https://i.pinimg.com/736x/a5/ca/8b/a5ca8b9e87534889376785579a280c32.jpg",
  "https://i.pinimg.com/736x/aa/8f/6a/aa8f6ac5e9494aaeba3362e286d0a1fd.jpg",
  "https://i.pinimg.com/736x/e0/f3/8d/e0f38d50bff326447e931b35e3aaba0c.jpg",
];
