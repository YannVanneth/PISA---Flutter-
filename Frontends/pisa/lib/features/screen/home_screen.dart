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
                padding: const EdgeInsets.only(left: 16, right: 16, top: 15),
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
                        SvgPicture.asset('assets/icons/arrowright.svg'),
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
      height: MediaQuery.sizeOf(context).height * 0.05,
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
              padding: EdgeInsets.symmetric(horizontal: 10),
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
