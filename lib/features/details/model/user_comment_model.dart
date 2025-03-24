class UserCommentModel {
  final String id;
  final String userId;
  final String userName;
  final String userImage;
  final String comment;
  final String date;
  late bool isReacted;
  late List<UserCommentModel> replies;

  UserCommentModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userImage,
    required this.comment,
    required this.date,
    required this.isReacted,
    this.replies = const [],
  });

  factory UserCommentModel.fromJson(Map<String, dynamic> json) {
    return UserCommentModel(
      id: json['id'],
      userId: json['user_id'],
      userName: json['username'],
      userImage: json['user_image'],
      comment: json['comment'],
      date: json['date'],
      isReacted: json['is_reacted'],
    );
  }
}
