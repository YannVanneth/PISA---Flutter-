import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/features/search_screen/controller/search_controller.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/widgets/pisa_food_item_card.dart';

import '../../data/search_category.dart';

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
              SizedBox(
                height: 20,
              ),
              _searchField(),
              SizedBox(
                height: 20,
              ),
              SizedBox(
                height: 30,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: controller.padding.value),
                  child: ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(width: 15),
                    scrollDirection: Axis.horizontal,
                    itemCount: search_category.length,
                    itemBuilder: (context, index) {
                      var item = search_category[index];
                      return builItemCategory(item, controller, index);
                    },
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Expanded(
                child: Obx(() {
                  return ListView.separated(
                    itemCount: controller.searchlist.length,
                    itemBuilder: (context, index) {
                      var recipe = controller.searchlist[index];
                      if (controller.isloading.value) {
                        print("Search List${controller.searchlist.length}");
                        return CircularProgressIndicator();
                      }

                      if (controller.searchlist.isEmpty) {
                        return Text('No results found');
                      }
                      return PisaFoodItemCard(
                        name: recipe['recipes_title_en'],
                        duration: 10,
                        rating: 4.5,
                        imageUrl: recipe['recipes_imageURL'],
                        onTap: () {
                          Get.toNamed(RoutesName.details);
                        },
                        heroTag: 'heroTag_$index',
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(
                        height: 10,
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        )),
      ),
    );
  }

  Widget builItemCategory(var item, var controller, int index) {
    final brightness = Theme.of(context).brightness;
    final isDarkMode = brightness == Brightness.dark;
    return Bounceable(
      scaleFactor: 0.6,
      onTap: () {
        controller.selectedCategoryIndex.value = index;
        controller.onCategorySelected(index);
        print('Selected Index ${controller.selectedCategoryIndex.value}');
      },
      child: Obx(() {
        bool isSelected = controller.selectedCategoryIndex.value == index;

        return Container(
          padding: EdgeInsets.symmetric(horizontal: controller.padding.value),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            border: Border.all(
              color: isSelected
                  ? (isDarkMode
                      ? AppColor.secondaryColor
                      : AppColor.secondaryColor)
                  : (isDarkMode
                      ? AppColor.primaryColor
                      : AppColor.textSecondaryColor),
              width: 1,
            ),
          ),
          child: Center(
            child: Text(
              item['name'] ?? '',
              style: TextStyle(
                color: isSelected
                    ? (isDarkMode
                        ? AppColor.secondaryColor
                        : AppColor.secondaryColor)
                    : (isDarkMode
                        ? AppColor.primaryColor
                        : AppColor.textSecondaryColor),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _searchField() {
    final brightness = Theme.of(context).brightness;
    final isDarkMode = brightness == Brightness.dark;
    var controller = Get.find<SearchDataController>();

    return Hero(
      tag: 'search_field',
      child: Material(
        type: MaterialType.transparency,
        child: Container(
          decoration: BoxDecoration(
            color: isDarkMode ? Colors.grey[800] : AppColor.primaryColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            spacing: 5,
            children: [
              Expanded(
                child: TextField(
                  controller: controller.searchText,
                  autofocus: true,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : AppColor.secondaryColor,
                  ),
                  decoration: InputDecoration(
                    hintText: 'search_hint'.tr,
                    hintStyle: TextStyle(
                      color: isDarkMode
                          ? Colors.grey[400]
                          : AppColor.textSecondaryColor,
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
                    fillColor:
                        isDarkMode ? Colors.grey[800] : AppColor.primaryColor,
                  ),
                ),
              ),
              Bounceable(
                scaleFactor: 0.8,
                onTap: () => controller,
                child: Icon(
                  Icons.filter_list,
                  size: 32,
                  color: AppColor.secondaryColor,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget listCardItem(SearchDataController controller) {
    return Bounceable(
      onTap: () {
        Get.toNamed(RoutesName.details);
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: AppColor.texttieraryColor.withOpacity(0.02),
        ),
        width: Get.width,
        height: Get.height * 0.1,
        child: Row(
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
      ),
    );
  }

  List<String> carousel = [
    "https://i.pinimg.com/736x/a5/ca/8b/a5ca8b9e87534889376785579a280c32.jpg",
    "https://i.pinimg.com/736x/aa/8f/6a/aa8f6ac5e9494aaeba3362e286d0a1fd.jpg",
    "https://i.pinimg.com/736x/e0/f3/8d/e0f38d50bff326447e931b35e3aaba0c.jpg",
  ];
}
