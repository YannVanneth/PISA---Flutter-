import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:infinite_carousel/infinite_carousel.dart';
import 'package:pisa/core/constants/pisa_icon.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/core/widgets/pisa_widgets.dart';
import 'package:pisa/features/details/controller/detail_screen_controller.dart';
import 'package:pisa/features/details/model/rating_model.dart';
import 'package:pisa/features/favorite_screen/controller/favorite_controller.dart';
import 'package:pisa/main.dart';
import 'package:rich_readmore/rich_readmore.dart';
import 'package:timeline_list/timeline_list.dart';

import '../model/comment_model.dart';
import '../widget/comment.dart';
import '../widget/no_comment.dart';

class DetailScreen extends GetView<DetailScreenController> {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appController = Get.find<PISAappController>();
    return GetBuilder(
      init: controller,
      builder: (_) {
        var buildCarousel = _buildCarousel(
          controller: controller,
        );
        return appController.isConnected.value
            ? controller.isLoading.value
                ? PisaWidgets.loadingDetailScreen()
                : Scaffold(
                    resizeToAvoidBottomInset: true,
                    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                    appBar: AppBar(
                      backgroundColor:
                          Theme.of(context).appBarTheme.backgroundColor,
                      surfaceTintColor:
                          Theme.of(context).appBarTheme.backgroundColor,
                      title: Text(
                        "detail_title".tr,
                        style: TextStyle(
                            color: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.backgroundColor),
                      ),
                    ),
                    body: Column(
                      children: [
                        Expanded(
                          child: CustomScrollView(
                            slivers: [
                              SliverToBoxAdapter(
                                child: SizedBox(
                                  height: Get.height * 0.30,
                                  child: buildCarousel,
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: SizedBox(height: 20),
                              ),
                              SliverToBoxAdapter(
                                child: _detailContents(
                                  title: Get.locale?.languageCode == 'en'
                                      ? controller.recipe.recipesTitleEn
                                      : controller.recipe.recipesDescriptionKm,
                                  description: Get.locale?.languageCode == 'en'
                                      ? controller.recipe.recipesDescriptionEn
                                      : controller.recipe.recipesDescriptionKm,
                                  isExpanded: controller.recipe
                                              .recipesDescriptionEn.isEmpty ||
                                          controller.recipe.recipesDescriptionKm
                                              .isEmpty
                                      ? true
                                      : controller.isExpanded.value,
                                  controller: controller,
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: SizedBox(height: 5),
                              ),
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: EdgeInsets.fromLTRB(20, 20, 20, 10),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.comment,
                                        color:
                                            Theme.of(context).iconTheme.color,
                                        size: 24,
                                      ),
                                      SizedBox(width: 10),
                                      Text(
                                        "detail_comment".tr,
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.color,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              controller.commentList.isNotEmpty
                                  ? SliverList(
                                      delegate: SliverChildBuilderDelegate(
                                        (context, index) {
                                          if (index < 10) {
                                            final comment =
                                                controller.commentList[index];

                                            return Container(
                                              margin: EdgeInsets.symmetric(
                                                  vertical: 8, horizontal: 16),
                                              padding: EdgeInsets.all(12),
                                              decoration: BoxDecoration(
                                                color: Get.theme
                                                    .scaffoldBackgroundColor,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black
                                                        .withOpacity(0.05),
                                                    blurRadius: 5,
                                                    offset: Offset(0, 2),
                                                  ),
                                                ],
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  PISAComment(
                                                    comment: CommentModel(
                                                      parentCommentId: comment
                                                          .parentCommentId,
                                                      isVerified:
                                                          comment.isVerified,
                                                      recipeId:
                                                          comment.recipeId,
                                                      userCommentId:
                                                          comment.userCommentId,
                                                      content: comment.content,
                                                      profileId:
                                                          comment.profileId,
                                                      timestamp:
                                                          comment.timestamp,
                                                      replies: comment.replies,
                                                      isLiked: comment.isLiked,
                                                      reactCount:
                                                          comment.reactCount,
                                                    ),
                                                    onReply: () => controller
                                                        .handleUserReply(
                                                            comment),
                                                    onLike: () => controller
                                                        .handleUserReaction(
                                                            comment),
                                                  )
                                                ],
                                              ),
                                            );
                                          }
                                          return null;
                                        },
                                        childCount:
                                            controller.commentList.length,
                                      ),
                                    )
                                  : SliverToBoxAdapter(
                                      child: SizedBox(
                                        height: Get.height * 0.16,
                                        child: NoComment(),
                                      ),
                                    ),
                              SliverToBoxAdapter(
                                child: SizedBox(height: 16),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    bottomNavigationBar: Padding(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom,
                      ),
                      child: commentWidget(
                        index: controller.index.value,
                        controller: controller.commentController.value,
                        isReplying: controller.isReplying.value,
                        detailController: controller,
                      ),
                    ),
                  )
            : const PageLostConnection();
      },
    );
  }
}

Widget _buildCarousel({required DetailScreenController controller}) {
  return Column(
    children: [
      const SizedBox(height: 15),
      Expanded(
        child: InfiniteCarousel.builder(
          itemCount: controller.recipe.recipesImageUrl.length,
          itemExtent: Get.width * 0.88,
          center: true,
          anchor: 0.9,
          velocityFactor: 0.2,
          onIndexChanged: (index) {},
          axisDirection: Axis.horizontal,
          loop: false,
          physics: const AlwaysScrollableScrollPhysics(),
          itemBuilder: (context, itemIndex, realIndex) {
            final item = controller.recipe.recipesImageUrl[itemIndex];
            return KeyedSubtree(
              key: ValueKey(realIndex),
              child: _carouselCartItem(child: _detailFigures(), imageURL: item),
            );
          },
        ),
      ),
    ],
  );
}

Widget _carouselCartItem({required Widget? child, required String imageURL}) {
  return Container(
    width: Get.width,
    margin: EdgeInsets.symmetric(horizontal: 6),
    decoration: BoxDecoration(
      image: DecorationImage(
          image: NetworkImage(
            imageURL,
          ),
          fit: BoxFit.cover),
      borderRadius: BorderRadius.all(Radius.circular(8)),
    ),
    child: Center(
      child: child,
    ),
  );
}

Widget _detailFigures() {
  return Container(
      decoration: BoxDecoration(
    borderRadius: BorderRadius.all(Radius.circular(8)),
  ));
}

Widget _detailContents({
  required String title,
  required String description,
  double ratingValue = 3.5,
  bool isExpanded = false,
  required DetailScreenController controller,
}) {
  Widget titleSection() {
    Widget ratingSection() {
      return Row(
        spacing: 3,
        children: [
          const Icon(
            Icons.star,
            color: Colors.yellow,
          ),
          FutureBuilder<double>(
            future: controller.showAverageStar(controller.recipe.recipesId),
            builder: (context, snapshot) {
              // Handle loading state
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Text(
                  '...',
                  style: TextStyle(
                    fontSize: 16,
                    color: Get.theme.textTheme.bodyLarge?.color,
                  ),
                );
              }

              // Handle error state
              if (snapshot.hasError) {
                return Text(
                  '0.0',
                  style: TextStyle(
                    fontSize: 16,
                    color: Get.theme.textTheme.bodyLarge?.color,
                  ),
                );
              }

              // Display the rating with 1 decimal place
              return Text(
                snapshot.data?.toStringAsFixed(1) ?? '0.0',
                style: TextStyle(
                  fontSize: 16,
                  color: Get.theme.textTheme.bodyLarge?.color,
                ),
              );
            },
          ),
        ],
      );
    }

    Widget rightSection() {
      var favoriteController = Get.find<FavoriteController>();
      return Row(
        spacing: 10,
        children: [
          ratingSection(),
          IconButton(
            onPressed: () async {
              await favoriteController.toggleFavorite(
                  controller.recipe.recipesId,
                  controller.account.userProfileId ?? 0);
            },
            icon: Obx(
              () => SvgPicture.asset(
                'assets${favoriteController.isFavorite(controller.recipe.recipesId) ? PisaIcon.fillHeart : PisaIcon.heartNoFill}',
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                  AppColor.secondaryColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: Get.width * 0.6,
          child: Text(
            title,
            style: Get.locale?.languageCode == "en"
                ? GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Get.theme.textTheme.titleLarge?.color,
                  )
                : GoogleFonts.siemreap(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Get.theme.textTheme.titleLarge?.color,
                  ),
          ),
        ),
        rightSection(),
      ],
    );
  }

  Widget bodySection() {
    Widget contentSection() {
      Widget descriptions() {
        return SizedBox(
          width: Get.width,
          child: RichReadMoreText(
            TextSpan(
              text: description,
              style: Get.locale?.languageCode == "en"
                  ? GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Get.theme.textTheme.bodySmall?.color,
                    )
                  : GoogleFonts.siemreap(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Get.theme.textTheme.bodySmall?.color,
                    ),
            ),
            settings: LengthModeSettings(
                trimExpandedText: "detail_seeless".tr,
                trimCollapsedText: "detail_seemore".tr,
                onPressReadLess: () => controller.toggleExpanded(),
                onPressReadMore: () => controller.toggleExpanded(),
                lessStyle: Get.locale?.languageCode == "en"
                    ? GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColor.secondaryColor,
                      )
                    : GoogleFonts.siemreap(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColor.secondaryColor,
                      ),
                moreStyle: Get.locale?.languageCode == "en"
                    ? GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColor.secondaryColor,
                      )
                    : GoogleFonts.siemreap(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColor.secondaryColor,
                      ),
                trimLength: description.isEmpty
                    ? 0
                    : Get.locale?.languageCode == "en"
                        ? 70
                        : 60),
          ),
        );
      }

      Widget ingredientsItem({
        String? imageURL,
        required String name,
        required String quantity,
        required String unit,
      }) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 5,
              children: [
                Container(
                  width: 80,
                  height: 50,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(8),
                    color: Get.theme.brightness == Brightness.dark
                        ? Get.theme.cardColor
                        : Colors.blueGrey[50],
                  ),
                  child: CachedNetworkImage(
                    imageUrl: imageURL ?? '',
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        PisaWidgets.loadingImagePlaceholder(),
                    errorWidget: (context, url, error) =>
                        PisaWidgets.noImagePlaceholder(),
                  ),
                ),
                SizedBox(
                  width: Get.width * 0.25,
                  child: Center(
                    child: Text(
                      name,
                      softWrap: true,
                      style: Get.locale?.languageCode == "en"
                          ? GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Get.theme.textTheme.bodyLarge?.color,
                            )
                          : GoogleFonts.siemreap(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Get.theme.textTheme.bodyLarge?.color,
                            ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              width: Get.width * 0.20,
              child: Text(
                "$quantity $unit",
                style: TextStyle(
                  color: Get.theme.textTheme.bodyLarge?.color,
                ),
              ),
            ),
          ],
        );
      }

      Widget instructions() {
        return Column(
          spacing: 28,
          children: [
            Row(
              spacing: 10,
              children: [
                SvgPicture.asset(
                  "assets/icons/icon-cooking.svg",
                  width: 32,
                  height: 32,
                  color: Get.theme.iconTheme.color,
                ),
                Text(
                  "detail_cooking_instructions".tr,
                  style: TextStyle(
                    fontSize: 22,
                    color: Get.theme.textTheme.titleLarge?.color,
                  ),
                ),
              ],
            ),
            Column(
              spacing: 30,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Timeline.builder(
                  physics: ScrollPhysics(parent: ScrollPhysics()),
                  context: Get.context!,
                  markerCount: controller.recipe.cookingSteps.length,
                  properties: TimelineProperties(
                    markerGap: 30,
                    iconGap: 10,
                    iconAlignment: MarkerIconAlignment.top,
                    iconSize: 24,
                    timelinePosition: TimelinePosition.start,
                  ),
                  markerBuilder: (context, index) {
                    final item = controller.recipe.cookingSteps[index];

                    return Marker(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Column(
                          spacing: 10,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${Get.locale?.languageCode == 'en' ? "Step" : "ដំណាក់កាលទី"} ${Get.locale?.languageCode == 'en' ? item.stepNumber : controller.getKhmerNumber(item.stepNumber)}",
                              style: Get.locale?.languageCode == 'en'
                                  ? GoogleFonts.poppins(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color:
                                          Get.theme.textTheme.bodyLarge?.color,
                                    )
                                  : GoogleFonts.siemreap(
                                      fontSize: 16,
                                      color:
                                          Get.theme.textTheme.bodyLarge?.color,
                                    ),
                            ),
                            SizedBox(
                              width: Get.width * 0.70,
                              child: Text(
                                Get.locale?.languageCode == 'en'
                                    ? item.cookingInstructionsEn
                                    : item.cookingInstructionsKm,
                                style: TextStyle(
                                    color: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.color),
                              ),
                            ),
                          ],
                        ),
                      ),
                      icon: Container(
                        height: 42,
                        width: 42,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Icon(
                          Icons.person,
                          size: 20,
                          color: Colors.white,
                        ),
                      ),
                      position: MarkerPosition.left,
                    );
                  },
                ),
              ],
            )
          ],
        );
      }

      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        spacing: 20,
        children: [
          descriptions(),
          if (isExpanded)
            Row(
              children: [
                SvgPicture.asset(
                  "assets/icons/Ingredient.svg",
                  width: 32,
                  height: 32,
                ),
                SizedBox(width: 10),
                Text(
                  "detail_ingredient".tr,
                  style: TextStyle(
                    fontSize: 22,
                    color: Get.theme.textTheme.titleLarge?.color,
                  ),
                ),
              ],
            ),
          if (isExpanded)
            LayoutGrid(
              columnSizes: [1.fr, 1.fr],
              rowSizes: [
                for (int i = 0;
                    i < (controller.recipe.ingredients.length / 2);
                    i++)
                  auto
              ],
              rowGap: 30,
              autoPlacement: AutoPlacement.columnSparse,
              gridFit: GridFit.expand,
              children: [
                ...controller.recipe.ingredients.map(
                  (data) => ingredientsItem(
                    imageURL: data.ingredientsImageUrl,
                    name: Get.locale?.languageCode == "en"
                        ? data.ingredientsNameEn
                        : data.ingredientsNameKm,
                    quantity: data.ingredientsQuantity.toString(),
                    unit: Get.locale?.languageCode == "en"
                        ? data.ingredientsUnitEN
                        : data.ingredientsNameKm,
                  ),
                )
              ],
            ),
          if (isExpanded) SizedBox(height: 5),
          if (isExpanded) instructions(),
        ],
      );
    }

    return contentSection();
  }

  Widget rating() {
    var controller = Get.find<DetailScreenController>();
    return FutureBuilder<List<RatingModel>>(
      future: controller.showUserRating(
          controller.recipe.recipesId, controller.account.userProfileId!),
      builder: (context, snapshot) {
        // Initialize with 0, will be updated if rating exists
        double initialRating = 0;

        // If data is loaded and there are ratings, use the first one
        if (snapshot.hasData && snapshot.data!.isNotEmpty) {
          initialRating = snapshot.data!.first.ratingValue.toDouble();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Text(
              "detail_rating".tr,
              style: TextStyle(
                fontSize: 22,
                color: Get.theme.textTheme.titleLarge?.color,
              ),
            ),
            const SizedBox(height: 10),
            RatingBar.builder(
              initialRating: initialRating,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: false,
              itemCount: 5,
              itemBuilder: (context, index) {
                switch (index) {
                  case 0:
                    return Icon(
                      Icons.sentiment_very_dissatisfied,
                      color: Colors.red,
                    );
                  case 1:
                    return Icon(
                      Icons.sentiment_dissatisfied,
                      color: Colors.redAccent,
                    );
                  case 2:
                    return Icon(
                      Icons.sentiment_neutral,
                      color: Colors.amber,
                    );
                  case 3:
                    return Icon(
                      Icons.sentiment_satisfied,
                      color: Colors.lightGreen,
                    );
                  case 4:
                    return Icon(
                      Icons.sentiment_very_satisfied,
                      color: Colors.green,
                    );
                  default:
                    return Icon(Icons.sentiment_neutral);
                }
              },
              onRatingUpdate: (rating) {
                controller.handleRating(
                  rating,
                  controller.recipe,
                  controller.account,
                );
              },
            ),

            // Error handling
            if (snapshot.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  "Error loading rating",
                  style: TextStyle(color: Colors.red),
                ),
              )
          ],
        );
      },
    );
  }

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      spacing: 25,
      children: [
        titleSection(),
        bodySection(),
        rating(),
        Divider(),
      ],
    ),
  );
}

Widget commentWidget(
    {required TextEditingController controller,
    required DetailScreenController detailController,
    required bool isReplying,
    required int index}) {
  final isDarkMode = Get.theme.brightness == Brightness.dark;

  return Container(
    margin: EdgeInsets.only(top: isReplying ? 12 : 0),
    height: isReplying ? 90 : 80,
    decoration: BoxDecoration(
      color: Get.theme.cardColor,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.05),
          blurRadius: 8,
          offset: Offset(0, -2),
        ),
      ],
    ),
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
    child: Column(
      children: [
        if (isReplying)
          Row(
            children: [
              Text("Replying to "),
              Text(
                "@${detailController.replyTo.value}",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColor.secondaryColor,
                ),
              ),
              GestureDetector(
                onTap: () => detailController.handleUserReplyCancel(),
                child: Text(" • Cancel"),
              )
            ],
          ),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // User Avatar
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[300],
                  image: DecorationImage(
                    image: NetworkImage(
                        detailController.account.imageURL.toString()),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: 12),
              // Comment Input Field

              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: isDarkMode ? Colors.grey[800] : Colors.grey[100],
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: TextField(
                    controller: detailController.commentController.value,
                    decoration: InputDecoration(
                      hintText: "detail_comment".tr,
                      border: InputBorder.none,
                      hintStyle: TextStyle(
                        color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                      ),
                    ),
                    style: TextStyle(
                      color: Get.theme.textTheme.bodyLarge?.color,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12),
              // Send Button
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.secondaryColor,
                ),
                child: IconButton(
                  icon: Icon(Icons.send_rounded, color: Colors.white, size: 20),
                  onPressed: () => detailController.handleUserReplySent(
                    CommentModel(
                      recipeId: detailController.recipe.recipesId,
                      content: controller.text,
                      profileId: detailController.account,
                      timestamp: DateTime.now(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
