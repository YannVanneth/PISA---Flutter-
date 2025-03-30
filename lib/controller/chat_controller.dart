import 'package:get/get.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class ChatController extends GetxController {
  final model = GenerativeModel(
    model: 'gemini-1.5-flash',
    apiKey: 'AIzaSyDZyE-gosIdjsIf8SUOirzNkOESx_zeg30', // Replace with your actual API key
  );
  
  final messages = <ChatMessage>[].obs;
  final isLoading = false.obs;
  
  Future<void> sendMessage(String message) async {
    if (message.trim().isEmpty) return;
    
    // Add user message
    messages.add(ChatMessage(
      role: 'user',
      content: message,
      isUser: true,
    ));
    
    try {
      isLoading.value = true;
      
      // Generate response from Gemini
      final response = await model.generateContent([Content.text(message)]);
      final responseText = response.text ?? 'Sorry, I could not generate a response.';
      
      // Add AI response
      messages.add(ChatMessage(
        role: 'assistant',
        content: responseText,
        isUser: false,
      ));
    } catch (e) {
      messages.add(ChatMessage(
        role: 'assistant',
        content: 'Sorry, there was an error processing your request.',
        isUser: false,
      ));
    } finally {
      isLoading.value = false;
    }
  }
}

class ChatMessage {
  final String role;
  final String content;
  final bool isUser;
  
  ChatMessage({
    required this.role,
    required this.content,
    required this.isUser,
  });
} 