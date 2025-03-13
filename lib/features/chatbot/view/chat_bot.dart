// // main.dart
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'app/routes/app_pages.dart';
//
// void main() {
//   runApp(
//     GetMaterialApp(
//       title: "Gemini AI Chat",
//       initialRoute: AppPages.INITIAL,
//       getPages: AppPages.routes,
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         brightness: Brightness.light,
//       ),
//       darkTheme: ThemeData(
//         primarySwatch: Colors.blue,
//         brightness: Brightness.dark,
//       ),
//       themeMode: ThemeMode.system,
//       debugShowCheckedModeBanner: false,
//     ),
//   );
// }
//
// // app/routes/app_pages.dart
// import 'package:get/get.dart';
// import '../modules/chat/bindings/chat_binding.dart';
// import '../modules/chat/views/chat_view.dart';
//
// part 'app_routes.dart';
//
// class AppPages {
//   AppPages._();
//
//   static const INITIAL = Routes.CHAT;
//
//   static final routes = [
//     GetPage(
//       name: _Paths.CHAT,
//       page: () => const ChatView(),
//       binding: ChatBinding(),
//     ),
//   ];
// }
//
// // app/routes/app_routes.dart
// part of 'app_pages.dart';
//
// abstract class Routes {
//   Routes._();
//   static const CHAT = _Paths.CHAT;
// }
//
// abstract class _Paths {
//   _Paths._();
//   static const CHAT = '/chat';
// }
//
// // app/modules/chat/controllers/chat_controller.dart
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_generative_ai/google_generative_ai.dart';
// import '../models/chat_message.dart';
//
// class ChatController extends GetxController {
//   // API Key
//   final String apiKey = 'AIzaSyDZyE-gosIdjsIf8SUOirzNkOESx_zeg30';
//
//   // Text controller for the message input
//   final TextEditingController messageController = TextEditingController();
//
//   // Scroll controller for chat list
//   final ScrollController scrollController = ScrollController();
//
//   // Observable variables
//   final RxList<ChatMessage> messages = <ChatMessage>[].obs;
//   final RxBool isTyping = false.obs;
//
//   // Gemini model and chat session
//   late GenerativeModel model;
//   ChatSession? chatSession;
//
//   @override
//   void onInit() {
//     super.onInit();
//     // Initialize the Gemini model
//     model = GenerativeModel(
//       model: 'gemini-2.0-flash',
//       apiKey: apiKey,
//     );
//
//     // Start a new chat session
//     _startNewChatSession();
//
//     // Add initial welcome message
//     messages.add(ChatMessage(
//       text: "Hello! I'm Gemini AI assistant. How can I help you today?",
//       isUser: false,
//       timestamp: DateTime.now(),
//     ));
//   }
//
//   @override
//   void onClose() {
//     messageController.dispose();
//     scrollController.dispose();
//     super.onClose();
//   }
//
//   void _startNewChatSession() {
//     chatSession = model.startChat();
//   }
//
//   void sendMessage(String text) async {
//     if (text.trim().isEmpty) return;
//
//     // Clear the text input
//     messageController.clear();
//
//     // Add user message to the list
//     messages.add(ChatMessage(
//       text: text,
//       isUser: true,
//       timestamp: DateTime.now(),
//     ));
//
//     // Set typing indicator
//     isTyping.value = true;
//
//     // Scroll to bottom
//     _scrollToBottom();
//
//     try {
//       // Send message to Gemini API
//       final response = await chatSession!.sendMessage(Content.text(text));
//       final responseText = response.text ?? "Sorry, I couldn't generate a response.";
//
//       // Add AI response to the list
//       messages.add(ChatMessage(
//         text: responseText,
//         isUser: false,
//         timestamp: DateTime.now(),
//       ));
//     } catch (e) {
//       // Handle API error
//       messages.add(ChatMessage(
//         text: "Sorry, I encountered an error: ${e.toString()}",
//         isUser: false,
//         timestamp: DateTime.now(),
//       ));
//     } finally {
//       // Hide typing indicator
//       isTyping.value = false;
//
//       // Scroll to bottom again after new message
//       _scrollToBottom();
//     }
//   }
//
//   void _scrollToBottom() {
//     // Wait for the list to update, then scroll
//     Future.delayed(const Duration(milliseconds: 100), () {
//       if (scrollController.hasClients) {
//         scrollController.animateTo(
//           scrollController.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }
//
//   void clearConversation() {
//     // Clear messages
//     messages.clear();
//
//     // Add welcome message again
//     messages.add(ChatMessage(
//       text: "Hello! I'm Gemini AI assistant. How can I help you today?",
//       isUser: false,
//       timestamp: DateTime.now(),
//     ));
//
//     // Start a new chat session
//     _startNewChatSession();
//   }
// }
//
// // app/modules/chat/models/chat_message.dart
// class ChatMessage {
//   final String text;
//   final bool isUser;
//   final DateTime timestamp;
//
//   ChatMessage({
//     required this.text,
//     required this.isUser,
//     required this.timestamp,
//   });
// }
//
// // app/modules/chat/bindings/chat_binding.dart
// import 'package:get/get.dart';
// import '../controllers/chat_controller.dart';
//
// class ChatBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut<ChatController>(
//           () => ChatController(),
//     );
//   }
// }
//
// // app/modules/chat/views/chat_view.dart
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controllers/chat_controller.dart';
// import '../widgets/message_bubble.dart';
//
// class ChatView extends GetView<ChatController> {
//   const ChatView({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Gemini AI Chat'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: controller.clearConversation,
//           ),
//           PopupMenuButton(
//             itemBuilder: (context) => [
//               PopupMenuItem(
//                 value: 'clear',
//                 child: const Text('Clear Conversation'),
//                 onTap: controller.clearConversation,
//               ),
//               const PopupMenuItem(
//                 value: 'settings',
//                 child: Text('Settings'),
//               ),
//             ],
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Chat messages list
//           Expanded(
//             child: Obx(() => ListView.builder(
//               controller: controller.scrollController,
//               padding: const EdgeInsets.all(8.0),
//               itemCount: controller.messages.length,
//               itemBuilder: (_, int index) => MessageBubble(
//                 message: controller.messages[index],
//               ),
//             )),
//           ),
//
//           // Typing indicator
//           Obx(() => controller.isTyping.value
//               ? const Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             child: Row(
//               children: [
//                 SizedBox(
//                   width: 20,
//                   height: 20,
//                   child: CircularProgressIndicator(strokeWidth: 2),
//                 ),
//                 SizedBox(width: 12),
//                 Text('Gemini is thinking...'),
//               ],
//             ),
//           )
//               : const SizedBox.shrink()
//           ),
//
//           const Divider(height: 1),
//
//           // Message composer
//           _buildMessageComposer(),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildMessageComposer() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8.0),
//       child: Row(
//         children: [
//           IconButton(
//             icon: const Icon(Icons.attach_file),
//             onPressed: () {
//               Get.snackbar(
//                 'Feature not available',
//                 'File attachments are not supported yet',
//                 snackPosition: SnackPosition.BOTTOM,
//               );
//             },
//           ),
//           Expanded(
//             child: TextField(
//               controller: controller.messageController,
//               decoration: const InputDecoration(
//                 hintText: 'Ask Gemini something...',
//                 border: InputBorder.none,
//                 contentPadding: EdgeInsets.all(16),
//               ),
//               onSubmitted: (text) => controller.sendMessage(text),
//               maxLines: null,
//               textInputAction: TextInputAction.send,
//               keyboardType: TextInputType.multiline,
//             ),
//           ),
//           IconButton(
//             icon: const Icon(Icons.send),
//             onPressed: () => controller.sendMessage(controller.messageController.text),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // app/modules/chat/widgets/message_bubble.dart
// import 'package:flutter/material.dart';
// import '../models/chat_message.dart';
//
// class MessageBubble extends StatelessWidget {
//   final ChatMessage message;
//
//   const MessageBubble({
//     Key? key,
//     required this.message,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
//
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (!message.isUser)
//             Padding(
//               padding: const EdgeInsets.only(right: 8.0),
//               child: CircleAvatar(
//                 backgroundColor: Theme.of(context).primaryColor,
//                 child: const Icon(Icons.smart_toy, color: Colors.white),
//               ),
//             ),
//           if (message.isUser) const Spacer(),
//           Flexible(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: message.isUser
//                     ? Theme.of(context).primaryColor
//                     : isDarkMode ? Colors.grey[800] : Colors.grey[200],
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     message.text,
//                     style: TextStyle(
//                       color: message.isUser ? Colors.white : null,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     _formatTime(message.timestamp),
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: message.isUser
//                           ? Colors.white.withOpacity(0.7)
//                           : Colors.grey[600],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           if (message.isUser)
//             Padding(
//               padding: const EdgeInsets.only(left: 8.0),
//               child: CircleAvatar(
//                 backgroundColor: Colors.grey[400],
//                 child: const Icon(Icons.person, color: Colors.white),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
//
//   String _formatTime(DateTime timestamp) {
//     return '${timestamp.hour}:${timestamp.minute.toString().padLeft(2, '0')}';
//   }
// }
