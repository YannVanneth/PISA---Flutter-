import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NoComment extends StatelessWidget {
  const NoComment({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('detail_no_comment'.tr),
        Text('detail_no_comment_desc'.tr),
      ],
    );
  }
}
