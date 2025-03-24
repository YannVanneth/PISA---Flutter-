import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pisa/features/details/model/user_comment_model.dart';

class DetailScreenController extends GetxController {
  bool isExpanded = false;
  var selectedRating = 0.obs;
  final commentList = <UserCommentModel>[].obs;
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
    commentList.addAll(
      List.generate(
        10,
        (index) => UserCommentModel(
            id: index.toString(),
            userId: 'user_id_$index',
            userName: 'User Name $index',
            userImage: 'https://i.pravatar.cc/150',
            comment: 'Comment $index',
            date: '2021-09-01',
            isReacted: index.isEven,
            replies: [
              UserCommentModel(
                id: 'reply_$index',
                userId: 'user_id_$index',
                userName: 'replay Name $index',
                userImage: 'https://i.pravatar.cc/150',
                comment: 'Reply $index',
                date: '2021-09-01',
                isReacted: index.isEven,
              ),
            ]),
      ),
    );
  }

  void handleUserReaction(int index) {
    commentList[index].isReacted = !commentList[index].isReacted;
    update();
  }

  void handleUserReply(int index) {
    commentController.value.text = '';
    commentController.value.text = '@${commentList[index].userName} ';
    isReplying.value = true;
    this.index.value = index;
    update();
  }

  void handleUserReplyCancel() {
    commentController.value.text = '';
    isReplying.value = false;
    update();
  }
}
