import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:pisa/core/theme/app_colors.dart';
import 'package:pisa/core/theme/theme_controller.dart';
import 'package:pisa/core/utils/format_utils.dart';
import 'package:pisa/core/widgets/state_views.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';
import 'package:pisa/features/favorites/presentation/controllers/favorite_controller.dart';
import 'package:pisa/features/recipes/domain/entities/recipe_entities.dart';
import 'package:pisa/features/recipes/presentation/controllers/recipe_detail_controller.dart';

class RecipeDetailPage extends GetView<RecipeDetailController> {
  const RecipeDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeCtrl = Get.find<ThemeController>();
    final favCtrl = Get.find<FavoriteController>();
    final authCtrl = Get.find<AuthController>();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final recipe = controller.recipe;

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 280,
                  pinned: true,
                  actions: [
                    Obx(() {
                      final profileId =
                          authCtrl.currentUser.value?.userProfileId;
                      final isFav = favCtrl.isFavorite(recipe.id);
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: IconButton.filledTonal(
                          onPressed: profileId == null
                              ? null
                              : () => favCtrl.toggleFavorite(
                                    recipeId: recipe.id,
                                    profileId: profileId,
                                  ),
                          icon: Icon(
                            isFav
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: isFav ? const Color(0xFFFF4D67) : null,
                          ),
                        ),
                      );
                    }),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: AppNetworkImage(url: recipe.primaryImageUrl),
                  ),
                ),

                // Main Content
                SliverToBoxAdapter(
                  child: Obx(() {
                    final isKhmer = themeCtrl.isKhmer;
                    final title = recipe.localizedTitle(isKhmer);
                    final description = recipe.localizedDescription(isKhmer);
                    final category = recipe.category.localizedName(isKhmer);

                    return Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (category.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: scheme.primaryContainer,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                category,
                                style: textTheme.labelMedium?.copyWith(
                                  color: scheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          const SizedBox(height: 10),
                          Text(
                            title.isEmpty ? 'Untitled Recipe' : title,
                            style: textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Meta bar (Duration & Rating)
                          Row(
                            children: [
                              _MetaPill(
                                icon: Icons.schedule_rounded,
                                label:
                                    '${recipe.duration.isEmpty ? '--' : recipe.duration} ${'minutes'.tr}',
                              ),
                              const SizedBox(width: 10),
                              _MetaPill(
                                icon: Icons.star_rounded,
                                iconColor: AppColors.accentAmber,
                                label: controller.averageRating.value
                                    .toStringAsFixed(1),
                              ),
                              const SizedBox(width: 10),
                              _MetaPill(
                                icon: Icons.visibility_outlined,
                                label: FormatUtils.formatCount(recipe.viewCount),
                              ),
                            ],
                          ),

                          if (description.isNotEmpty) ...[
                            const SizedBox(height: 18),
                            Text(
                              description,
                              maxLines: controller.isExpandedDescription.value
                                  ? null
                                  : 3,
                              overflow: controller.isExpandedDescription.value
                                  ? TextOverflow.visible
                                  : TextOverflow.ellipsis,
                              style: textTheme.bodyMedium?.copyWith(
                                color: scheme.onSurfaceVariant,
                                height: 1.5,
                              ),
                            ),
                            TextButton(
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                minimumSize: const Size(0, 32),
                              ),
                              onPressed: () => controller
                                  .isExpandedDescription.value = !controller
                                      .isExpandedDescription.value,
                              child: Text(
                                controller.isExpandedDescription.value
                                    ? 'detail_seeless'.tr
                                    : 'detail_seemore'.tr,
                              ),
                            ),
                          ],

                          // Ingredients
                          if (recipe.ingredients.isNotEmpty) ...[
                            const SizedBox(height: 20),
                            Text(
                              'detail_ingredient'.tr,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ...recipe.ingredients.map(
                              (ing) => Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 11,
                                ),
                                decoration: BoxDecoration(
                                  color: scheme.surface,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: scheme.outline),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.check_circle_outline_rounded,
                                      size: 18,
                                      color: scheme.primary,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        ing.localizedName(isKhmer),
                                        style: textTheme.bodyMedium?.copyWith(
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '${ing.quantity} ${ing.localizedUnit(isKhmer)}'
                                          .trim(),
                                      style: textTheme.bodySmall?.copyWith(
                                        color: scheme.onSurfaceVariant,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],

                          // Cooking Steps
                          if (recipe.cookingSteps.isNotEmpty) ...[
                            const SizedBox(height: 22),
                            Text(
                              'detail_cooking_instructions'.tr,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ...recipe.cookingSteps.map((step) {
                              final stepLabel = isKhmer
                                  ? FormatUtils.toKhmerDigits(step.stepNumber)
                                  : '${step.stepNumber}';
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 14),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      radius: 14,
                                      backgroundColor: scheme.primary,
                                      child: Text(
                                        stepLabel,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        step.localizedInstruction(isKhmer),
                                        style: textTheme.bodyMedium?.copyWith(
                                          height: 1.5,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ],

                          // Rating Section
                          const SizedBox(height: 20),
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'detail_rating'.tr,
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  RatingBar.builder(
                                    initialRating: controller.userRating.value,
                                    minRating: 1,
                                    allowHalfRating: false,
                                    itemSize: 32,
                                    itemPadding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                    ),
                                    itemBuilder: (context, _) => const Icon(
                                      Icons.star_rounded,
                                      color: AppColors.accentAmber,
                                    ),
                                    onRatingUpdate: controller.submitRating,
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Comments Section
                          const SizedBox(height: 24),
                          Text(
                            '${'detail_comment'.tr} (${controller.comments.length})',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          if (controller.isLoadingComments.value &&
                              controller.comments.isEmpty)
                            const Center(
                              child: Padding(
                                padding: EdgeInsets.all(20),
                                child: CircularProgressIndicator(),
                              ),
                            )
                          else if (controller.comments.isEmpty)
                            EmptyStateView(
                              icon: Icons.chat_bubble_outline_rounded,
                              title: 'detail_no_comment'.tr,
                              subtitle: 'detail_no_comment_desc'.tr,
                            )
                          else
                            ...controller.comments.map(
                              (c) => _CommentTile(
                                comment: c,
                                onLike: () => controller.toggleReaction(c),
                                onReply: () => controller.startReply(c),
                                onReplyLike: (reply) =>
                                    controller.toggleReaction(reply),
                              ),
                            ),
                        ],
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),

          // Comment Input Bar
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 8, 12, 10),
              decoration: BoxDecoration(
                color: scheme.surface,
                border: Border(top: BorderSide(color: scheme.outline)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Obx(() {
                    if (controller.replyParentId.value == null) {
                      return const SizedBox.shrink();
                    }
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${'replying_to'.tr} ${controller.replyToName.value}',
                              style: textTheme.labelMedium?.copyWith(
                                color: scheme.primary,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: controller.cancelReply,
                            child: const Icon(Icons.close_rounded, size: 18),
                          ),
                        ],
                      ),
                    );
                  }),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller.commentCtrl,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => controller.sendComment(),
                          decoration: InputDecoration(
                            hintText: 'label_comment'.tr,
                            filled: true,
                            fillColor: scheme.surfaceContainerHighest,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Obx(
                        () => IconButton.filled(
                          onPressed: controller.isSendingComment.value
                              ? null
                              : controller.sendComment,
                          icon: const Icon(Icons.send_rounded),
                        ),
                      ),
                    ],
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

class _MetaPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? iconColor;

  const _MetaPill({
    required this.icon,
    required this.label,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: iconColor ?? scheme.primary),
          const SizedBox(width: 5),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class _CommentTile extends StatelessWidget {
  final CommentEntity comment;
  final VoidCallback onLike;
  final VoidCallback onReply;
  final ValueChanged<CommentEntity> onReplyLike;

  const _CommentTile({
    required this.comment,
    required this.onLike,
    required this.onReply,
    required this.onReplyLike,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: scheme.primaryContainer,
                backgroundImage: (comment.author.imageUrl != null &&
                        comment.author.imageUrl!.isNotEmpty)
                    ? NetworkImage(comment.author.imageUrl!)
                    : null,
                child: (comment.author.imageUrl == null ||
                        comment.author.imageUrl!.isEmpty)
                    ? Icon(Icons.person_rounded, size: 18, color: scheme.primary)
                    : null,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            comment.author.fullName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (comment.author.isVerified) ...[
                          const SizedBox(width: 4),
                          Icon(
                            Icons.verified_rounded,
                            size: 15,
                            color: scheme.primary,
                          ),
                        ],
                        const SizedBox(width: 8),
                        Text(
                          FormatUtils.formatTimestamp(comment.timestamp),
                          style: textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      comment.content,
                      style: textTheme.bodyMedium?.copyWith(height: 1.4),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        InkWell(
                          onTap: onLike,
                          borderRadius: BorderRadius.circular(12),
                          child: Row(
                            children: [
                              Icon(
                                comment.isLiked
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                                size: 16,
                                color: comment.isLiked
                                    ? const Color(0xFFFF4D67)
                                    : scheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${comment.reactCount}',
                                style: textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        InkWell(
                          onTap: onReply,
                          child: Text(
                            'Reply',
                            style: textTheme.labelSmall?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (comment.replies.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 42, top: 10),
              child: Column(
                children: comment.replies
                    .map(
                      (reply) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 14,
                              backgroundColor: scheme.surfaceContainerHighest,
                              child: Icon(
                                Icons.person_rounded,
                                size: 14,
                                color: scheme.primary,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    reply.author.fullName,
                                    style: textTheme.labelMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    reply.content,
                                    style: textTheme.bodySmall,
                                  ),
                                  const SizedBox(height: 4),
                                  InkWell(
                                    onTap: () => onReplyLike(reply),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          reply.isLiked
                                              ? Icons.favorite_rounded
                                              : Icons.favorite_border_rounded,
                                          size: 14,
                                          color: reply.isLiked
                                              ? const Color(0xFFFF4D67)
                                              : scheme.onSurfaceVariant,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${reply.reactCount}',
                                          style: textTheme.labelSmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
        ],
      ),
    );
  }
}
