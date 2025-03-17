class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

class User {
  final String id;
  final String firstName;

  const User({
    required this.id,
    this.firstName = '',
  });
}
