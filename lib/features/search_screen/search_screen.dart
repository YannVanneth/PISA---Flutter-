import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/features/search_screen/controller/search_controller.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/widgets/pisa_food_item_card.dart';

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
              Expanded(
                child: ListView.separated(
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return PisaFoodItemCard(
                      name: 'ឆាឡុកឡាក់',
                      duration: 10,
                      rating: 4.5,
                      imageUrl:
                          'https://images.squarespace-cdn.com/content/v1/5854c249bebafb497fb1865e/1613224791292-SEG956MV65X262I3QWP4/IMG_76361603601447181+2.jpg?format=2500w',
                      onTap: () {
                        Get.toNamed(RoutesName.details);
                      },
                      heroTag: 'heroTag',
                    );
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
    final brightness = Theme.of(context).brightness;
    final isDarkMode = brightness == Brightness.dark;

    return Hero(
      tag: 'search',
      child: Material(
        type: MaterialType.transparency,
        child: AbsorbPointer(
          child: Container(
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.grey[800] : AppColor.primaryColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: TextField(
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
// }

  List<String> carousel = [
    "https://i.pinimg.com/736x/a5/ca/8b/a5ca8b9e87534889376785579a280c32.jpg",
    "https://i.pinimg.com/736x/aa/8f/6a/aa8f6ac5e9494aaeba3362e286d0a1fd.jpg",
    "https://i.pinimg.com/736x/e0/f3/8d/e0f38d50bff326447e931b35e3aaba0c.jpg",
  ];
}
