import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_server.dart';

import '../../home_screen/model/recipe_model.dart';
import '../../home_screen/model/user_model.dart';
import '../model/comment_model.dart';

class DetailScreenController extends GetxController {
  bool isExpanded = false;
  // var selectedRating = 0.obs;
  var commentList = <CommentModel>[].obs;
  final commentController = TextEditingController().obs;
  final isReplying = false.obs;
  final index = 0.obs;
  late final RecipeModel recipe;
  late final UserModel account;
  final recipeRating = 0.0.obs;

  @override
  void onInit() {
    recipe =
        RecipeModel.fromJson(Get.arguments['recipe'] as Map<String, dynamic>);
    account =
        UserModel.fromJson(Get.arguments['account'] as Map<String, dynamic>);
    // recipeRating.value = recipe.rec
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
          .get('${PisaServer().baseURL}/v1/comment/index', queryParameters: {
        'recipes_id': recipe.recipesId,
      });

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

  void handleUserReplySent(int index, CommentModel comment) async {
    if (isReplying.value) {
      commentList[index].replies.add(comment);
      isReplying.value = false;
    } else {
      commentList.add(comment);

      await PisaServer().dio.post(
          '${PisaServer().baseURL}/v1/comment/handleComment',
          data: comment.toJson());
    }

    commentController.value.text = '';
    update();
  }

  void handleUserReplyCancel() {
    commentController.value.text = '';
    isReplying.value = false;
    update();
  }

  void handleRating(double rating) {
    recipeRating.value = rating;
    update();
  }
}
