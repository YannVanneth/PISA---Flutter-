// // detail_controller.dart
// import 'package:flutter/cupertino.dart';
// import 'package:get/get.dart';
// import 'package:pisa/translations/pisa_localizations.dart';
//
// import '../../../core/constants/pisa_server.dart';
// import '../../../core/models/recipes_model.dart';
// import '../../home_screen/model/user_model.dart';
// import '../model/comment_model.dart';
//
// // import '../../home_screen/model/recipe_model.dart';
//
// class DetailController extends GetxController {
//   // final Rx<RecipeModel?> recipe = Rx<RecipeModel?>(null);
//   final RxBool isLoading = true.obs;
//   final RxString errorMessage = ''.obs;
//   final RxBool isExpanded = false.obs;
//   final RxInt selectedRating = 0.obs;
//   late final RecipeModel arguments;
//   var isEnglish = false.obs;
//   var commentList = <CommentModel>[].obs;
//   final commentController = TextEditingController().obs;
//   final isReplying = false.obs;
//   final index = 0.obs;
//   late final RecipeModel recipe;
//   late final UserModel account;
//   final recipeRating = 0.0.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     recipe =
//         RecipeModel.fromJson(Get.arguments['recipe'] as Map<String, dynamic>);
//     account =
//         UserModel.fromJson(Get.arguments['account'] as Map<String, dynamic>);
//     loadComments();
//     arguments = Get.arguments as RecipeModel;
//     _loadRecipeData();
//     checkLanguage();
//   }
//
//   void toggleExpanded() {
//     isExpanded.value = !isExpanded.value;
//   }
//
//   void _loadRecipeData() {
//     try {
//       recipe = arguments;
//       isLoading.value = false;
//     } catch (e) {
//       errorMessage.value = 'Failed to load recipe: ${e.toString()}';
//       isLoading.value = false;
//       Future.delayed(const Duration(seconds: 2), () => Get.back());
//     }
//   }
//
//   void checkLanguage() {
//     if (PISATranslations.locale == Language.english.lang) {
//       isEnglish.value = true;
//     } else {
//       isEnglish.value = false;
//     }
//
//     String getTitle(bool isEnglish) {
//       if (recipe.isNull) return isEnglish ? 'No title' : 'គ្មានចំណងជើង';
//       return isEnglish ? recipe.recipesTitleEn : recipe.recipesTitleKm;
//     }
//
//     String getDescription(bool isEnglish) {
//       if (recipe.isNull) {
//         return isEnglish ? 'No description' : 'គ្មានការពិពណ៌នា';
//       }
//       return isEnglish
//           ? recipe.recipesDescriptionEn
//           : recipe.recipesDescriptionKm;
//     }
//   }
//
//   Future<void> loadComments() async {
//     try {
//       final comment = await PisaServer()
//           .dio
//           .get('${PisaServer().baseURL}/v1/comment/index', queryParameters: {
//         'recipes_id': recipe.recipesId,
//       });
//
//       if (comment.statusCode == 200) {
//         final decode = (comment.data['data'] as List)
//             .map(
//               (e) => CommentModel.fromJson(e),
//             )
//             .toList();
//         commentList.addAll(decode);
//       }
//     } catch (e) {
//       print(e);
//     }
//     update();
//   }
//
//   void handleUserReaction(int index) {
//     commentList[index].isLiked = !commentList[index].isLiked;
//     update();
//   }
//
//   void handleUserReply(int index) {
//     commentController.value.text = '';
//     // commentController.value.text = '@${commentList[index].username} ';
//     isReplying.value = true;
//     this.index.value = index;
//     update();
//   }
//
//   void handleUserReplySent(int index, CommentModel comment) async {
//     if (isReplying.value) {
//       commentList[index].replies.add(comment);
//       isReplying.value = false;
//     } else {
//       commentList.add(comment);
//
//       await PisaServer().dio.post(
//           '${PisaServer().baseURL}/v1/comment/handleComment',
//           data: comment.toJson());
//     }
//
//     commentController.value.text = '';
//     update();
//   }
//
//   void handleUserReplyCancel() {
//     commentController.value.text = '';
//     isReplying.value = false;
//     update();
//   }
//
//   void handleRating(double rating) {
//     recipeRating.value = rating;
//     update();
//   }
// }
