import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';

import 'controller/wistlist_controller.dart';

class WistlistScreen extends StatefulWidget {
  const WistlistScreen({super.key});

  @override
  State<WistlistScreen> createState() => _WistlistScreenState();
}

class _WistlistScreenState extends State<WistlistScreen> {
  @override
  Widget build(BuildContext context) {
    return GetX(
      init: WistlistController(),
      builder: (controller) => Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: controller.padding.value),
          child: body(controller),
        ),
      ),
    );
  }

  Widget body(WistlistController controller) {
    return SizedBox(
      width: Get.width,
      child: ListView.separated(
        itemBuilder: (context, index) {
          return listCardItem(controller);
        },
        separatorBuilder: (context, index) => SizedBox(height: 15),
        itemCount: 10,
      ),
    );
  }

  Widget listCardItem(WistlistController controller) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: AppColor.texttieraryColor.withOpacity(0.02),
      ),
      width: Get.width,
      height: Get.height * 0.1,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            spacing: 16,
            children: [
              SizedBox(
                height: Get.height * 0.1,
                width: Get.width * 0.2,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: Image.network(
                    controller.imageUrl.value,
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
                      controller.name.value,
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
          Icon(
            Icons.arrow_forward_ios,
            color: AppColor.secondaryColor,
          ),
        ],
      ),
    );
  }
}
