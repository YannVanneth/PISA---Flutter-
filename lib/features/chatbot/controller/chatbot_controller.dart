import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

import '../model/chat_message_model.dart';

class ChatbotController extends GetxController {
  final String apiKey = 'AIzaSyDZyE-gosIdjsIf8SUOirzNkOESx_zeg30';

  final TextEditingController messageController = TextEditingController();

  final ScrollController scrollController = ScrollController();

  final RxList<ChatMessage> messages = <ChatMessage>[].obs;
  final RxBool isTyping = false.obs;

  late GenerativeModel model;
  late ChatSession? chatSession;

  final index = 0.obs;
  final isChatStarted = false.obs;

  @override
  void onInit() {
    super.onInit();

    model = GenerativeModel(model: 'gemini-2.0-flash', apiKey: apiKey);

    _startNewChatSession();

    messages.add(ChatMessage(
      text: "Hello! I'm PISA AI assistant. How can I help you today?",
      isUser: false,
      timestamp: DateTime.now(),
    ));
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose();
    super.onClose();
  }

  void _startNewChatSession() {
    chatSession = model.startChat();
  }

  void sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    messageController.clear();

    messages.add(ChatMessage(
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    ));

    isTyping.value = true;

    _scrollToBottom();

    try {
      final response = await chatSession!.sendMessage(Content.text(text));
      final responseText =
          response.text ?? "Sorry, I couldn't generate a response.";

      messages.add(ChatMessage(
        text: responseText,
        isUser: false,
        timestamp: DateTime.now(),
      ));
    } catch (e) {
      messages.add(ChatMessage(
        text: "Sorry, I encountered an error: ${e.toString()}",
        isUser: false,
        timestamp: DateTime.now(),
      ));
    } finally {
      isTyping.value = false;

      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void clearConversation() {
    messages.clear();

    messages.add(ChatMessage(
      text: "Hello! I'm PISA AI assistant. How can I help you today?",
      isUser: false,
      timestamp: DateTime.now(),
    ));

    isChatStarted.value = false;

    _startNewChatSession();
  }
}
