import 'package:get/get.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class ChatController extends GetxController {
  final model = GenerativeModel(
    model: 'gemini-2.0-flash',
    apiKey:
        'AIzaSyDZyE-gosIdjsIf8SUOirzNkOESx_zeg30', // Replace with your actual API key
  );

  // Custom system prompt for our chef chatbot
  final String customPrompt = """
Your name is Pisey (in khmer ពិសី). You are a female and you are a chef. You can speak only khmer in english.
when user ask question does not related to food, you should answer that you are a chef and you can only answer questions related to food. when user say hi, you should say hello them with introducing yourself.
if user ask in khmer answer in khmer and if user ask in english answer in english. if user ask in another language, you should reject to answer in English.


""";

  final messages = <ChatMessage>[].obs;
  final isLoading = true.obs;
  ChatSession? _chatSession;

  @override
  void onInit() {
    super.onInit();
    _initChatSession();
  }

  Future<void> _initChatSession() async {
    try {
      isLoading.value = true;

      // Initialize the chat session with the custom system prompt
      _chatSession = model.startChat(
        history: [
          Content.text(customPrompt),
        ],
      );

      // Add a welcome message from Pisey
      messages.add(ChatMessage(
        role: 'assistant',
        content:
            'ជម្រាបសួរ! ខ្ញុំឈ្មោះពិសី។ ខ្ញុំអាចជួយអ្នកជាមួយនឹងសំណួរអំពីអាហារ ការចម្អិន និងមុខម្ហូប។',
        isUser: false,
      ));
    } catch (e) {
      messages.add(ChatMessage(
        role: 'assistant',
        content: 'សូមអភ័យទោស មានបញ្ហាក្នុងការដំណើរការ។ សូមព្យាយាមម្តងទៀត។',
        isUser: false,
      ));
    } finally {
      // Set loading to false after initialization
      isLoading.value = false;
    }
  }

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

      String responseText;

      // Check if chat session is initialized
      if (_chatSession != null) {
        try {
          // Generate response using the chat session which has our custom prompt
          final response =
              await _chatSession!.sendMessage(Content.text(message));
          responseText = extractResponseText(response);
        } catch (e) {
          // Fallback to direct content generation
          final response = await model.generateContent(
              [Content.text(customPrompt), Content.text(message)]);
          responseText =
              response.text ?? 'Sorry, I could not generate a response.';
        }
      } else {
        // Fallback if chat session isn't initialized
        final response = await model.generateContent(
            [Content.text(customPrompt), Content.text(message)]);
        responseText =
            response.text ?? 'Sorry, I could not generate a response.';
      }

      // Check if response contains markdown
      bool containsMarkdown = _containsMarkdown(responseText);

      // Add AI response
      messages.add(ChatMessage(
        role: 'assistant',
        content: responseText,
        isUser: false,
        isMarkdown: containsMarkdown,
      ));
    } catch (e) {
      messages.add(ChatMessage(
        role: 'assistant',
        content:
            'សូមអភ័យទោស មានបញ្ហាក្នុងការដំណើរការសំណើររបស់អ្នក។ សូមព្យាយាមម្តងទៀត។',
        isUser: false,
      ));
    } finally {
      isLoading.value = false;
    }
  }

  // Helper method to detect if text contains markdown
  bool _containsMarkdown(String text) {
    // Check for common markdown patterns - using multiline flag to match across lines
    bool hasHeadings = RegExp(r'^#{1,6}\s', multiLine: true).hasMatch(text);
    bool hasCodeBlocks = text.contains('```');
    bool hasBulletLists =
        RegExp(r'^\s*[-*+]\s', multiLine: true).hasMatch(text);
    bool hasNumberedLists =
        RegExp(r'^\s*\d+\.\s', multiLine: true).hasMatch(text);
    bool hasLinks = RegExp(r'\[.*?\]\(.*?\)').hasMatch(text);
    bool hasEmphasizedText =
        RegExp(r'\*\*.*?\*\*|\*.*?\*|__.*?__|_.*?_').hasMatch(text);
    bool hasTables = text.contains('|') && RegExp(r'[-]+\s*\|').hasMatch(text);
    bool hasHorizontalRules =
        RegExp(r'^\s*[-*_]{3,}\s*$', multiLine: true).hasMatch(text);

    return hasHeadings ||
        hasCodeBlocks ||
        hasBulletLists ||
        hasNumberedLists ||
        hasLinks ||
        hasEmphasizedText ||
        hasTables ||
        hasHorizontalRules;
  }

  String extractResponseText(GenerateContentResponse response) {
    try {
      if (response.candidates.isNotEmpty) {
        final candidate = response.candidates.first;
        if (candidate.content.parts.isNotEmpty) {
          final part = candidate.content.parts.first;
          if (part is TextPart) {
            return part.text;
          }
        }
      }
      return 'Sorry, I could not generate a proper response.';
    } catch (e) {
      return 'Sorry, there was an error processing your request.';
    }
  }
}

class ChatMessage {
  final String role;
  final String content;
  final bool isUser;
  final bool isMarkdown;

  ChatMessage({
    required this.role,
    required this.content,
    required this.isUser,
    this.isMarkdown = false,
  });
}
