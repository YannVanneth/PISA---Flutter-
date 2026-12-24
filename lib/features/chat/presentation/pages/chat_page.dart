import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/theme/app_colors.dart';
import 'package:pisa/features/chat/presentation/controllers/chat_controller.dart';

class _PromptSuggestion {
  final IconData icon;
  final String text;

  const _PromptSuggestion(this.icon, this.text);
}

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  static const _quickPrompts = [
    _PromptSuggestion(
      Icons.ramen_dining_rounded,
      'How do I make authentic Fish Amok?',
    ),
    _PromptSuggestion(
      Icons.bolt_rounded,
      'Quick 15-minute Khmer dinner ideas',
    ),
    _PromptSuggestion(
      Icons.eco_rounded,
      'Best substitute for lemongrass in soup?',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.isRegistered<ChatController>()
        ? Get.find<ChatController>()
        : Get.put(ChatController());
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                size: 18,
                color: AppColors.accentAmber,
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'chat_title'.tr,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Powered by Gemini',
                  style: textTheme.labelSmall?.copyWith(
                    color: AppColors.accentAmber,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Obx(() {
            if (ctrl.messages.isEmpty) return const SizedBox.shrink();
            return IconButton(
              onPressed: ctrl.messages.clear,
              icon: const Icon(Icons.delete_sweep_outlined),
              tooltip: 'Clear chat',
            );
          }),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (ctrl.messages.isEmpty) {
                return Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.restaurant_rounded,
                            size: 40,
                            color: AppColors.accentAmber,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          'chat_welcome'.tr,
                          textAlign: TextAlign.center,
                          style: textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'chat_subtitle'.tr,
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 24),
                        ..._quickPrompts.map(
                          (prompt) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Material(
                              color: scheme.surface,
                              borderRadius: BorderRadius.circular(16),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(16),
                                onTap: () => ctrl.sendMessage(prompt.text),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: scheme.outline),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        prompt.icon,
                                        size: 20,
                                        color: AppColors.accentAmber,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          prompt.text,
                                          style: textTheme.bodyMedium?.copyWith(
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      Icon(
                                        Icons.arrow_forward_ios_rounded,
                                        size: 14,
                                        color: scheme.onSurfaceVariant,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return ListView.builder(
                controller: ctrl.scrollController,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                itemCount: ctrl.messages.length + (ctrl.isLoading.value ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index >= ctrl.messages.length) {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.only(top: 6),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.surface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: scheme.outline),
                        ),
                        child: const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.accentAmber,
                          ),
                        ),
                      ),
                    );
                  }

                  final msg = ctrl.messages[index];
                  return Align(
                    alignment: msg.isUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.78,
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: msg.isUser
                            ? (isDark
                                ? AppColors.accentGold
                                : AppColors.primary)
                            : scheme.surface,
                        border: msg.isUser
                            ? null
                            : Border.all(color: scheme.outline),
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(18),
                          topRight: const Radius.circular(18),
                          bottomLeft: Radius.circular(msg.isUser ? 18 : 4),
                          bottomRight: Radius.circular(msg.isUser ? 4 : 18),
                        ),
                      ),
                      child: Text(
                        msg.content,
                        style: textTheme.bodyMedium?.copyWith(
                          color: msg.isUser
                              ? (isDark
                                  ? const Color(0xFF09090B)
                                  : Colors.white)
                              : scheme.onSurface,
                          height: 1.45,
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          // Floating-dock-safe composer bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 94),
            child: Container(
              padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: scheme.outline),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: ctrl.inputController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => ctrl.sendMessage(),
                      decoration: InputDecoration(
                        hintText: 'chat_hint'.tr,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 10,
                        ),
                      ),
                    ),
                  ),
                  Obx(
                    () => IconButton.filled(
                      onPressed: ctrl.isLoading.value ? null : ctrl.sendMessage,
                      icon: const Icon(Icons.arrow_upward_rounded, size: 20),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
