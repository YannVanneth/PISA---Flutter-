import 'package:get/get.dart';

class DetailState extends GetxController {
  bool isExpanded = false;
  var selectedRating = 0.obs;

  void toggleExpanded() {
    isExpanded = !isExpanded;
    update();
  }

  // git restore --unstaged
}
