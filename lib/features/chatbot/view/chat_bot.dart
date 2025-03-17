import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pretty_animated_text/pretty_animated_text.dart';

import '../../../widgets/main_button.dart';
import '../controller/chatbot_controller.dart';
import '../widget/message_bubble.dart';

class ChatView extends GetView<ChatbotController> {
  const ChatView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetX(
      init: controller,
      builder: (_) => Scaffold(
        appBar: AppBar(
          // leading: Container(),
          title: const Text('PISA AI Chat'),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: controller.clearConversation,
            ),
            PopupMenuButton(
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'clear',
                  onTap: controller.clearConversation,
                  child: const Text('Clear Conversation'),
                ),
                const PopupMenuItem(
                  value: 'settings',
                  child: Text('Settings'),
                ),
              ],
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                  controller: controller.scrollController,
                  itemCount: controller.messages.length,
                  reverse: controller.isChatStarted.value ? false : true,
                  itemBuilder: (_, int index) {
                    if (!controller.isChatStarted.value) {
                      return Container(
                        height: Get.height * 0.80,
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          spacing: 10,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            OffsetText(
                              text: 'Welcome to PISA AI Chat',
                              duration: const Duration(seconds: 1),
                              type: AnimationType.word,
                              slideType: SlideAnimationType.leftRight,
                              textStyle: GoogleFonts.poppins(
                                fontSize: 48,
                                color: AppColor.secondaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(
                              width: Get.width * 0.3,
                              height: Get.height * 0.05,
                              child: MainButton(
                                text: "Get Started",
                                onPressed: () => controller.isChatStarted(true),
                              ),
                            )
                          ],
                        ),
                      );
                    } else {
                      // return Chat(
                      //   messages: [],
                      //   onSendPressed: (value) {},
                      //   user: types.User(id: 'asasdsad'),
                      // );

                      return MessageBubble(
                        index: index,
                        message: controller.messages[index],
                      );
                    }
                  }),
            ),
            if (!controller.isChatStarted.value)
              Obx(() => controller.isTyping.value
                  ? const Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          SizedBox(width: 12),
                          Text('PISA is thinking...'),
                        ],
                      ),
                    )
                  : const SizedBox.shrink()),
            const Divider(height: 1),
            if (controller.isChatStarted.value) _buildMessageComposer(),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageComposer() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller.messageController,
              decoration: const InputDecoration(
                hintText: 'Ask PISA something...',
                border: InputBorder.none,
                contentPadding: EdgeInsets.all(16),
              ),
              onSubmitted: (text) => controller.sendMessage(text),
              maxLines: null,
              textInputAction: TextInputAction.send,
              keyboardType: TextInputType.multiline,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: () =>
                controller.sendMessage(controller.messageController.text),
          ),
        ],
      ),
    );
  }
}
