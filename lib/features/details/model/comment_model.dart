import 'package:pisa/features/details/widget/comment.dart';

import '../../home_screen/model/user_model.dart';

class CommentModel {
  int userCommentId;
  int recipeId;
  UserModel profileId;
  CommentModel? parentCommentId;
  int reactCount;
  int isVerified;
  // List<CommentModel> replies;
  List<PISAComment> replies;
  String content;
  bool isLiked;
  DateTime timestamp;

  CommentModel({
    this.parentCommentId,
    this.userCommentId = 0,
    this.recipeId = 0,
    required this.profileId,
    this.reactCount = 0,
    this.isVerified = 0,
    List<PISAComment>? replies,
    this.content = "",
    this.isLiked = false,
    required this.timestamp,
  }) : replies = replies ?? [];

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      userCommentId: json['users_comment_id'] ?? 0,
      recipeId: json['recipes_id'] ?? 0,
      profileId: UserModel.fromJson(json['profile_id']),
      reactCount: json['react_count'] ?? 0,
      isVerified: json['is_verified'] ?? 0,
      replies: (json['replies'] as List<dynamic>?)
              ?.map((item) => PISAComment(comment: CommentModel.fromJson(item)))
              .toList() ??
          [],
      content: json['contents'] ?? "",
      isLiked: json['is_liked'] ?? false,
      timestamp: DateTime.parse(json['created_at'] ?? "2022-01-01 08:30:00"),
      parentCommentId: json['parent_comment_id'] != null
          ? CommentModel.fromJson(json['parent_comment_id'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'recipes_id': recipeId,
      'profile_id': profileId.toJson()['user_profile_id'],
      'react_count': reactCount,
      'parent_comment_id': parentCommentId?.userCommentId,
      'contents': content,
    };
  }
}
