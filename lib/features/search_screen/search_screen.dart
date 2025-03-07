import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/features/search_screen/controller/search_controller.dart';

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
}
