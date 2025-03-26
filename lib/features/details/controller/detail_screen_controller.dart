import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_server.dart';

import '../model/comment_model.dart';

class DetailScreenController extends GetxController {
  bool isExpanded = false;
  var selectedRating = 0.obs;
  var commentList = <CommentModel>[].obs;
  final commentController = TextEditingController().obs;
  final isReplying = false.obs;
  final index = 0.obs;

  @override
  void onInit() {
    loadComments();
    super.onInit();
  }

  void toggleExpanded() {
    isExpanded = !isExpanded;
    update();
  }

  Future<void> loadComments() async {
    try {
      final comment = await PisaServer()
          .dio
          .get('${PisaServer().baseURL}/v1/comment/index');

      if (comment.statusCode == 200) {
        final decode = (comment.data['data'] as List)
            .map(
              (e) => CommentModel.fromJson(e),
            )
            .toList();
        commentList.addAll(decode);
      }
    } catch (e) {
      print(e);
    }
    update();
  }

  void handleUserReaction(int index) {
    commentList[index].isLiked = !commentList[index].isLiked;
    update();
  }

  void handleUserReply(int index) {
    commentController.value.text = '';
    commentController.value.text = '@${commentList[index].username} ';
    isReplying.value = true;
    this.index.value = index;
    update();
  }

  void handleUserReplySent(int index, CommentModel comment) {
    if (isReplying.value) {
      commentList[index].replies.add(comment);
      commentController.value.text = '';
      isReplying.value = false;
    } else {
      commentList.add(comment);
    }
    update();
  }

  void handleUserReplyCancel() {
    commentController.value.text = '';
    isReplying.value = false;
    update();
  }
}
