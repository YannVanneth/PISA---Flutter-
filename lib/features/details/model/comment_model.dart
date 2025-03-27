import 'dart:convert';

class CommentModel {
  int id;
  String username;
  String text;
  String profileImageUrl;
  DateTime? timestamp;
  bool isLiked;
  int likes;
  bool isVerified;
  List<CommentModel> replies;
  int parentId;
  int userProfileId;
  int recipeId;

  CommentModel({
    this.id = 0,
    this.username = "",
    this.text = "",
    this.profileImageUrl = "",
    this.timestamp,
    this.isVerified = false,
    this.replies = const [],
    this.isLiked = false,
    this.likes = 0,
    this.parentId = 0,
    this.recipeId = 0,
    this.userProfileId = 0,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['users_comment_id'] ?? 0,
      userProfileId: json['profile_id']['user_profile_id'] ?? 0,
      username: json['profile_id']['first_name'] ?? "",
      text: json['comment_content'] ?? "",
      recipeId: json['recipes_id'] ?? 1,
      profileImageUrl:
          'https://i.pinimg.com/736x/62/7a/b7/627ab7396b4b822ca8fe7ae54cef70b2.jpg',
      //json['profile_id']['imageURL'],
      timestamp: DateTime.parse(json['created_at'] ?? "2022-01-01 08:30:00"),
      isLiked: json['is_liked'] == 1 ? true : false,
      likes: json['react_count'] as int,
      isVerified: json['is_verified'] == 1 ? true : false,
      replies: json['replies'] != null && json['replies'] is List
          ? List<CommentModel>.from(jsonDecode((json['replies']))
              .map((item) => CommentModel.fromJson(item)))
          : [],
      parentId: json['parent_comment_id'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'users_comment_id': id,
      // 'recipes_id': recipeId,
      'recipes_id': 1,
      'profile_id': userProfileId,
      'comment_content': text,
      'profile_image_url': profileImageUrl,
      'is_liked': isLiked ? 1 : 0,
      'react_count': likes,
      'is_verified': isVerified ? 1 : 0,
      'replies': jsonEncode(replies.map((e) => e.toJson()).toList()),
      'parent_comment_id': parentId,
    };
  }
}
