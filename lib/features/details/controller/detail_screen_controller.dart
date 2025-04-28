import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_server.dart';
import 'package:pisa/features/details/model/rating_model.dart';
import 'package:pisa/features/details/widget/comment.dart';
import 'package:pisa/features/notification/utils/pusher_service.dart';
import 'package:pisa/translations/pisa_localizations.dart';

import '../../home_screen/model/recipe_model.dart';
import '../../home_screen/model/user_model.dart';
import '../model/comment_model.dart';

class DetailScreenController extends GetxController {
  var isExpanded = false.obs;
  var isLoading = false.obs;
  var commentList = <CommentModel>[].obs;
  final commentController = TextEditingController().obs;
  final isReplying = false.obs;
  final index = 0.obs;
  final replyTo = ''.obs;
  late final RecipeModel recipe;
  late final UserModel account;
  final recipeRating = 0.0.obs;
  final parentCommentId = 0.obs;
  final allComments = <CommentModel>[].obs;
  var isEnglish = false.obs;
  var rating = <RatingModel>[].obs;
  var detailerServer = PisaServer();

  @override
  void onInit() {
    recipe =
        RecipeModel.fromJson(Get.arguments['recipe'] as Map<String, dynamic>);
    account =
        UserModel.fromJson(Get.arguments['account'] as Map<String, dynamic>);
    loadComments();
    PusherService()
        .pusher
        .subscribe(channelName: "recipe-post.${recipe.recipesId}");
    super.onInit();
  }

  @override
  void onClose() {
    PusherService()
        .pusher
        .unsubscribe(channelName: "recipe-post.${recipe.recipesId}");
    super.onClose();
  }

  void toggleExpanded() {
    isExpanded.value = !isExpanded.value;
    update();
  }

  String _convertToKhmerNumber(int number) {
    switch (number) {
      case 0:
        return '០';
      case 1:
        return '១';
      case 2:
        return '២';
      case 3:
        return '៣';
      case 4:
        return '៤';
      case 5:
        return '៥';
      case 6:
        return '៦';
      case 7:
        return '៧';
      case 8:
        return '៨';
      case 9:
        return '៩';
    }
    return number.toString();
  }

  String getKhmerNumber(int number) {
    List<int> numbers = [];

    if (number > 10) {
      numbers = number.toString().split('').map((e) => int.parse(e)).toList();
    }

    if (numbers.isNotEmpty) {
      StringBuffer khmerNumber = StringBuffer();
      for (var number in numbers) {
        khmerNumber.write(_convertToKhmerNumber(number));
      }
      return khmerNumber.toString();
    } else if (number < 10) {
      return _convertToKhmerNumber(number);
    }
    return number.toString();
  }

  Future<void> loadComments() async {
    if (isLoading.value) return;
    isLoading(true);
    try {
      final comment = await PisaServer().dio.get(
            '${PisaServer().baseURL}/v1/comment/index',
            queryParameters: {
              'recipe_id': recipe.recipesId,
            },
            options: Options(
              headers: {
                HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
              },
            ),
          );

      if (comment.statusCode == 200) {
        final decode = (comment.data['data'] as List)
            .map((e) => CommentModel.fromJson(e))
            .toList();

        allComments.clear();
        allComments.addAll(decode.toSet().toList());
        commentList.clear();
        commentList.addAll(_commentList(allComments));
      } else {
        print('Comment load failed with status: ${comment.statusCode}');
        // Don't block UI - just show error
        Get.snackbar('Error', 'Failed to load comments (${comment.statusCode})',
            snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      print(e);
    }
    update();
    isLoading.value = false;
  }

  Future<void> refreshComments() async {
    commentList.clear();
    commentList.addAll(_commentList(allComments));
    update();
  }

  List<CommentModel> _commentList(List<CommentModel> comments) {
    final temp = <CommentModel>[];

    for (var item in comments) {
      if (item.parentCommentId != null) {
        final parent = comments.firstWhereOrNull((element) =>
            element.userCommentId == item.parentCommentId?.userCommentId);

        if (parent != null &&
            !parent.replies.any(
                (reply) => reply.comment.userCommentId == item.userCommentId)) {
          parent.replies.add(PISAComment(
            comment: item,
          ));
        }
      } else {
        if (!temp.any((e) => e.userCommentId == item.userCommentId)) {
          temp.add(item);
        }
      }
    }

    return temp;
  }

  void handleUserReaction(CommentModel comment) async {
    try {
      final index = commentList.indexWhere(
          (element) => element.userCommentId == comment.userCommentId);

      if (index == -1) return;

      final response = await PisaServer().dio.post(
            '${PisaServer().baseURL}/v1/comment/reaction',
            data: {
              'comment_id': comment.userCommentId,
              'is_liked': !comment.isLiked,
            },
            options: Options(headers: {
              HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
            }),
          );

      if (response.statusCode == 200) {
        if (allComments[index].isLiked) {
          allComments[index].reactCount -= 1;
        } else {
          allComments[index].reactCount += 1;
        }

        allComments[index].isLiked = !allComments[index].isLiked;

        commentList.clear();
        commentList.addAll(_commentList(allComments));

        update();
      } else {
        Get.snackbar("Error", "Failed to update reaction");
      }
    } catch (e) {
      print("error $e");
    }
  }

  void handleUserReply(CommentModel comment) {
    replyTo.value = comment.profileId.firstName ?? '';
    parentCommentId.value = comment.userCommentId;
    isReplying.value = true;
    update();
  }

  void handleUserReplySent(CommentModel comment) async {
    try {
      if (isReplying.value) {
        final parent = allComments
            .firstWhere((e) => e.userCommentId == parentCommentId.value);

        comment.parentCommentId = parent;

        allComments.add(comment);

        commentList.clear();
        commentList.addAll(_commentList(allComments));

        await PisaServer().dio.post(
          '${PisaServer().baseURL}/v1/comment/handleComment',
          options: Options(headers: {
            HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
          }),
          data: {
            'recipes_id': recipe.recipesId,
            'contents': comment.content,
            'parent_comment_id': parentCommentId.value,
          },
        );

        isReplying.value = false;
      } else {
        allComments.add(comment);
        commentList.clear();
        commentList.addAll(_commentList(allComments));

        await PisaServer().dio.post(
          '${PisaServer().baseURL}/v1/comment/handleComment',
          options: Options(headers: {
            HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
          }),
          data: {
            'recipes_id': recipe.recipesId,
            'contents': comment.content,
          },
        );
      }

      commentController.value.text = '';
      update();
    } catch (e) {
      Get.snackbar(e.toString() ?? 'no error', e.toString() ?? 'No error');
    }
  }

  Future<void> userRating(int? userId, int recipeID, double rating) async {
    try {
      var response = await detailerServer.dio.post(
        '${detailerServer.baseURL}/v1/set-rating/ratings',
        queryParameters: {
          'recipes_id': recipeID,
          'profile_id': userId,
          'rating_value': rating.toInt(),
        },
        options: Options(
          headers: {
            HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
          },
        ),
      );
      print("Response: ${response.data}");
    } catch (e) {
      if (e is DioException) {
        print("Error posting rating: ${e.message}");
        print("Response: ${e.response?.data}");
      } else {
        print("Unexpected error: $e");
      }
    }
  }

  Future<List<RatingModel>> showUserRating(int recipeId, int profileId) async {
    final List<RatingModel> ratings = [];

    try {
      final response = await detailerServer.dio.get(
        '${detailerServer.baseURL}/v1/set-rating/show-rating',
        queryParameters: {
          'recipes_id': recipeId,
          'profile_id': profileId,
        },
        options: Options(
          headers: {
            HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
          },
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data;

        if (data is List) {
          for (var item in data) {
            if (item is Map<String, dynamic>) {
              ratings.add(RatingModel.fromJson(item));
            }
          }
        } else if (data is Map<String, dynamic>) {
          ratings.add(RatingModel.fromJson(data));
        } else {
          print('Unexpected data format: ${data.runtimeType}');
        }
      } else {
        print('Error: API returned status code ${response.statusCode}');
      }
    } catch (e, stackTrace) {
      print('Error fetching rating data: $e');
      print('Stack trace: $stackTrace');
    }
    return ratings;
  }

  Future<double> showAverageStar(int recipeId) async {
    try {
      final response = await detailerServer.dio.get(
        '${detailerServer.baseURL}/v1/set-rating/show-by-recipe/',
        queryParameters: {'recipes_id': recipeId},
        options: Options(
          headers: {
            HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
          },
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic> &&
            data.containsKey('average_rating')) {
          return (data['average_rating'] as num).toDouble();
        }
      }
      return 0.0;
    } catch (e, stackTrace) {
      debugPrint('Error loading average rating: $e');
      debugPrint('Stack trace: $stackTrace');
      return 0.0;
    }
  }

  void handleUserReplyCancel() {
    commentController.value.text = '';
    isReplying.value = false;
    update();
  }

  void handleRating(double rating, RecipeModel recipes, UserModel users) async {
    recipeRating.value = rating;
    print("Rating value ${recipeRating.value}");
    await userRating(
        users.userProfileId!, recipes.recipesId, recipeRating.value);
    var response = update();
  }

  void checkLanguage() {
    isEnglish.value = PISATranslations.locale == Language.english.lang;
  }

  String getTitle() {
    return isEnglish.value ? recipe.recipesTitleEn : recipe.recipesTitleKm;
  }

  String getDescription() {
    return isEnglish.value
        ? recipe.recipesDescriptionEn
        : recipe.recipesDescriptionKm;
  }
}
