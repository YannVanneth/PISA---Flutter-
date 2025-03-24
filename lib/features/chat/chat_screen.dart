import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pretty_animated_text/pretty_animated_text.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../../controller/chat_controller.dart';
import '../../core/constants/pisa_styles.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ChatController controller = Get.isRegistered<ChatController>()
        ? Get.find<ChatController>()
        : Get.put(ChatController());
    final TextEditingController messageController = TextEditingController();
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final secondaryColor =
        isDarkMode ? AppColor.darkSecondaryColor : AppColor.secondaryColor;
    final backgroundColor = isDarkMode ? Colors.black : Colors.white;
    final messageUserBgColor =
        isDarkMode ? const Color(0xFF121212) : Colors.white;
    final messageAIBgColor =
        isDarkMode ? const Color(0xFF1E1E1E) : Colors.grey[50];

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDarkMode ? Colors.black : AppColor.secondaryColor,
        title: Text(
          'Chat with Pisey',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColor.textPrimaryColor,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() => ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  itemCount: controller.messages.length,
                  itemBuilder: (context, index) {
                    final message = controller.messages[index];
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      color: message.isUser
                          ? messageUserBgColor
                          : messageAIBgColor,
                      child: Center(
                        child: Container(
                          constraints: BoxConstraints(
                            maxWidth: 800,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 30,
                                height: 30,
                                margin: const EdgeInsets.only(right: 16),
                                decoration: BoxDecoration(
                                  color: message.isUser
                                      ? Colors.blue[700]
                                      : secondaryColor,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Icon(
                                  message.isUser
                                      ? Icons.person
                                      : Icons.auto_awesome,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              Expanded(
                                child: message.isUser
                                    ? Text(
                                        message.content,
                                        style: TextStyle(
                                          color: isDarkMode
                                              ? AppColor.darkTextPrimaryColor
                                              : AppColor.textSecondaryColor,
                                          fontSize: 16,
                                        ),
                                      )
                                    : message.isMarkdown
                                        ? MarkdownBody(
                                            data: message.content,
                                            styleSheet: MarkdownStyleSheet(
                                              p: TextStyle(
                                                color: isDarkMode
                                                    ? AppColor
                                                        .darkTextPrimaryColor
                                                    : AppColor
                                                        .textSecondaryColor,
                                                fontSize: 16,
                                              ),
                                              h1: TextStyle(
                                                color: isDarkMode
                                                    ? AppColor
                                                        .darkTextPrimaryColor
                                                    : AppColor
                                                        .textSecondaryColor,
                                                fontSize: 24,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              h2: TextStyle(
                                                color: isDarkMode
                                                    ? AppColor
                                                        .darkTextPrimaryColor
                                                    : AppColor
                                                        .textSecondaryColor,
                                                fontSize: 22,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              h3: TextStyle(
                                                color: isDarkMode
                                                    ? AppColor
                                                        .darkTextPrimaryColor
                                                    : AppColor
                                                        .textSecondaryColor,
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              code: TextStyle(
                                                backgroundColor: isDarkMode
                                                    ? const Color(0xFF1A1A1A)
                                                    : Colors.grey[200],
                                                color: isDarkMode
                                                    ? AppColor
                                                        .darkTextPrimaryColor
                                                    : AppColor
                                                        .textSecondaryColor,
                                              ),
                                              codeblockDecoration:
                                                  BoxDecoration(
                                                color: isDarkMode
                                                    ? const Color(0xFF1A1A1A)
                                                    : Colors.grey[200],
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              blockquoteDecoration:
                                                  BoxDecoration(
                                                color: isDarkMode
                                                    ? const Color(0xFF202020)
                                                    : Colors.grey[200],
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              blockquote: TextStyle(
                                                color: isDarkMode
                                                    ? AppColor
                                                        .darkTextSecondaryColor
                                                    : AppColor
                                                        .textSecondaryColor,
                                              ),
                                              tableBorder: TableBorder.all(
                                                color: isDarkMode
                                                    ? Colors.grey[800]!
                                                    : Colors.grey[300]!,
                                              ),
                                            ),
                                          )
                                        : ChimeBellText(
                                            text: message.content,
                                            duration: const Duration(
                                                milliseconds: 50),
                                            textStyle: TextStyle(
                                              color: isDarkMode
                                                  ? AppColor
                                                      .darkTextPrimaryColor
                                                  : AppColor.textSecondaryColor,
                                              fontSize: 16,
                                            ),
                                          ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                )),
          ),
          Obx(() {
            return controller.isLoading.value
                ? Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    color: messageAIBgColor,
                    child: Center(
                      child: Container(
                        constraints: const BoxConstraints(
                          maxWidth: 800,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              margin: const EdgeInsets.only(right: 16),
                              decoration: BoxDecoration(
                                color: secondaryColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Icon(
                                Icons.auto_awesome,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                            Expanded(
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        secondaryColor,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'ពិសីកំពុងគិត...',
                                    style: TextStyle(
                                      color: isDarkMode
                                          ? AppColor.darkTextPrimaryColor
                                          : AppColor.textSecondaryColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                : SizedBox.shrink();
          }),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: backgroundColor,
              boxShadow: [
                BoxShadow(
                  color: isDarkMode
                      ? Colors.black.withOpacity(0.3)
                      : Colors.black.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 3,
                  offset: const Offset(0, -1),
                ),
              ],
            ),
            child: Center(
              child: Container(
                constraints: const BoxConstraints(
                  maxWidth: 800,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: messageController,
                        maxLines: null,
                        textInputAction: TextInputAction.newline,
                        style: TextStyle(
                          color: isDarkMode
                              ? AppColor.darkTextPrimaryColor
                              : AppColor.textSecondaryColor,
                          fontSize: 16,
                        ),
                        cursorColor: secondaryColor,
                        decoration: InputDecoration(
                          hintText: 'Send a message...',
                          hintStyle: TextStyle(
                            color: isDarkMode
                                ? AppColor.darkTexttieraryColor
                                : AppColor.texttieraryColor,
                            fontSize: 16,
                          ),
                          filled: true,
                          fillColor: isDarkMode
                              ? const Color(0xFF1A1A1A)
                              : Colors.grey[50],
                          focusColor:
                              isDarkMode ? Color(0xFF2A2A2A) : Colors.grey[100],
                          hoverColor:
                              isDarkMode ? Color(0xFF222222) : Colors.grey[100],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: isDarkMode
                                  ? Colors.grey[800]!
                                  : Colors.grey[300]!,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: isDarkMode
                                  ? Colors.grey[800]!
                                  : Colors.grey[300]!,
                              width: 1.0,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: secondaryColor,
                              width: 2.0,
                            ),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: isDarkMode
                                  ? Colors.grey[900]!
                                  : Colors.grey[200]!,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        onTap: () {
                          // Optional animation when focused
                        },
                        onTapOutside: (event) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: secondaryColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: IconButton(
                        onPressed: () {
                          if (messageController.text.isNotEmpty) {
                            controller.sendMessage(messageController.text);
                            messageController.clear();
                          }
                        },
                        icon: const Icon(
                          Icons.send,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
