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

class RecipeDetailPage extends StatefulWidget {
  final int initialTab;

  const RecipeDetailPage({super.key, this.initialTab = 0});

  @override
  State<RecipeDetailPage> createState() => _RecipeDetailPageState();
}

class _RecipeDetailPageState extends State<RecipeDetailPage> {
  late int _activeTab; // 0 = Ingredients, 1 = Steps, 2 = Reviews
  final Set<int> _checkedIngredientIds = {};

  @override
  void initState() {
    super.initState();
    _activeTab = widget.initialTab;
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RecipeDetailController>();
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
                  expandedHeight: 270,
                  pinned: true,
                  backgroundColor: scheme.surface,
                  leading: Padding(
                    padding: const EdgeInsets.all(8),
                    child: CircleAvatar(
                      backgroundColor: Colors.black.withValues(alpha: 0.45),
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                        onPressed: () => Get.back(),
                      ),
                    ),
                  ),
                  actions: [
                    Obx(() {
                      final profileId =
                          authCtrl.currentUser.value?.userProfileId;
                      final isFav = favCtrl.isFavorite(recipe.id);
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: CircleAvatar(
                          backgroundColor: Colors.white.withValues(alpha: 0.94),
                          child: IconButton(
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
                              color: isFav
                                  ? AppColors.accentCoral
                                  : const Color(0xFF4B5563),
                              size: 20,
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        AppNetworkImage(url: recipe.primaryImageUrl),
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.black.withValues(alpha: 0.35),
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.45),
                                ],
                                stops: const [0.0, 0.5, 1.0],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Main Content Sheet
                SliverToBoxAdapter(
                  child: Obx(() {
                    final isKhmer = themeCtrl.isKhmer;
                    final title = recipe.localizedTitle(isKhmer);
                    final description = recipe.localizedDescription(isKhmer);
                    final category = recipe.category.localizedName(isKhmer);

                    return Container(
                      transform: Matrix4.translationValues(0, -18, 0),
                      decoration: BoxDecoration(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(28),
                        ),
                      ),
                      padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (category.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 11,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: scheme.primaryContainer,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                category.toUpperCase(),
                                style: textTheme.labelSmall?.copyWith(
                                  color: scheme.primary,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.7,
                                ),
                              ),
                            ),
                          const SizedBox(height: 10),
                          Text(
                            title.isEmpty ? 'Untitled Recipe' : title,
                            style: textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 16),

                          // 3-Column Quick Stats Strip
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            decoration: BoxDecoration(
                              color: scheme.surface,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: scheme.outline),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: _StatColumn(
                                    icon: Icons.schedule_rounded,
                                    iconColor: scheme.primary,
                                    value:
                                        '${recipe.duration.isEmpty ? '--' : recipe.duration} ${'minutes'.tr}',
                                    label: 'duration'.tr,
                                  ),
                                ),
                                Container(
                                  width: 1,
                                  height: 34,
                                  color: scheme.outline,
                                ),
                                Expanded(
                                  child: _StatColumn(
                                    icon: Icons.star_rounded,
                                    iconColor: AppColors.accentAmber,
                                    value: controller.averageRating.value
                                        .toStringAsFixed(1),
                                    label: 'rating'.tr,
                                  ),
                                ),
                                Container(
                                  width: 1,
                                  height: 34,
                                  color: scheme.outline,
                                ),
                                Expanded(
                                  child: _StatColumn(
                                    icon: Icons.visibility_outlined,
                                    iconColor: scheme.primary,
                                    value: FormatUtils.formatCount(
                                      recipe.viewCount,
                                    ),
                                    label: 'Views',
                                  ),
                                ),
                              ],
                            ),
                          ),

                          if (description.isNotEmpty) ...[
                            const SizedBox(height: 16),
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
                          ],

                          const SizedBox(height: 18),

                          // Segmented Pill Tab Bar (Ingredients | Steps | Reviews)
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: scheme.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                _TabPill(
                                  label:
                                      '${'detail_ingredient'.tr} (${recipe.ingredients.length})',
                                  selected: _activeTab == 0,
                                  onTap: () => setState(() => _activeTab = 0),
                                ),
                                _TabPill(
                                  label:
                                      '${'detail_cooking_instructions'.tr} (${recipe.cookingSteps.length})',
                                  selected: _activeTab == 1,
                                  onTap: () => setState(() => _activeTab = 1),
                                ),
                                _TabPill(
                                  label:
                                      '${'detail_comment'.tr} (${controller.comments.length})',
                                  selected: _activeTab == 2,
                                  onTap: () => setState(() => _activeTab = 2),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          if (_activeTab == 0)
                            _buildIngredientsSection(
                              context,
                              recipe,
                              isKhmer,
                            )
                          else if (_activeTab == 1)
                            _buildStepsSection(context, recipe, isKhmer)
                          else
                            _buildReviewsSection(context, controller),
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
              padding: const EdgeInsets.fromLTRB(16, 10, 12, 12),
              decoration: BoxDecoration(
                color: scheme.surface,
                border: Border(top: BorderSide(color: scheme.outline)),
              ),
              child: Row(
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
                          vertical: 11,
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
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientsSection(
    BuildContext context,
    RecipeEntity recipe,
    bool isKhmer,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final total = recipe.ingredients.length;
    final ready = _checkedIngredientIds.length;

    if (total == 0) {
      return const EmptyStateView(
        icon: Icons.kitchen_outlined,
        title: 'No ingredients listed',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Prep Progress Bar
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Tap items to check off while cooking',
              style: textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            Text(
              '$ready / $total ready',
              style: textTheme.labelSmall?.copyWith(
                color: scheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: total == 0 ? 0 : ready / total,
            minHeight: 6,
            backgroundColor: scheme.surfaceContainerHighest,
            valueColor: AlwaysStoppedAnimation(scheme.primary),
          ),
        ),
        const SizedBox(height: 14),
        ...recipe.ingredients.map((ing) {
          final checked = _checkedIngredientIds.contains(ing.id);
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: checked
                  ? scheme.primaryContainer.withValues(alpha: 0.5)
                  : scheme.surface,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => setState(() {
                  if (checked) {
                    _checkedIngredientIds.remove(ing.id);
                  } else {
                    _checkedIngredientIds.add(ing.id);
                  }
                }),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: checked ? scheme.primary : scheme.outline,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        checked
                            ? Icons.check_circle_rounded
                            : Icons.radio_button_unchecked_rounded,
                        size: 20,
                        color:
                            checked ? scheme.primary : scheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          ing.localizedName(isKhmer),
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            decoration:
                                checked ? TextDecoration.lineThrough : null,
                            color: checked ? scheme.onSurfaceVariant : null,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${ing.quantity} ${ing.localizedUnit(isKhmer)}'.trim(),
                          style: textTheme.labelSmall?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildStepsSection(
    BuildContext context,
    RecipeEntity recipe,
    bool isKhmer,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    if (recipe.cookingSteps.isEmpty) {
      return const EmptyStateView(
        icon: Icons.menu_book_outlined,
        title: 'No cooking steps listed',
      );
    }

    return Column(
      children: recipe.cookingSteps.map((step) {
        final stepLabel = isKhmer
            ? FormatUtils.toKhmerDigits(step.stepNumber)
            : '${step.stepNumber}';
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.outline),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: scheme.primary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  stepLabel,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  step.localizedInstruction(isKhmer),
                  style: textTheme.bodyMedium?.copyWith(height: 1.55),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildReviewsSection(
    BuildContext context,
    RecipeDetailController controller,
  ) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
                  itemPadding: const EdgeInsets.symmetric(horizontal: 4),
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
        const SizedBox(height: 14),
        if (controller.comments.isEmpty)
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
            ),
          ),
      ],
    );
  }
}

class _TabPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          decoration: BoxDecoration(
            color: selected ? scheme.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? scheme.primary : scheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  const _StatColumn({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20, color: iconColor),
        const SizedBox(height: 4),
        Text(
          value,
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        Text(
          label,
          style: textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

class _CommentTile extends StatelessWidget {
  final CommentEntity comment;
  final VoidCallback onLike;
  final VoidCallback onReply;

  const _CommentTile({
    required this.comment,
    required this.onLike,
    required this.onReply,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outline),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: scheme.primaryContainer,
            child: Icon(Icons.person_rounded, size: 18, color: scheme.primary),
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
                          fontWeight: FontWeight.w700,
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
                const SizedBox(height: 5),
                Text(
                  comment.content,
                  style: textTheme.bodyMedium?.copyWith(height: 1.45),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    InkWell(
                      onTap: onLike,
                      child: Row(
                        children: [
                          Icon(
                            comment.isLiked
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            size: 16,
                            color: comment.isLiked
                                ? AppColors.accentCoral
                                : scheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 4),
                          Text('${comment.reactCount}', style: textTheme.labelSmall),
                        ],
                      ),
                    ),
                    const SizedBox(width: 18),
                    InkWell(
                      onTap: onReply,
                      child: Text(
                        'Reply',
                        style: textTheme.labelSmall?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.w700,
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
    );
  }
}
