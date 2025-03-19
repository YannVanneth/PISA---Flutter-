import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/widgets/pisa_food_item_card.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(

        child: Padding(
          padding: const EdgeInsets.only(left: 16,right: 16,bottom: 24),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.05,
                  child: Row(
                    // crossAxisAlignment: CrossAxisAlignment.end,
                    spacing: 15,
                    children: [
                      SvgPicture.asset(
                        'assets/icons/iconfilter.svg',
                      ),
                      const Text(
                        'Soup Category',
                        style: TextStyle(
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 15,
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  height: Get.height,
                  child: ListView.separated(
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return content();
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(
                        height: 16,
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget content() {
    return PisaFoodItemCard(
      onTap: () {
        Get.toNamed(RoutesName.details);
      },
      heroTag: 'heroTag',
      imageUrl:
          'https://images.squarespace-cdn.com/content/v1/5854c249bebafb497fb1865e/1613224791292-SEG956MV65X262I3QWP4/IMG_76361603601447181+2.jpg?format=2500w',
      name: 'ឆាឡុកឡាក់',
      duration: 10,
      rating: 4.5,
    );
  }
}
