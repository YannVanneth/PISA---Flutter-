import 'package:get/get.dart';

class DetailState extends GetxController {
  bool isExpanded = false;

  void toggleExpanded() {
    isExpanded = !isExpanded;
    update();
  }

  // git restore --unstaged
}
