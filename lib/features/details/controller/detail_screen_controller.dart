import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../comment.dart';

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
    commentList.addAll([
      CommentModel(
          id: "1",
          username: "Sok Piseth",
          profileImageUrl:
              "https://images.unsplash.com/photo-1603415526960-f7e0328fcd4b",
          text: "This is really helpful, thank you!",
          timestamp: DateTime(2022, 1, 1, 8, 30),
          replies: []),
      CommentModel(
        id: "2",
        username: "Mina Sochenda",
        profileImageUrl:
            "https://images.unsplash.com/photo-1552058544-f2b08422138a",
        text: "This looks amazing!",
        timestamp: DateTime(2022, 3, 15, 10, 45),
        replies: [],
      ),
      CommentModel(
          id: "3",
          username: "Chan Dara",
          profileImageUrl:
              "https://ui-avatars.com/api/?name=Chan+Dara&background=random",
          text: "Can you explain more about this?",
          timestamp: DateTime(2022, 6, 5, 9, 20),
          replies: []),
      CommentModel(
        id: "4",
        username: "Rin Sanorm",
        profileImageUrl:
            "https://images.unsplash.com/photo-1527980965255-d3b416303d12",
        text: "Nice work bro!",
        timestamp: DateTime(2023, 2, 10, 16, 12),
        replies: [],
      ),
      CommentModel(
        id: "5",
        username: "Mach Mol",
        profileImageUrl:
            "https://ui-avatars.com/api/?name=Mach+Mol&background=random",
        text: "Thanks for sharing this!",
        timestamp: DateTime(2023, 4, 21, 13, 30),
        replies: [],
      ),
      CommentModel(
        id: "6",
        username: "David Lin",
        profileImageUrl:
            "https://images.unsplash.com/photo-1614283402062-4063a17de0c5",
        text: "What’s the source of this info?",
        timestamp: DateTime(2023, 5, 5, 8, 0),
        replies: [],
      ),
      CommentModel(
        id: "7",
        username: "Srey Pov",
        profileImageUrl:
            "https://ui-avatars.com/api/?name=Srey+Pov&background=random",
        text: "So helpful, appreciate it!",
        timestamp: DateTime(2023, 8, 1, 11, 25),
        replies: [],
      ),
      CommentModel(
        id: "8",
        username: "Phou Sienghai",
        profileImageUrl:
            "https://images.unsplash.com/photo-1506794778202-cad84cf45f1d",
        text: "🔥🔥🔥",
        timestamp: DateTime(2023, 10, 12, 19, 55),
        replies: [],
      ),
      CommentModel(
        id: "9",
        username: "Yat Saratphearun",
        profileImageUrl:
            "https://ui-avatars.com/api/?name=Yat+Saratphearun&background=random",
        text: "Keep it up!",
        timestamp: DateTime(2024, 1, 1, 7, 30),
        replies: [],
      ),
      CommentModel(
        id: "10",
        username: "Kosal Rithy",
        profileImageUrl:
            "https://images.unsplash.com/photo-1544005313-94ddf0286df2",
        text: "Waiting for your next post!",
        timestamp: DateTime(2024, 2, 14, 22, 10),
        replies: [],
      ),
    ]);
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
    // final text = commentController.value.text;
    // if (text.isNotEmpty) {
    commentList[index].replies?.add(comment);
    commentController.value.text = '';
    isReplying.value = false;
    update();
    // }
  }

  void handleUserReplyCancel() {
    commentController.value.text = '';
    isReplying.value = false;
    update();
  }
}
