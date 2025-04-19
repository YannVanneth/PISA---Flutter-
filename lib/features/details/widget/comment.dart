import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/pisa_styles.dart';
import '../../../core/utils/format_utils.dart';
import '../controller/detail_screen_controller.dart';
import '../model/comment_model.dart';

class PISAComment extends StatefulWidget {
  final CommentModel comment;
  final int depth;
  final VoidCallback? onReply;
  final VoidCallback? onLike;
  final int level;

  const PISAComment({
    super.key,
    required this.comment,
    this.onLike,
    this.depth = 0,
    this.onReply,
    this.level = 0,
  });

  @override
  State<PISAComment> createState() => _PISACommentState();
}

class _PISACommentState extends State<PISAComment> {
  bool _showReplies = false;

  void _toggleLike() {
    setState(() {
      widget.comment.isLiked = !widget.comment.isLiked;
      widget.comment.reactCount += widget.comment.isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.comment.profileId;
    final controller = Get.find<DetailScreenController>();

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: widget.level != 3
            ? widget.depth * (widget.level == 1 ? 44.0 : 26.0)
            : 0,
        vertical: 8.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Stack(children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(profile.imageURL ?? ''),
              ),
              if (profile.isVerified != true)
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
                    child: Icon(
                      Icons.verified,
                      color: Get.isDarkMode
                          ? AppColor.tertiaryColor
                          : AppColor.secondaryColor,
                      size: 16,
                    ),
                  ),
                ),
            ]),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color:
                          Get.isDarkMode ? Colors.grey[800] : Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.firstName ?? 'Unknown',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          spacing: 5,
                          children: [
                            if (widget.comment.parentCommentId != null)
                              Text(
                                "@${widget.comment.parentCommentId?.profileId.firstName}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColor.secondaryColor,
                                ),
                              ),
                            Text(
                              widget.comment.content,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        FormatUtils.formatTimestamp(widget.comment.timestamp),
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: widget.onLike,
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
                            if (widget.comment.reactCount > 0)
                              Text(
                                FormatUtils.formatCount(
                                    widget.comment.reactCount),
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
                ],
              ),
            ),
          ]),

          /// Replies Section
          if (widget.comment.replies.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.comment.replies.length > 2)
                    GestureDetector(
                      onTap: () => setState(() => _showReplies = !_showReplies),
                      child: Text(
                        _showReplies
                            ? 'Hide Replies'
                            : 'View ${widget.comment.replies.length} Replies',
                        style: TextStyle(
                          color: AppColor.secondaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  if (_showReplies || widget.comment.replies.length <= 2)
                    AnimatedSize(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      child: Column(
                        children: widget.comment.replies
                            .map((reply) => PISAComment(
                                  comment: reply.comment,
                                  depth: widget.depth + 1,
                                  level: widget.level + 1,
                                  onReply: () =>
                                      controller.handleUserReply(reply.comment),
                                  onLike: () => controller
                                      .handleUserReaction(reply.comment),
                                ))
                            .toList(),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
