import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/features/search_screen/controller/search_controller.dart';
import 'package:pisa/routes/app_routes.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SearchDataController>(
      init: SearchDataController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(),
        body: SafeArea(
            child: Padding(
          padding: EdgeInsets.symmetric(horizontal: controller.padding.value),
          child: Column(
            children: [
              _searchField(),
              SizedBox(
                height: 20,
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return listCardItem();
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(
                      height: 10,
                    );
                  },
                ),
              ),
            ],
          ),
        )),
      ),
    );
  }

  Widget _searchField() {
    return Hero(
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
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: Icon(
                  Icons.search,
                  weight: 0.1,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                    color: AppColor.texttieraryColor,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                    color: AppColor.texttieraryColor,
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
    );
  }

  Widget listCardItem() {
    return Bounceable(
      onTap: () {
        Get.toNamed(RoutesName.details);
       },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColor.texttieraryColor,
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
                Text("Title2"),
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
                          color: AppColor.texttieraryColor,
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
      ),
    );
  }
}

List<String> carousel = [
  "https://i.pinimg.com/736x/a5/ca/8b/a5ca8b9e87534889376785579a280c32.jpg",
  "https://i.pinimg.com/736x/aa/8f/6a/aa8f6ac5e9494aaeba3362e286d0a1fd.jpg",
  "https://i.pinimg.com/736x/e0/f3/8d/e0f38d50bff326447e931b35e3aaba0c.jpg",
];
