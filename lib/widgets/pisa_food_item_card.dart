import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';

class PisaFoodItemCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final int duration;
  final double rating;
  final VoidCallback onTap;
  final Function(bool)? onFavoritePressed;
  final String heroTag;
  final ValueNotifier<bool>? isFavorite;

  const PisaFoodItemCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.duration,
    required this.rating,
    required this.onTap,
    this.onFavoritePressed,
    required this.heroTag,
    this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final screenSize = MediaQuery.of(context).size;
    final isLandscape = screenSize.width > screenSize.height;

    // Create a local ValueNotifier if none is provided
    final localFavorite = ValueNotifier<bool>(false);

    // Use adaptive height that's smaller in landscape mode
    final cardHeight =
        isLandscape ? screenSize.height * 0.18 : screenSize.height * 0.12;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: isDarkMode ? Colors.black : Colors.white,
        boxShadow: isDarkMode
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
        border: isDarkMode
            ? Border.all(color: Colors.grey.shade800, width: 0.5)
            : null,
      ),
      width: double.infinity,
      height: cardHeight,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: LayoutBuilder(builder: (context, constraints) {
              // Calculate proportional sizes based on available width
              final availableWidth = constraints.maxWidth;
              final imageWidth = availableWidth * (isLandscape ? 0.15 : 0.22);

              return Row(
                children: [
                  Hero(
                    tag: heroTag,
                    child: Container(
                      height: constraints.maxHeight - 16, // Account for padding
                      width: imageWidth,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Center(
                              child: CircularProgressIndicator(
                                color: AppColor.secondaryColor,
                                value: loadingProgress.expectedTotalBytes !=
                                        null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: isDarkMode
                                  ? Colors.grey.shade900
                                  : Colors.grey.shade200,
                              child: Icon(
                                Icons.image_not_supported_outlined,
                                color: isDarkMode
                                    ? Colors.grey.shade700
                                    : Colors.grey.shade400,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: availableWidth * 0.04), // Responsive spacing
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          name,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: isDarkMode
                                        ? Colors.white
                                        : AppColor.textSecondaryColor,
                                  ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: isLandscape ? 4 : 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: isLandscape ? 2 : 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColor.secondaryColor
                                    .withOpacity(isDarkMode ? 0.2 : 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.alarm,
                                    color: AppColor.secondaryColor,
                                    size: 14,
                                  ),
                                  Text(
                                    " ${'card_duration'.tr} $duration ${'card_minute'.tr}",
                                    style: TextStyle(
                                      color: isDarkMode
                                          ? Colors.white.withOpacity(0.9)
                                          : AppColor.secondaryColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: isLandscape ? 2 : 4,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFCD400)
                                    .withOpacity(isDarkMode ? 0.2 : 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.star_rounded,
                                    color: Color(0xFFFCD400),
                                    size: 14,
                                  ),
                                  Text(
                                    rating.toString(),
                                    style: TextStyle(
                                      color: isDarkMode
                                          ? Colors.white.withOpacity(0.9)
                                          : AppColor.textSecondaryColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (onFavoritePressed != null)
                    IconButton(
                      padding: EdgeInsets.all(isLandscape ? 4 : 8),
                      constraints: BoxConstraints(),
                      onPressed: () {
                        if (isFavorite != null) {
                          isFavorite!.value = !isFavorite!.value;
                          onFavoritePressed?.call(isFavorite!.value);
                        } else {
                          localFavorite.value = !localFavorite.value;
                          onFavoritePressed?.call(localFavorite.value);
                        }
                      },
                      icon: ValueListenableBuilder<bool>(
                        valueListenable: isFavorite ?? localFavorite,
                        builder: (context, value, child) {
                          return Icon(
                            value
                                ? Icons.favorite_rounded
                                : Icons.favorite_outline_rounded,
                            color: value ? Colors.red : Colors.grey,
                            size: isLandscape ? 20 : 24,
                          );
                        },
                      ),
                    ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
