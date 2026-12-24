class ChatMessageEntity {
  final String content;
  final bool isUser;
  final DateTime timestamp;

  ChatMessageEntity({
    required this.content,
    required this.isUser,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}
