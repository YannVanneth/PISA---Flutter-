import 'dart:convert';

class CommentModel {
  int id;
  String username;
  String text;
  String profileImageUrl;
  DateTime timestamp;
  bool isLiked;
  int likes;
  bool isVerified;
  List<CommentModel> replies;
  int parentId;

  CommentModel({
    required this.id,
    required this.username,
    required this.text,
    required this.profileImageUrl,
    required this.timestamp,
    this.isVerified = false,
    this.replies = const [],
    this.isLiked = false,
    this.likes = 0,
    this.parentId = 0,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['users_comment_id'] ?? 0,
      username: json['profile_id']['first_name'] ?? "",
      text: json['comment_content'] ?? "",
      profileImageUrl:
          'https://i.pinimg.com/736x/62/7a/b7/627ab7396b4b822ca8fe7ae54cef70b2.jpg',
      //json['profile_image_url'],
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
}
