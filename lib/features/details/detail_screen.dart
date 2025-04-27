// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_layout_grid/flutter_layout_grid.dart';
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:infinite_carousel/infinite_carousel.dart';
// import 'package:pisa/core/constants/pisa_styles.dart' as pisa_styles;
// import 'package:pisa/core/constants/pisa_styles.dart';
// import 'package:pisa/core/widgets/pisa_widgets.dart';
// import 'package:pisa/translations/pisa_localizations.dart';
// import 'package:rich_readmore/rich_readmore.dart';
// import 'package:timeline_list/timeline_list.dart';
//
// import 'controller/detail_screen_controller.dart';
//
// class DetailScreen extends StatefulWidget {
//   const DetailScreen({super.key});
//
//   @override
//   State<DetailScreen> createState() => _DetailScreenState();
// }
//
// class _DetailScreenState extends State<DetailScreen> {
//   var isExpanded = false;
//   var controller = Get.find<DetailScreenController>();
//
//   @override
//   Widget build(BuildContext context) {
//     final brightness = Theme.of(context).brightness;
//     final isDarkMode = brightness == Brightness.dark;
//     return GetBuilder<DetailScreenController>(
//       init: DetailScreenController(),
//       builder: (controller) {
//         var buildCarousel = _buildCarousel();
//         return controller.isLoading.value
//             ? PisaWidgets.loadingDetailScreen()
//             : Scaffold(
//                 resizeToAvoidBottomInset: true,
//                 backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//                 appBar: AppBar(
//                   backgroundColor:
//                       Theme.of(context).appBarTheme.backgroundColor,
//                   surfaceTintColor:
//                       Theme.of(context).appBarTheme.backgroundColor,
//                   title: Text(
//                     "detail_title".tr,
//                     style: TextStyle(
//                         color: Theme.of(context)
//                             .textTheme
//                             .titleLarge
//                             ?.backgroundColor),
//                   ),
//                   leading: GestureDetector(
//                     onTap: () => Get.back(),
//                     child: Icon(
//                       Icons.arrow_back_ios_new_rounded,
//                       color: isDarkMode
//                           ? AppColor.secondaryColor
//                           : AppColor.primaryColor,
//                     ),
//                   ),
//                 ),
//                 body: Column(
//                   children: [
//                     Expanded(
//                       child: CustomScrollView(
//                         slivers: [
//                           SliverToBoxAdapter(
//                             child: SizedBox(
//                               height: Get.height * 0.30,
//                               child: buildCarousel,
//                             ),
//                           ),
//                           SliverToBoxAdapter(
//                             child: SizedBox(height: 20),
//                           ),
//                           SliverToBoxAdapter(
//                             child: _detailContents(
//                               isExpanded: controller.isExpanded.value,
//                               controller: controller,
//                             ),
//                           ),
//                           SliverToBoxAdapter(
//                             child: SizedBox(height: 5),
//                           ),
//                           SliverToBoxAdapter(
//                             child: Padding(
//                               padding: EdgeInsets.fromLTRB(20, 20, 20, 10),
//                               child: Row(
//                                 children: [
//                                   Icon(
//                                     Icons.comment,
//                                     color: Theme.of(context).iconTheme.color,
//                                     size: 24,
//                                   ),
//                                   SizedBox(width: 10),
//                                   Text(
//                                     "detail_comment".tr,
//                                     style: TextStyle(
//                                       fontSize: 20,
//                                       fontWeight: FontWeight.bold,
//                                       color: Theme.of(context)
//                                           .textTheme
//                                           .titleLarge
//                                           ?.color,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           SliverList(
//                             delegate: SliverChildBuilderDelegate(
//                               (context, index) {
//                                 if (index < 10) {
//                                   bool isVerified = index % 3 ==
//                                       0; // Example: every 3rd user is verified
//                                   return Container(
//                                     margin: EdgeInsets.symmetric(
//                                         vertical: 8, horizontal: 16),
//                                     padding: EdgeInsets.all(12),
//                                     decoration: BoxDecoration(
//                                       color: Theme.of(context).cardColor,
//                                       borderRadius: BorderRadius.circular(12),
//                                       boxShadow: [
//                                         BoxShadow(
//                                           color: Colors.black.withOpacity(0.05),
//                                           blurRadius: 5,
//                                           offset: Offset(0, 2),
//                                         ),
//                                       ],
//                                     ),
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Row(
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Container(
//                                               width: 36,
//                                               height: 36,
//                                               decoration: BoxDecoration(
//                                                 shape: BoxShape.circle,
//                                                 image: DecorationImage(
//                                                   image: NetworkImage(
//                                                       'https://i.pravatar.cc/150?img=${index + 1}'),
//                                                   fit: BoxFit.cover,
//                                                 ),
//                                               ),
//                                             ),
//                                             SizedBox(width: 12),
//                                             Expanded(
//                                               child: Column(
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   Row(
//                                                     children: [
//                                                       Text(
//                                                         'User Name ${index + 1}',
//                                                         style: TextStyle(
//                                                           fontWeight:
//                                                               FontWeight.bold,
//                                                           color:
//                                                               Theme.of(context)
//                                                                   .textTheme
//                                                                   .titleLarge
//                                                                   ?.color,
//                                                         ),
//                                                       ),
//                                                       if (isVerified) ...[
//                                                         SizedBox(width: 4),
//                                                         Icon(
//                                                           Icons.verified,
//                                                           size: 16,
//                                                           color: AppColor
//                                                               .secondaryColor,
//                                                         ),
//                                                       ],
//                                                     ],
//                                                   ),
//                                                   Text(
//                                                     '2 hours ago',
//                                                     style: TextStyle(
//                                                       fontSize: 12,
//                                                       color: Colors.grey,
//                                                     ),
//                                                   ),
//                                                   SizedBox(height: 8),
//                                                   Text(
//                                                     'This is a great recipe! I tried it yesterday and it turned out perfect. The instructions were clear and easy to follow.This is a great recipe! I tried it yesterday and it turned out perfect. The instructions were clear and easy to follow.',
//                                                     style: TextStyle(
//                                                       color: Theme.of(context)
//                                                           .textTheme
//                                                           .bodyLarge
//                                                           ?.color,
//                                                     ),
//                                                   ),
//                                                   SizedBox(height: 12),
//                                                   Row(
//                                                     children: [
//                                                       InkWell(
//                                                         onTap: () {
//                                                           // Handle like
//                                                         },
//                                                         child: Row(
//                                                           children: [
//                                                             Icon(
//                                                               Icons
//                                                                   .favorite_border,
//                                                               size: 20,
//                                                               color: Colors
//                                                                   .grey[600],
//                                                             ),
//                                                             SizedBox(width: 4),
//                                                             Text(
//                                                               '${index + 5}',
//                                                               style: TextStyle(
//                                                                 color: Colors
//                                                                     .grey[600],
//                                                                 fontSize: 14,
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                       SizedBox(width: 16),
//                                                       InkWell(
//                                                         onTap: () {
//                                                           // Handle reply
//                                                         },
//                                                         child: Row(
//                                                           children: [
//                                                             Icon(
//                                                               Icons.reply,
//                                                               size: 20,
//                                                               color: Colors
//                                                                   .grey[600],
//                                                             ),
//                                                             SizedBox(width: 4),
//                                                             Text(
//                                                               'Reply',
//                                                               style: TextStyle(
//                                                                 color: Colors
//                                                                     .grey[600],
//                                                                 fontSize: 14,
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   );
//                                 }
//                                 return null;
//                               },
//                               childCount: 10,
//                             ),
//                           ),
//                           SliverToBoxAdapter(
//                             child: SizedBox(height: 16),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 bottomNavigationBar: Padding(
//                   padding: EdgeInsets.only(
//                     bottom: MediaQuery.of(context).viewInsets.bottom,
//                   ),
//                   child: commentwidget(context),
//                 ),
//               );
//       },
//     );
//   }
//
//   Widget _buildCarousel() {
//     return Column(
//       children: [
//         Expanded(
//           child: Hero(
//             tag: 'heroTag_${controller.recipe.recipesId}',
//             child: Builder(
//               builder: (context) {
//                 final imageCount = controller.recipe.recipesImageUrl.length;
//                 final images = controller.recipe.recipesImageUrl;
//
//                 // Handle case when there's exactly one image
//                 if (imageCount == 1) {
//                   return _carouselCartItem(
//                     child: _detailFigures(),
//                     imageUrl: images.first,
//                   );
//                 }
//
//                 // Handle case when there are no images
//                 if (imageCount == 0) {
//                   return _carouselCartItem(
//                     child: _detailFigures(),
//                     imageUrl: 'https://via.placeholder.com/400',
//                   );
//                 }
//
//                 // Handle multiple images with carousel
//                 return InfiniteCarousel.builder(
//                   itemCount: imageCount,
//                   itemExtent: Get.width * 0.95,
//                   center: true,
//                   anchor: 0.5,
//                   velocityFactor: 0.6,
//                   onIndexChanged: (index) {},
//                   axisDirection: Axis.horizontal,
//                   loop: imageCount > 1,
//                   // Only loop if multiple images
//                   physics: imageCount > 1
//                       ? const AlwaysScrollableScrollPhysics()
//                       : const NeverScrollableScrollPhysics(),
//                   // Disable scroll for single image
//                   itemBuilder: (context, itemIndex, realIndex) {
//                     final safeIndex = realIndex % imageCount;
//                     return _carouselCartItem(
//                       child: _detailFigures(),
//                       imageUrl: images[safeIndex],
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _carouselCartItem({required Widget? child, required String imageUrl}) {
//     return Container(
//       width: Get.width,
//       margin: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(8),
//         image: DecorationImage(
//           image: NetworkImage(imageUrl),
//           fit: BoxFit.cover,
//         ),
//       ),
//       child: Center(
//         child: child,
//       ),
//     );
//   }
//
//   Widget _detailFigures() {
//     return Container(
//         decoration: BoxDecoration(
//       borderRadius: BorderRadius.all(Radius.circular(8)),
//     ));
//   }
//
//   Widget _detailContents({
//     String title = "បុកកាពិត្រីផ្លាធូ",
//     String description =
//         "ម្ហូបបុកកាពិត្រីផ្លាធូមានចំណុចពិសេសជាច្រើនដែលធ្វើឱ្យវាមានរសជាតិឆ្ងាញ់ និងទាក់ទាញ​​ មានរសជាតិផ្អែម ប្រៃ ហឹរ និងជូរ ដែលរួមបញ្ចូលគ្នាយ៉ាងចុះសម្រុង។ រសជាតិនេះបានមកពីគ្រឿងផ្សំដូចជា កាពិ ខ្ទឹមស ម្ទេស ស្ករស ទឹកត្រី និងក្រូចឆ្មារ។ ម្ហូបបុកកាពិត្រីផ្លាធូមានចំណុចពិសេសជាច្រើនដែលធ្វើឱ្យវាមានរសជាតិឆ្ងាញ់ និងទាក់ទាញ​​ មានរសជាតិផ្អែម ប្រៃ ហឹរ និងជូរ ដែលរួមបញ្ចូលគ្នាយ៉ាងចុះសម្រុង។ រសជាតិនេះបានមកពីគ្រឿងផ្សំដូចជា កាពិ ខ្ទឹមស ម្ទេស ស្ករស ទឹកត្រី និងក្រូចឆ្មារ។",
//     double ratingValue = 3.5,
//     bool isExpanded = false,
//     required DetailScreenController controller,
//   }) {
//     Widget titleSection() {
//       Widget ratingSection() {
//         return Row(
//           spacing: 3,
//           children: [
//             Icon(
//               Icons.star,
//               color: Colors.yellow,
//             ),
//             Text(
//               ratingValue.toString(),
//               style: TextStyle(
//                   fontSize: 16,
//                   color: Theme.of(context).textTheme.bodyLarge?.color),
//             ),
//           ],
//         );
//       }
//
//       Widget rightSection() {
//         return Row(
//           spacing: 10,
//           children: [
//             ratingSection(),
//             Icon(
//               Icons.bookmark,
//               color: Theme.of(context).iconTheme.color,
//             ),
//           ],
//         );
//       }
//
//       String getRecipeName() {
//         // First check if recipe exists
//         if (controller.recipe.isNull) {
//           return PISATranslations.locale == Language.english.lang
//               ? 'No Recipe Name'
//               : 'គ្មានឈ្មោះម្ហូប';
//         }
//         final isEnglish = PISATranslations.locale == Language.english.lang;
//         return isEnglish
//             ? controller.recipe.recipesTitleEn
//             : controller.recipe.recipesTitleKm;
//       }
//
//       return Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           SizedBox(
//             width: Get.width / 2,
//             child: Text(
//               getRecipeName().isEmpty ? "Un Known" : getRecipeName(),
//               style: TextStyle(
//                 fontSize: 28,
//                 fontWeight: FontWeight.bold,
//                 color: Theme.of(context).textTheme.titleLarge?.color,
//               ),
//             ),
//           ),
//           rightSection(),
//         ],
//       );
//     }
//
//     Widget bodySection() {
//       Widget contentSection() {
//         Widget descriptions() {
//           return Container(
//             width: Get.width,
//             padding: EdgeInsets.symmetric(horizontal: 16),
//             child: RichReadMoreText(
//               TextSpan(
//                   text: controller.isEnglish.value
//                       ? controller.recipe.recipesDescriptionEn
//                       : controller.recipe.recipesDescriptionKm),
//               settings: LengthModeSettings(
//                   trimExpandedText: "detail_seeless".tr,
//                   trimCollapsedText: "detail_seemore".tr,
//                   onPressReadLess: () => controller.toggleExpanded(),
//                   onPressReadMore: () => controller.toggleExpanded(),
//                   lessStyle: TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.bold,
//                     color: pisa_styles.AppColor.secondaryColor,
//                   ),
//                   moreStyle: TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.bold,
//                     color: pisa_styles.AppColor.secondaryColor,
//                   ),
//                   trimLength: Get.locale == Language.english.lang ? 80 : 140),
//             ),
//           );
//         }
//
//         Widget ingredientsItem({
//           String? imageURL,
//           required String name,
//           required String quantity,
//           required String unit,
//         }) {
//           return Row(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Stack(
//                 clipBehavior: Clip.none,
//                 children: [
//                   Container(
//                     padding: EdgeInsets.all(4),
//                     width: 80,
//                     height: 50,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.rectangle,
//                       borderRadius: BorderRadius.circular(8),
//                       color: Theme.of(context).brightness == Brightness.dark
//                           ? Theme.of(context).cardColor
//                           : Colors.blueGrey[50],
//                     ),
//                     child: CachedNetworkImage(
//                       imageUrl: imageURL ??
//                           "https://lh3.googleusercontent.com/u/0/d/1um9bhVi20LVOS_czaVeMtW1BeGOmYurk=w1180-h951-iv1",
//                     ),
//                   ),
//                   Positioned(
//                     bottom: -10,
//                     left: 20,
//                     child: Container(
//                       padding: EdgeInsets.symmetric(horizontal: 3, vertical: 1),
//                       decoration: BoxDecoration(
//                         color: Theme.of(context).cardColor,
//                         borderRadius: BorderRadius.circular(4),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.1),
//                             blurRadius: 2,
//                             offset: Offset(0, 1),
//                           ),
//                         ],
//                       ),
//                       child: Text(
//                         name,
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: Theme.of(context).textTheme.bodyLarge?.color,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(width: 10),
//               Text(
//                 "$quantity $unit",
//                 style: TextStyle(
//                   color: Theme.of(context).textTheme.bodyLarge?.color,
//                 ),
//               ),
//             ],
//           );
//         }
//
//         Widget instructions() {
//           return Column(
//             spacing: 28,
//             children: [
//               Row(
//                 spacing: 10,
//                 children: [
//                   SvgPicture.asset(
//                     "assets/icons/icon-cooking.svg",
//                     width: 32,
//                     height: 32,
//                     color: Theme.of(context).iconTheme.color,
//                   ),
//                   Text(
//                     "detail_cooking_instructions".tr,
//                     style: TextStyle(
//                       fontSize: 22,
//                       color: Theme.of(context).textTheme.titleLarge?.color,
//                     ),
//                   ),
//                 ],
//               ),
//               Column(
//                 spacing: 30,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Timeline.builder(
//                     physics: ScrollPhysics(parent: ScrollPhysics()),
//                     context: context,
//                     markerCount: 10,
//                     properties: TimelineProperties(
//                       markerGap: 30,
//                       iconGap: 10,
//                       iconAlignment: MarkerIconAlignment.top,
//                       iconSize: 24,
//                       timelinePosition: TimelinePosition.start,
//                     ),
//                     markerBuilder: (context, index) => Marker(
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               "Step \\${index + 1}",
//                               style: TextStyle(
//                                   color: Theme.of(context)
//                                       .textTheme
//                                       .bodyLarge
//                                       ?.color),
//                             ),
//                             SizedBox(
//                               width: Get.width * 0.68,
//                               child: Text(
//                                 "ត្រីផ្លាធូ យកចេញក្បាល និងពោះ រួចលាងទឹកឱ្យស្អាត។ អាចចំហុយ ឬអាំងត្រីឱ្យឆ្អិន។ ខ្ទឹមស និងម្ទេសចិញ្ច្រាំឱ្យម៉ត់។​ យកកាពិទៅអាំង ឬដុតឱ្យមានក្លិនឈ្ងុយ។ ក្នុងចានធំមួយ ដាក់កាពិ ខ្ទឹមស ម្ទេស ស្ករស ទឹកត្រី និងទឹកក្រូចឆ្មារ រួចកូរឱ្យសព្វចូលគ្នា។ ភ្លក្សរសជាតិ និងកែសម្រួលតាមចំណូលចិត្ត។ ដាក់ត្រីផ្លាធូដែលបានចំហុយ ឬអាំងរួចចូលក្នុងចានទឹកជ្រលក់ រួចលាយថ្នមៗដើម្បីកុំឱ្យត្រីបែក។ ",
//                                 style: TextStyle(
//                                     color: Theme.of(context)
//                                         .textTheme
//                                         .bodyLarge
//                                         ?.color),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       icon: Container(
//                         height: 42,
//                         width: 42,
//                         decoration: BoxDecoration(
//                           color: Colors.green,
//                           borderRadius: BorderRadius.circular(3),
//                         ),
//                         child: Icon(
//                           Icons.person,
//                           size: 20,
//                           color: Colors.white,
//                         ),
//                       ),
//                       position: MarkerPosition.left,
//                     ),
//                   ),
//                 ],
//               )
//             ],
//           );
//         }
//
//         return Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.start,
//           spacing: 20,
//           children: [
//             descriptions(),
//             if (isExpanded)
//               Row(
//                 children: [
//                   SvgPicture.asset(
//                     "assets/icons/Ingredient.svg",
//                     width: 32,
//                     height: 32,
//                   ),
//                   SizedBox(width: 10),
//                   Text(
//                     "detail_ingredient".tr,
//                     style: TextStyle(
//                       fontSize: 22,
//                       color: Theme.of(context).textTheme.titleLarge?.color,
//                     ),
//                   ),
//                 ],
//               ),
//             if (isExpanded)
//               LayoutGrid(
//                 columnSizes: [1.fr, 1.fr],
//                 rowSizes: [
//                   for (int i = 0; i < (ingredientsData.length / 2); i++) auto
//                 ],
//                 rowGap: 30,
//                 gridFit: GridFit.expand,
//                 children: [
//                   ...ingredientsData.map(
//                     (data) => ingredientsItem(
//                       imageURL: data['ImageURL'],
//                       name: data['name'],
//                       quantity: data['quantity'],
//                       unit: data['unit'],
//                     ),
//                   )
//                 ],
//               ),
//             if (isExpanded) SizedBox(height: 5),
//             if (isExpanded) instructions(),
//           ],
//         );
//       }
//
//       return contentSection();
//     }
//
//     Widget rating() {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         spacing: 10,
//         children: [
//           Text(
//             "Rating",
//             style: TextStyle(
//               fontSize: 22,
//               color: Theme.of(context).textTheme.titleLarge?.color,
//             ),
//           ),
//           RatingBar.builder(
//             initialRating: 3,
//             itemCount: 5,
//             itemBuilder: (context, index) {
//               switch (index) {
//                 case 0:
//                   return Icon(
//                     Icons.sentiment_very_dissatisfied,
//                     color: Colors.red,
//                   );
//                 case 1:
//                   return Icon(
//                     Icons.sentiment_dissatisfied,
//                     color: Colors.redAccent,
//                   );
//                 case 2:
//                   return Icon(
//                     Icons.sentiment_neutral,
//                     color: Colors.amber,
//                   );
//                 case 3:
//                   return Icon(
//                     Icons.sentiment_satisfied,
//                     color: Colors.lightGreen,
//                   );
//                 case 4:
//                   return Icon(
//                     Icons.sentiment_very_satisfied,
//                     color: Colors.green,
//                   );
//               }
//
//               return Icon(Icons.sentiment_neutral);
//             },
//             onRatingUpdate: (rating) {
//               throw (rating);
//             },
//           )
//         ],
//       );
//     }
//
//     Widget lowerSection() {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         spacing: 25,
//         children: [
//           Text(
//             "detail_comment".tr,
//             style: TextStyle(fontSize: 18),
//           ),
//           SizedBox(
//             height: Get.height,
//             child: Expanded(
//               child: ListView.separated(
//                 itemBuilder: (context, index) => PisaWidgets.userComment(),
//                 itemCount: 10,
//                 separatorBuilder: (context, index) => SizedBox(
//                   height: 15,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       );
//     }
//
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         spacing: 25,
//         children: [
//           titleSection(),
//           bodySection(),
//           rating(),
//           Divider(),
//           // lowerSection(),
//         ],
//       ),
//     );
//   }
// }
//
// Widget commentwidget(BuildContext context) {
//   final isDarkMode = Theme.of(context).brightness == Brightness.dark;
//
//   return Container(
//     height: 80,
//     decoration: BoxDecoration(
//       color: Theme.of(context).cardColor,
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.05),
//           blurRadius: 8,
//           offset: Offset(0, -2),
//         ),
//       ],
//     ),
//     padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//     child: Row(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         // User Avatar
//         Container(
//           width: 40,
//           height: 40,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: Colors.grey[300],
//             image: DecorationImage(
//               image: NetworkImage('https://i.pravatar.cc/150'),
//               fit: BoxFit.cover,
//             ),
//           ),
//         ),
//         SizedBox(width: 12),
//         // Comment Input Field
//         Expanded(
//           child: Container(
//             padding: EdgeInsets.symmetric(horizontal: 16),
//             decoration: BoxDecoration(
//               color: isDarkMode ? Colors.grey[800] : Colors.grey[100],
//               borderRadius: BorderRadius.circular(24),
//             ),
//             child: TextField(
//               decoration: InputDecoration(
//                 hintText: "detail_comment".tr,
//                 border: InputBorder.none,
//                 hintStyle: TextStyle(
//                   color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
//                 ),
//               ),
//               style: TextStyle(
//                 color: Theme.of(context).textTheme.bodyLarge?.color,
//               ),
//             ),
//           ),
//         ),
//         SizedBox(width: 12),
//         // Send Button
//         Container(
//           width: 40,
//           height: 40,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: AppColor.secondaryColor,
//           ),
//           child: IconButton(
//             icon: Icon(Icons.send_rounded, color: Colors.white, size: 20),
//             onPressed: () {
//               // Handle send comment
//             },
//           ),
//         ),
//       ],
//     ),
//   );
// }
//
// List<Map<String, dynamic>> dataURL = [
//   {
//     "food-01":
//         "https://i.pinimg.com/736x/81/8f/13/818f139c8adae48b010d9e5202348289.jpg"
//   }
// ];
//
// List<Map<String, dynamic>> ingredientsData = [
//   {
//     "ImageURL":
//         "https://lh3.googleusercontent.com/fife/ALs6j_GM9OT9Mq6IW_ea-ZMBD2aaR9rGYh4WZXsrb4e8xPOMWqyIU4EaiAI6xsPO8N3KWm6TEg_Dverza49aT6o82TWp8aur9BwoxqPLp6_qFtUXMC_V_SAnK9j2HO2Ezvya-HK-0yrG-x_DSCwTN9aWVLUpWoAdorqsGJjE4tnM6ZhyVw5KWalSQcKczT41-FlfuRFMLfG08TxMRyJ19EcFbkevoT3w1iCMXpoMQXysdQZsp2YzUgYl5OkTyWLSIgCNLH7X2csSCAmNodMeyVIkAVkk4kettE0lBgNqaWogUR-Wk-S-Ohx7kO8jYLAZsqjtsMSVDyuG2-fXL4UGMDo_OARFlWZ_vP3TB0zzVLFxqAqKFjaxBcK3ZJMWfHGSbZRczkxFqhdi9lpBJWApYjv9D-1yQqJlgfbIuiz4Fwhs_YoEjvhXa83n4Hrl0fuTXLwLqVYlseGstEXtYhfYsNEGYW7p7omOONGjgz2pMsf0U0BMmsI6uxMreR8-SfAXUjAfIx9LF9QI8gXetJ7QfZXzsrUDcupfaRfrOJ83Y1WwKa7b3fJ6LuLpN-WJvdNC6HloIqy5w3AxvwO5hrwkUvnu9nW3yCV1vs7dUY7hP6uzL-X3BwrvVDKOZDk4AcDs-N5Xy0PPsJs7B8H02EhjYvyXAnMqTHdU9LByRNrxMo3EC37Fqzru_fcUb0a3LgiY0JUC_ZzKhfPFI4h0rX2grh2xIGfVgXYMnJo8JVAc3TYRQslyFJHWf12UW8J3YaKprr8TeTK63smpDZRk9I-wmxsbKwV5W3uUOJcEsPk3M3DsroopeCKNFA-nrF-XShSeP8hBOy-McgoNoAj8tsozmJRwRpiWIYIf3Cl8GFeBNpyR6HeQkHcEp-vOV97_iUnw1WiVj8avk2W6ORnpVjJQbWmq91E9FA1AxzJ6Vzj-RNYXcB-gGDJwtYzS2LbV5PXdGcbTnn6tsls2g7JI-IyjwSsxVYWJXkns3RWV5zOtHzmvez7BH5DsGEak0gUJfUEwCe0oCWnLPzpjmfRDDOpP3JWv0zg0LwBDCghe6QRGPsf9lSsf01JFA3NyMbe-NUGJb69OPUIr2zDjDwZ5V9gk0LHaQx7nTG0Qaz50VJk8kSJH40U47GcpKt_-sJbW4M1ayhlHb5JxJWfvR0bGzlFM_yQO2VADYVi5C54m9CFbeQTf5pVgQ_A4JjX0TVvnmCOPLowqZ9HMZ7SF0lVAH7dqTd0pavrDm8Q33eqLUKjoMMP1GhHuSgTvN4RNQvN2NfHBnLWoORAaAdttzpRU_EX-v3-ZAuop2WA9q9Ib24DtaXmqO66v5pMPn6iIUW6vgiF7nl2puDMdhL80R4MAkQM1PmpNHHPUetsNBcBabWYDPW8DEXAdwUyTIs3FTrpDyT7ek4ryr2kuIZPXTl28GBMFkLGujPcCbcG6Si5ZKDDV4w5fLp4p6UUBfPqDo2qPjCta0CiovSQfftL5F8t0aoEsyRFLu_jhfZCztyvm4jJT8gWJnj9bxiR9myL-fmtXGxv2hsOHdT0PFYT69FDxSbRdU60TS9LfDBwm8h0v4xjb410t5V5P9mSnlFp2q20Bg4CtG9IoNQZV-U14aLPMpd_yarPi8wCQzIz77ZbBiTgkKuZeOlGH9mqmTXJgVmUhYaycUsC_X71kztJz_LS_UrhhyHmQxXs-Aw=w1920-h991",
//     "name": "ត្រីផ្លាធូ",
//     "quantity": "៣-៤",
//     "unit": "ក្បាល",
//   },
//   {
//     "ImageURL":
//         "https://lh3.googleusercontent.com/fife/ALs6j_GM9OT9Mq6IW_ea-ZMBD2aaR9rGYh4WZXsrb4e8xPOMWqyIU4EaiAI6xsPO8N3KWm6TEg_Dverza49aT6o82TWp8aur9BwoxqPLp6_qFtUXMC_V_SAnK9j2HO2Ezvya-HK-0yrG-x_DSCwTN9aWVLUpWoAdorqsGJjE4tnM6ZhyVw5KWalSQcKczT41-FlfuRFMLfG08TxMRyJ19EcFbkevoT3w1iCMXpoMQXysdQZsp2YzUgYl5OkTyWLSIgCNLH7X2csSCAmNodMeyVIkAVkk4kettE0lBgNqaWogUR-Wk-S-Ohx7kO8jYLAZsqjtsMSVDyuG2-fXL4UGMDo_OARFlWZ_vP3TB0zzVLFxqAqKFjaxBcK3ZJMWfHGSbZRczkxFqhdi9lpBJWApYjv9D-1yQqJlgfbIuiz4Fwhs_YoEjvhXa83n4Hrl0fuTXLwLqVYlseGstEXtYhfYsNEGYW7p7omOONGjgz2pMsf0U0BMmsI6uxMreR8-SfAXUjAfIx9LF9QI8gXetJ7QfZXzsrUDcupfaRfrOJ83Y1WwKa7b3fJ6LuLpN-WJvdNC6HloIqy5w3AxvwO5hrwkUvnu9nW3yCV1vs7dUY7hP6uzL-X3BwrvVDKOZDk4AcDs-N5Xy0PPsJs7B8H02EhjYvyXAnMqTHdU9LByRNrxMo3EC37Fqzru_fcUb0a3LgiY0JUC_ZzKhfPFI4h0rX2grh2xIGfVgXYMnJo8JVAc3TYRQslyFJHWf12UW8J3YaKprr8TeTK63smpDZRk9I-wmxsbKwV5W3uUOJcEsPk3M3DsroopeCKNFA-nrF-XShSeP8hBOy-McgoNoAj8tsozmJRwRpiWIYIf3Cl8GFeBNpyR6HeQkHcEp-vOV97_iUnw1WiVj8avk2W6ORnpVjJQbWmq91E9FA1AxzJ6Vzj-RNYXcB-gGDJwtYzS2LbV5PXdGcbTnn6tsls2g7JI-IyjwSsxVYWJXkns3RWV5zOtHzmvez7BH5DsGEak0gUJfUEwCe0oCWnLPzpjmfRDDOpP3JWv0zg0LwBDCghe6QRGPsf9lSsf01JFA3NyMbe-NUGJb69OPUIr2zDjDwZ5V9gk0LHaQx7nTG0Qaz50VJk8kSJH40U47GcpKt_-sJbW4M1ayhlHb5JxJWfvR0bGzlFM_yQO2VADYVi5C54m9CFbeQTf5pVgQ_A4JjX0TVvnmCOPLowqZ9HMZ7SF0lVAH7dqTd0pavrDm8Q33eqLUKjoMMP1GhHuSgTvN4RNQvN2NfHBnLWoORAaAdttzpRU_EX-v3-ZAuop2WA9q9Ib24DtaXmqO66v5pMPn6iIUW6vgiF7nl2puDMdhL80R4MAkQM1PmpNHHPUetsNBcBabWYDPW8DEXAdwUyTIs3FTrpDyT7ek4ryr2kuIZPXTl28GBMFkLGujPcCbcG6Si5ZKDDV4w5fLp4p6UUBfPqDo2qPjCta0CiovSQfftL5F8t0aoEsyRFLu_jhfZCztyvm4jJT8gWJnj9bxiR9myL-fmtXGxv2hsOHdT0PFYT69FDxSbRdU60TS9LfDBwm8h0v4xjb410t5V5P9mSnlFp2q20Bg4CtG9IoNQZV-U14aLPMpd_yarPi8wCQzIz77ZbBiTgkKuZeOlGH9mqmTXJgVmUhYaycUsC_X71kztJz_LS_UrhhyHmQxXs-Aw=w1920-h991",
//     "name": "ត្រីផ្លាធូ",
//     "quantity": "៣-៤",
//     "unit": "ក្បាល",
//   },
//   {
//     "ImageURL":
//         "https://lh3.googleusercontent.com/fife/ALs6j_GM9OT9Mq6IW_ea-ZMBD2aaR9rGYh4WZXsrb4e8xPOMWqyIU4EaiAI6xsPO8N3KWm6TEg_Dverza49aT6o82TWp8aur9BwoxqPLp6_qFtUXMC_V_SAnK9j2HO2Ezvya-HK-0yrG-x_DSCwTN9aWVLUpWoAdorqsGJjE4tnM6ZhyVw5KWalSQcKczT41-FlfuRFMLfG08TxMRyJ19EcFbkevoT3w1iCMXpoMQXysdQZsp2YzUgYl5OkTyWLSIgCNLH7X2csSCAmNodMeyVIkAVkk4kettE0lBgNqaWogUR-Wk-S-Ohx7kO8jYLAZsqjtsMSVDyuG2-fXL4UGMDo_OARFlWZ_vP3TB0zzVLFxqAqKFjaxBcK3ZJMWfHGSbZRczkxFqhdi9lpBJWApYjv9D-1yQqJlgfbIuiz4Fwhs_YoEjvhXa83n4Hrl0fuTXLwLqVYlseGstEXtYhfYsNEGYW7p7omOONGjgz2pMsf0U0BMmsI6uxMreR8-SfAXUjAfIx9LF9QI8gXetJ7QfZXzsrUDcupfaRfrOJ83Y1WwKa7b3fJ6LuLpN-WJvdNC6HloIqy5w3AxvwO5hrwkUvnu9nW3yCV1vs7dUY7hP6uzL-X3BwrvVDKOZDk4AcDs-N5Xy0PPsJs7B8H02EhjYvyXAnMqTHdU9LByRNrxMo3EC37Fqzru_fcUb0a3LgiY0JUC_ZzKhfPFI4h0rX2grh2xIGfVgXYMnJo8JVAc3TYRQslyFJHWf12UW8J3YaKprr8TeTK63smpDZRk9I-wmxsbKwV5W3uUOJcEsPk3M3DsroopeCKNFA-nrF-XShSeP8hBOy-McgoNoAj8tsozmJRwRpiWIYIf3Cl8GFeBNpyR6HeQkHcEp-vOV97_iUnw1WiVj8avk2W6ORnpVjJQbWmq91E9FA1AxzJ6Vzj-RNYXcB-gGDJwtYzS2LbV5PXdGcbTnn6tsls2g7JI-IyjwSsxVYWJXkns3RWV5zOtHzmvez7BH5DsGEak0gUJfUEwCe0oCWnLPzpjmfRDDOpP3JWv0zg0LwBDCghe6QRGPsf9lSsf01JFA3NyMbe-NUGJb69OPUIr2zDjDwZ5V9gk0LHaQx7nTG0Qaz50VJk8kSJH40U47GcpKt_-sJbW4M1ayhlHb5JxJWfvR0bGzlFM_yQO2VADYVi5C54m9CFbeQTf5pVgQ_A4JjX0TVvnmCOPLowqZ9HMZ7SF0lVAH7dqTd0pavrDm8Q33eqLUKjoMMP1GhHuSgTvN4RNQvN2NfHBnLWoORAaAdttzpRU_EX-v3-ZAuop2WA9q9Ib24DtaXmqO66v5pMPn6iIUW6vgiF7nl2puDMdhL80R4MAkQM1PmpNHHPUetsNBcBabWYDPW8DEXAdwUyTIs3FTrpDyT7ek4ryr2kuIZPXTl28GBMFkLGujPcCbcG6Si5ZKDDV4w5fLp4p6UUBfPqDo2qPjCta0CiovSQfftL5F8t0aoEsyRFLu_jhfZCztyvm4jJT8gWJnj9bxiR9myL-fmtXGxv2hsOHdT0PFYT69FDxSbRdU60TS9LfDBwm8h0v4xjb410t5V5P9mSnlFp2q20Bg4CtG9IoNQZV-U14aLPMpd_yarPi8wCQzIz77ZbBiTgkKuZeOlGH9mqmTXJgVmUhYaycUsC_X71kztJz_LS_UrhhyHmQxXs-Aw=w1920-h991",
//     "name": "ត្រីផ្លាធូ",
//     "quantity": "៣-៤",
//     "unit": "ក្បាល",
//   },
//   {
//     "ImageURL":
//         "https://lh3.googleusercontent.com/fife/ALs6j_GM9OT9Mq6IW_ea-ZMBD2aaR9rGYh4WZXsrb4e8xPOMWqyIU4EaiAI6xsPO8N3KWm6TEg_Dverza49aT6o82TWp8aur9BwoxqPLp6_qFtUXMC_V_SAnK9j2HO2Ezvya-HK-0yrG-x_DSCwTN9aWVLUpWoAdorqsGJjE4tnM6ZhyVw5KWalSQcKczT41-FlfuRFMLfG08TxMRyJ19EcFbkevoT3w1iCMXpoMQXysdQZsp2YzUgYl5OkTyWLSIgCNLH7X2csSCAmNodMeyVIkAVkk4kettE0lBgNqaWogUR-Wk-S-Ohx7kO8jYLAZsqjtsMSVDyuG2-fXL4UGMDo_OARFlWZ_vP3TB0zzVLFxqAqKFjaxBcK3ZJMWfHGSbZRczkxFqhdi9lpBJWApYjv9D-1yQqJlgfbIuiz4Fwhs_YoEjvhXa83n4Hrl0fuTXLwLqVYlseGstEXtYhfYsNEGYW7p7omOONGjgz2pMsf0U0BMmsI6uxMreR8-SfAXUjAfIx9LF9QI8gXetJ7QfZXzsrUDcupfaRfrOJ83Y1WwKa7b3fJ6LuLpN-WJvdNC6HloIqy5w3AxvwO5hrwkUvnu9nW3yCV1vs7dUY7hP6uzL-X3BwrvVDKOZDk4AcDs-N5Xy0PPsJs7B8H02EhjYvyXAnMqTHdU9LByRNrxMo3EC37Fqzru_fcUb0a3LgiY0JUC_ZzKhfPFI4h0rX2grh2xIGfVgXYMnJo8JVAc3TYRQslyFJHWf12UW8J3YaKprr8TeTK63smpDZRk9I-wmxsbKwV5W3uUOJcEsPk3M3DsroopeCKNFA-nrF-XShSeP8hBOy-McgoNoAj8tsozmJRwRpiWIYIf3Cl8GFeBNpyR6HeQkHcEp-vOV97_iUnw1WiVj8avk2W6ORnpVjJQbWmq91E9FA1AxzJ6Vzj-RNYXcB-gGDJwtYzS2LbV5PXdGcbTnn6tsls2g7JI-IyjwSsxVYWJXkns3RWV5zOtHzmvez7BH5DsGEak0gUJfUEwCe0oCWnLPzpjmfRDDOpP3JWv0zg0LwBDCghe6QRGPsf9lSsf01JFA3NyMbe-NUGJb69OPUIr2zDjDwZ5V9gk0LHaQx7nTG0Qaz50VJk8kSJH40U47GcpKt_-sJbW4M1ayhlHb5JxJWfvR0bGzlFM_yQO2VADYVi5C54m9CFbeQTf5pVgQ_A4JjX0TVvnmCOPLowqZ9HMZ7SF0lVAH7dqTd0pavrDm8Q33eqLUKjoMMP1GhHuSgTvN4RNQvN2NfHBnLWoORAaAdttzpRU_EX-v3-ZAuop2WA9q9Ib24DtaXmqO66v5pMPn6iIUW6vgiF7nl2puDMdhL80R4MAkQM1PmpNHHPUetsNBcBabWYDPW8DEXAdwUyTIs3FTrpDyT7ek4ryr2kuIZPXTl28GBMFkLGujPcCbcG6Si5ZKDDV4w5fLp4p6UUBfPqDo2qPjCta0CiovSQfftL5F8t0aoEsyRFLu_jhfZCztyvm4jJT8gWJnj9bxiR9myL-fmtXGxv2hsOHdT0PFYT69FDxSbRdU60TS9LfDBwm8h0v4xjb410t5V5P9mSnlFp2q20Bg4CtG9IoNQZV-U14aLPMpd_yarPi8wCQzIz77ZbBiTgkKuZeOlGH9mqmTXJgVmUhYaycUsC_X71kztJz_LS_UrhhyHmQxXs-Aw=w1920-h991",
//     "name": "ត្រីផ្លាធូ",
//     "quantity": "៣-៤",
//     "unit": "ក្បាល",
//   }
// ];
