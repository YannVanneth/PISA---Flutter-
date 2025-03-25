import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/pisa_styles.dart';

// Comment Model to represent nested comment structure
class CommentModel {
  final String id;
  final String username;
  final String profileImageUrl;
  final String text;
  final DateTime timestamp;
  List<CommentModel>? replies;
  bool isLiked;
  bool isVerified;
  int likes;

  CommentModel({
    required this.id,
    required this.username,
    required this.profileImageUrl,
    required this.text,
    required this.timestamp,
    this.replies,
    this.isLiked = false,
    this.isVerified = false,
    this.likes = 0,
  });
}

class NestedCommentsWidget extends StatefulWidget {
  final CommentModel comment;
  final int depth;
  final VoidCallback? onReply;

  const NestedCommentsWidget({
    Key? key,
    required this.comment,
    this.depth = 0,
    this.onReply,
  }) : super(key: key);

  @override
  _NestedCommentsWidgetState createState() => _NestedCommentsWidgetState();
}

class _NestedCommentsWidgetState extends State<NestedCommentsWidget> {
  bool _showReplies = false;

  String _likeCount(int likes) {
    if (likes >= 1000) {
      return '${likes / 1000}k'.replaceAll('.0', '');
    } else if (likes >= 1000000) {
      return '${likes / 1000000}m'.replaceAll('.0', '');
    } else if (likes >= 1000000000) {
      return '${likes / 1000000000}b'.replaceAll('.0', '');
    }

    return '$likes';
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inHours < 1) return '${difference.inMinutes}m';
    if (difference.inDays < 1) return '${difference.inHours}h';
    if (difference.inDays < 30) return '${difference.inDays}d';
    return '${(difference.inDays / 30).floor()}mo';
  }

  void _toggleLike() {
    setState(() {
      widget.comment.isLiked = !widget.comment.isLiked;
      widget.comment.likes += widget.comment.isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: widget.depth * 16.0,
        top: 8.0,
        right: 16.0,
        bottom: 8.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Main Comment Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Image
              Stack(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundImage:
                        NetworkImage(widget.comment.profileImageUrl),
                  ),
                  if (!widget.comment.isVerified)
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Get.isDarkMode
                                ? Get.theme.scaffoldBackgroundColor
                                : Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Stack(
                            children: [
                              Container(),
                              Positioned(
                                bottom: 4,
                                left: 5,
                                child: Container(
                                  height: 8,
                                  width: 8,
                                  color: Colors.white,
                                ),
                              ),
                              Icon(
                                Icons.verified,
                                color: Get.isDarkMode
                                    ? AppColor.tertiaryColor
                                    : AppColor.secondaryColor,
                                size: 16,
                              ),
                            ],
                          )),
                    ),
                ],
              ),
              const SizedBox(width: 10),

              // Comment Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Get.isDarkMode
                            ? Colors.grey[800]
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Username
                          Text(
                            widget.comment.username,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),

                          // Comment Text
                          Text(
                            widget.comment.text,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),

                    // Action Row
                    Padding(
                      padding: const EdgeInsets.only(top: 6.0),
                      child: Row(
                        children: [
                          // Timestamp
                          Text(
                            _formatTimestamp(widget.comment.timestamp),
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Like Button
                          GestureDetector(
                            onTap: _toggleLike,
                            child: Row(
                              children: [
                                Icon(
                                  widget.comment.isLiked
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: widget.comment.isLiked
                                      ? Colors.red
                                      : Colors.grey,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                if (widget.comment.likes > 0)
                                  Text(
                                    _likeCount(widget.comment.likes),
                                    // '${widget.comment.likes}',
                                    style: TextStyle(
                                      color: widget.comment.isLiked
                                          ? Colors.red
                                          : Colors.grey,
                                      fontSize: 12,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Reply Button
                          GestureDetector(
                            onTap: widget.onReply,
                            child: Text(
                              'Reply',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Replies Section
          if (widget.comment.replies!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 50.0, top: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Show/Hide Replies Toggle
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _showReplies = !_showReplies;
                      });
                    },
                    child: Text(
                      _showReplies
                          ? 'Hide Replies'
                          : 'View ${widget.comment.replies!.length} Replies',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),

                  // Nested Replies
                  if (_showReplies)
                    ...widget.comment.replies!
                        .map((reply) => NestedCommentsWidget(
                              comment: reply,
                              depth: widget.depth + 1,
                            ))
                        .toList(),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// Example Usage Page
class CommentThreadPage extends StatefulWidget {
  @override
  _CommentThreadPageState createState() => _CommentThreadPageState();
}

class _CommentThreadPageState extends State<CommentThreadPage> {
  // Sample comment tree data
  List<CommentModel> comments = [
    CommentModel(
        id: '1',
        username: 'John Doe',
        profileImageUrl: 'https://example.com/john.jpg',
        text: 'Great post about Flutter!',
        timestamp: DateTime.now().subtract(Duration(hours: 2)),
        likes: 5,
        replies: [
          CommentModel(
              id: '1.1',
              username: 'Jane Smith',
              profileImageUrl: 'https://example.com/jane.jpg',
              text: 'Thanks for sharing!',
              timestamp: DateTime.now().subtract(Duration(hours: 1)),
              likes: 2,
              replies: [
                CommentModel(
                  id: '1.1.1',
                  username: 'Mike Johnson',
                  profileImageUrl: 'https://example.com/mike.jpg',
                  text: 'Totally agree!',
                  timestamp: DateTime.now(),
                  likes: 1,
                )
              ]),
          CommentModel(
            id: '1.2',
            username: 'Alice Brown',
            profileImageUrl: 'https://example.com/alice.jpg',
            text: 'Can you elaborate more?',
            timestamp: DateTime.now().subtract(Duration(minutes: 30)),
            likes: 1,
          )
        ]),
    CommentModel(
      id: '2',
      username: 'Emily Wilson',
      profileImageUrl: 'https://example.com/emily.jpg',
      text: 'Interesting discussion!',
      timestamp: DateTime.now().subtract(Duration(days: 1)),
      likes: 3,
    )
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Comment Thread')),
      body: ListView(
        children: comments
            .map((comment) => NestedCommentsWidget(
                  comment: comment,
                  onReply: () {
                    // Implement reply logic here
                    print('Reply to ${comment.username}');
                  },
                ))
            .toList(),
      ),
    );
  }
}
