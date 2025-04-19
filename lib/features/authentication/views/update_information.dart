import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/features/authentication/controllers/update_information_controller.dart';
import 'package:pisa/widgets/pisa_text_field.dart';

import '../../../core/constants/pisa_styles.dart';
import '../../../widgets/main_button.dart';

class UpdateInformation extends GetView<UpdateInformationController> {
  const UpdateInformation({super.key});

  @override
  Widget build(BuildContext context) {
    return GetX(
      init: controller,
      builder: (_) => Scaffold(
        appBar: AppBar(
          title: const Text("Change Information"),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
          child: Column(
            spacing: 30,
            children: [
              GestureDetector(
                onTap: controller.handleImagePicker,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.shade100,
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage(controller.account.value.imageURL!),
                    ),
                    border: Border.all(color: Colors.grey.shade300, width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 10,
                        spreadRadius: 1,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: !controller.checkImageURL()
                            ? Icon(
                                Icons.person,
                                size: 50,
                                color: Colors.grey.shade600,
                              )
                            : ClipOval(
                                child: controller.userProfileImage.value != null
                                    ? Image.file(
                                        File(controller
                                            .userProfileImage.value!.path),
                                        fit: BoxFit.cover,
                                        width: 120,
                                        height: 120,
                                      )
                                    : Image.network(
                                        controller.account.value.imageURL!,
                                        fit: BoxFit.cover,
                                        width: 120,
                                        height: 120,
                                      ),
                              ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppColor.tertiaryColor,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: Icon(
                            Icons.edit,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                spacing: 5,
                children: [
                  PisaTextField(
                    controller: controller.firstName.value,
                    icon: Icons.person,
                    labelText: "First Name",
                  ),
                  PisaTextField(
                    controller: controller.lastName.value,
                    icon: Icons.person,
                    labelText: "Last Name",
                  ),
                  PisaTextField(
                    controller: controller.password.value,
                    icon: Icons.lock,
                    labelText: "Password",
                    isSecret: true,
                  ),
                  MainButton(
                    text: "Update",
                    onPressed: controller.handleUpdateInfo,
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
