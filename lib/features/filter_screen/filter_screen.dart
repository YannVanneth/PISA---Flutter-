import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        // appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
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
                child: SizedBox(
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
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColor.primaryColor,
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 3),
            color: AppColor.textSecondaryColor.withOpacity(0.2),
            blurRadius: 1,
            spreadRadius: 0.1,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Container(
                height: Get.height * 0.1,
                width: Get.width * 0.2,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColor.texttieraryColor,
                    width: 1,
                  ),
                ),
                child: CachedNetworkImage(
                  imageUrl:
                      'https://images.squarespace-cdn.com/content/v1/5854c249bebafb497fb1865e/1613224791292-SEG956MV65X262I3QWP4/IMG_76361603601447181+2.jpg?format=2500w',
                  fit: BoxFit.cover,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ឆាឡុកឡាក់',
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColor.secondaryColor,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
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
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  SizedBox(
                    width: Get.width * 0.6,
                    child: Text(
                      'ឆ្ងុយឆ្ងាញ់ថែមទាំងមានបន្លែ',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: TextStyle(
                        color: AppColor.textSecondaryColor,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Icon(
            Icons.arrow_forward_ios,
            color: AppColor.secondaryColor,
          ),
        ],
      ),
    );
  }
}
