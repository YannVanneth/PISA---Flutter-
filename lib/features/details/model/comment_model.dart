class CommentModel {
  String id;
  String username;
  String text;
  String profileImageUrl;
  DateTime timestamp;
  bool isLiked;
  int likes;
  bool isVerified;
  List<CommentModel> replies;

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
  });
}
