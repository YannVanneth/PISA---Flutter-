import 'dart:convert';
import 'dart:io';

import 'package:animate_do/animate_do.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:image_picker/image_picker.dart';
import 'package:pisa/core/constants/pisa_server.dart';

import '../../bottom_nav/controller/nav_controller.dart';
import '../../home_screen/model/user_model.dart';

class UpdateInformationController extends GetxController {
  final firstName = TextEditingController().obs;
  final lastName = TextEditingController().obs;
  final password = TextEditingController().obs;
  final Rx<XFile?> userProfileImage = Rx<XFile?>(null);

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
    if (userProfileImage.value == null) {
      formdata = FormData.fromMap({
        "first_name":
            firstName.value.text.isNotEmpty ? firstName.value.text : null,
        "last_name":
            lastName.value.text.isNotEmpty ? lastName.value.text : null,
        "password": password.value.text.isNotEmpty ? password.value.text : null,
      });
    } else {
      formdata = FormData.fromMap({
        "first_name":
            firstName.value.text.isNotEmpty ? firstName.value.text : null,
        "last_name":
            lastName.value.text.isNotEmpty ? lastName.value.text : null,
        "password": password.value.text.isNotEmpty ? password.value.text : null,
        "image_url": await MultipartFile.fromFile(
          userProfileImage.value!.path,
          filename: userProfileImage.value!.name,
        ),
      });
    }

    final response = await PisaServer().dio.post(
          '${PisaServer().baseURL}/v1/user-profile/update/${account.value.userProfileId}',
          options: Options(headers: {
            HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
          }),
          data: formdata,
        );

    //

    if (response.statusCode == 200) {
      final nav = Get.find<NavController>();
      nav.account.value = UserModel.fromJson(response.data['data']);
      nav.account.refresh();
      final storage = FlutterSecureStorage();
      storage.write(
        key: 'USER_ACCOUNT',
        value: jsonEncode(UserModel.fromJson(response.data['data']).toJson()),
      );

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

  void handleBack() {
    // nav.account = Get.back();
  }

  bool checkImageURL() {
    if (account.value.imageURL == null || account.value.imageURL == '') {
      return false;
    } else {
      return true;
    }
  }
}
