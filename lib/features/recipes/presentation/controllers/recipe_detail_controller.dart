import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/services/pusher_service.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';
import 'package:pisa/features/recipes/data/models/recipe_models.dart';
import 'package:pisa/features/recipes/domain/entities/recipe_entities.dart';
import 'package:pisa/features/recipes/domain/repositories/recipe_repository.dart';

class RecipeDetailController extends GetxController {
  final RecipeRepository repository;

  RecipeDetailController({required this.repository});

  late final RecipeEntity recipe;

  final TextEditingController commentCtrl = TextEditingController();
  final RxList<CommentEntity> comments = <CommentEntity>[].obs;
  final RxBool isLoadingComments = false.obs;
  final RxBool isSendingComment = false.obs;
  final RxDouble averageRating = 0.0.obs;
  final RxDouble userRating = 0.0.obs;
  final RxBool isExpandedDescription = false.obs;

  final RxnInt replyParentId = RxnInt();
  final RxString replyToName = ''.obs;

  final List<CommentEntity> _flatComments = [];
  StreamSubscription<PusherEventPayload>? _pusherSub;

  @override
  void onInit() {
    super.onInit();
    recipe = Get.arguments as RecipeEntity;
    loadComments();
    loadAverageRating();
    PusherService.instance.subscribe('recipe-post.${recipe.id}');
    _pusherSub = PusherService.instance.events.listen(_handlePusherEvent);
  }

  @override
  void onClose() {
    _pusherSub?.cancel();
    PusherService.instance.unsubscribe('recipe-post.${recipe.id}');
    commentCtrl.dispose();
    super.onClose();
  }

  Future<void> loadComments() async {
    isLoadingComments.value = true;
    try {
      final fetched = await repository.getComments(recipe.id);
      _flatComments
        ..clear()
        ..addAll(fetched);
      comments.assignAll(_buildCommentTree(_flatComments));
    } catch (e) {
      debugPrint('RecipeDetailController loadComments error: $e');
    } finally {
      isLoadingComments.value = false;
    }
  }

  Future<void> loadAverageRating() async {
    try {
      averageRating.value = await repository.getAverageRating(recipe.id);
    } catch (e) {
      debugPrint('RecipeDetailController loadAverageRating error: $e');
    }
  }

  Future<void> submitRating(double value) async {
    final profileId =
        Get.find<AuthController>().currentUser.value?.userProfileId;
    if (profileId == null) return;
    userRating.value = value;
    try {
      await repository.submitRating(
        recipeId: recipe.id,
        profileId: profileId,
        ratingValue: value.round(),
      );
      await loadAverageRating();
    } catch (e) {
      debugPrint('RecipeDetailController submitRating error: $e');
    }
  }

  void startReply(CommentEntity comment) {
    replyParentId.value = comment.parentCommentId ?? comment.id;
    replyToName.value = comment.author.fullName;
  }

  void cancelReply() {
    replyParentId.value = null;
    replyToName.value = '';
  }

  Future<void> sendComment() async {
    final text = commentCtrl.text.trim();
    if (text.isEmpty || isSendingComment.value) return;
    isSendingComment.value = true;

    try {
      await repository.postComment(
        recipeId: recipe.id,
        content: text,
        parentCommentId: replyParentId.value,
      );
      commentCtrl.clear();
      cancelReply();
      await loadComments();
    } catch (e) {
      debugPrint('RecipeDetailController sendComment error: $e');
    } finally {
      isSendingComment.value = false;
    }
  }

  Future<void> toggleReaction(CommentEntity comment) async {
    final nextLiked = !comment.isLiked;
    try {
      final ok = await repository.toggleCommentReaction(
        commentId: comment.id,
        isLiked: nextLiked,
      );
      if (!ok) return;

      final idx = _flatComments.indexWhere((c) => c.id == comment.id);
      if (idx != -1) {
        final current = _flatComments[idx];
        _flatComments[idx] = current.copyWith(
          isLiked: nextLiked,
          reactCount: nextLiked
              ? current.reactCount + 1
              : (current.reactCount > 0 ? current.reactCount - 1 : 0),
        );
        comments.assignAll(_buildCommentTree(_flatComments));
      }
    } catch (e) {
      debugPrint('RecipeDetailController toggleReaction error: $e');
    }
  }

  List<CommentEntity> _buildCommentTree(List<CommentEntity> flat) {
    final Map<int, List<CommentEntity>> repliesByParent = {};
    final List<CommentEntity> roots = [];

    for (final item in flat) {
      if (item.parentCommentId != null) {
        repliesByParent.putIfAbsent(item.parentCommentId!, () => []).add(item);
      } else {
        roots.add(item);
      }
    }

    return roots
        .map(
          (root) => root.copyWith(
            replies: [
              ...root.replies,
              ...(repliesByParent[root.id] ?? const []),
            ],
          ),
        )
        .toList();
  }

  void _handlePusherEvent(PusherEventPayload event) {
    if (event.eventName == 'comment.post' &&
        event.channelName == 'recipe-post.${recipe.id}') {
      final incoming = CommentModel.fromJson(event.data);
      if (!_flatComments.any((c) => c.id == incoming.id)) {
        _flatComments.add(incoming);
        comments.assignAll(_buildCommentTree(_flatComments));
      }
    }
  }
}
