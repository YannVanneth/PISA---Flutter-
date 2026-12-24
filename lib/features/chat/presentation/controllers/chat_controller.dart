import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:pisa/core/config/app_env.dart';
import 'package:pisa/features/chat/domain/entities/chat_message_entity.dart';

class ChatController extends GetxController {
  final TextEditingController inputController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  final RxList<ChatMessageEntity> messages = <ChatMessageEntity>[].obs;
  final RxBool isLoading = false.obs;

  GenerativeModel? _model;

  @override
  void onInit() {
    super.onInit();
    final apiKey = AppEnv.geminiApiKey;
    if (apiKey.isNotEmpty) {
      _model = GenerativeModel(
        model: 'gemini-2.0-flash',
        apiKey: apiKey,
        systemInstruction: Content.system(
          'You are PISA AI Chef, a helpful culinary assistant specializing in Khmer and international home cooking. Keep answers clear, friendly, and practical.',
        ),
      );
    }
  }

  @override
  void onClose() {
    inputController.dispose();
    scrollController.dispose();
    super.onClose();
  }

  Future<void> sendMessage([String? preset]) async {
    final text = (preset ?? inputController.text).trim();
    if (text.isEmpty || isLoading.value) return;

    inputController.clear();
    messages.add(ChatMessageEntity(content: text, isUser: true));
    _scrollToBottom();

    if (_model == null) {
      messages.add(
        ChatMessageEntity(
          content:
              'Gemini API key is not configured yet. Add GEMINI_API_KEY to your .env file to enable AI Chef.',
          isUser: false,
        ),
      );
      _scrollToBottom();
      return;
    }

    isLoading.value = true;
    try {
      final response = await _model!.generateContent([Content.text(text)]);
      messages.add(
        ChatMessageEntity(
          content:
              response.text ?? 'Sorry, I could not generate a response right now.',
          isUser: false,
        ),
      );
    } catch (_) {
      messages.add(
        ChatMessageEntity(
          content:
              'Sorry, something went wrong while contacting AI Chef. Please try again.',
          isUser: false,
        ),
      );
    } finally {
      isLoading.value = false;
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }
}
