import 'package:animate_do/animate_do.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:image_picker/image_picker.dart';
import 'package:pisa/core/constants/pisa_server.dart';

import '../../home_screen/model/user_model.dart';

class UpdateInformationController extends GetxController {
  final firstName = TextEditingController().obs;
  final lastName = TextEditingController().obs;
  final password = TextEditingController().obs;
  final userProfileImage = XFile("").obs;
  final account = UserModel().obs;
  final isUpdateProfile = false.obs;

  @override
  void onInit() {
    account.value = UserModel.fromJson(Get.arguments as Map<String, dynamic>);
    firstName.value.text = account.value.firstName.toString();
    lastName.value.text = account.value.lastName.toString();

    super.onInit();
  }

  void handleUpdateInfo() async {
    late final formdata;
    if (userProfileImage.value.path.isNotEmpty) {
      formdata = FormData.fromMap({
        "first_name": firstName.value.text,
        "last_name": lastName.value.text,
        "password": password.value.text,
      });
    } else {
      formdata = FormData.fromMap({
        "first_name": firstName.value.text,
        "last_name": lastName.value.text,
        "password": password.value.text,
        "image_url": await MultipartFile.fromFile(
          userProfileImage.value.path,
          filename: userProfileImage.value.name,
        ),
      });
    }

    final response = await PisaServer().dio.post(
          '${PisaServer().baseURL}/v1/user-profile/update/${account.value.userProfileId}',
          data: formdata,
        );

    if (response.statusCode == 200) {
      Get.dialog(
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              CupertinoIcons.check_mark_circled_solid,
              size: 100,
              color: Colors.green,
            ).elasticInDown(),
          ],
        ),
        barrierDismissible: true,
        useSafeArea: true,
      );
    } else {
      Get.dialog(
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              CupertinoIcons.xmark_circle_fill,
              size: 100,
              color: Colors.red,
            ).elasticInDown(),
          ],
        ),
        barrierDismissible: true,
        useSafeArea: true,
      );
    }
  }

  void handleImagePicker() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
    );
    if (image != null) {
      userProfileImage.value = image;
      isUpdateProfile.value = true;
    }
  }
}
