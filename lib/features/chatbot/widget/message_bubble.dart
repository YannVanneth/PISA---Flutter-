import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pretty_animated_text/pretty_animated_text.dart';

import '../model/chat_message_model.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;
  int index;

  MessageBubble({Key? key, required this.message, required this.index})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment:
            index.isEven ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          if (!message.isUser)
            Container(
              padding: const EdgeInsets.only(right: 8.0),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Theme.of(context).primaryColor,
                  width: 2,
                ),
              ),
              child: CachedNetworkImage(
                imageUrl:
                    'https://scontent.fpnh12-1.fna.fbcdn.net/v/t39.30808-6/481330658_1149956313588408_8920355418355816680_n.jpg?stp=cp6_dst-jpg_tt6&_nc_cat=108&ccb=1-7&_nc_sid=833d8c&_nc_eui2=AeFso9GwiDbGKu_ikL_RXf9kHQBh_2k7SQIdAGH_aTtJAp7XFZDyVy38nFe1e1wDGI6BJiWM8Y7zx_68g3BcDJvQ&_nc_ohc=WDOUf0EQZrkQ7kNvgF9Jcw8&_nc_oc=AdjLE8XBMSERg4s1mXH9ky0K_PytUHeQ1tPiYjpu6GMdJgK4tfLe8AQLdf_WU7GQEUc&_nc_zt=23&_nc_ht=scontent.fpnh12-1.fna&_nc_gid=A_8yEYgmmDRjzRxdGjZ68Ty&oh=00_AYENCHbprLVSBRsrz-S5sM5sjW_y1whiAU44y-9bGMi2Vw&oe=67D8A657',
                height: 32,
                width: 42,
                fit: BoxFit.cover,
              ),
            ),
          if (message.isUser) const Spacer(),
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.8,
            ),
            padding: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: message.isUser
                  ? AppColor.secondaryColor
                  : isDarkMode
                      ? Colors.grey[800]
                      : Colors.grey[200],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (message.isUser)
                  Text(
                    message.text,
                    style: TextStyle(
                      color: message.isUser ? Colors.white : null,
                    ),
                  )
                else
                  ChimeBellText(
                    text: message.text,
                    duration: const Duration(milliseconds: 300),
                    type: AnimationType.word,
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                Padding(
                  padding: EdgeInsets.only(top: 1),
                  child: Text(
                    _formatTime(message.timestamp),
                    style: TextStyle(
                      fontSize: 12,
                      color: message.isUser
                          ? Colors.white.withOpacity(0.7)
                          : Colors.grey[600],
                    ),
                  ),
                )
              ],
            ),
          ),
          if (message.isUser)
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: CircleAvatar(
                backgroundColor: Colors.grey[400],
                child: const Icon(Icons.person, color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }

  String _formatTime(DateTime timestamp) {
    return '${timestamp.hour}:${timestamp.minute.toString().padLeft(2, '0')}';
  }
}

// Add custom message type to handle AI typing indicator
class TypingIndicator extends Message {
  const TypingIndicator({
    required super.id,
    required super.author,
    required super.createdAt,
  });
}

// In controller
void showTypingIndicator() {
  messages.insert(
      0,
      TypingIndicator(
        id: UniqueKey().toString(),
        author: controller.bot,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ));
}
