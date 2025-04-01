// detail_controller.dart
import 'package:get/get.dart';
import 'package:pisa/translations/pisa_localizations.dart';
import '../../../core/models/recipes_model.dart';

// import '../../home_screen/model/recipe_model.dart';

class DetailController extends GetxController {
  final Rx<RecipeModel?> recipe = Rx<RecipeModel?>(null);
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;
  final RxBool isExpanded = false.obs;
  final RxInt selectedRating = 0.obs;
  late final RecipeModel arguments;
  var isEnglish = false.obs;

  @override
  void onInit() {
    super.onInit();
    arguments = Get.arguments as RecipeModel;
    _loadRecipeData();
    checkLanguage();
  }

  void toggleExpanded() {
    isExpanded.value = !isExpanded.value;
  }

  void _loadRecipeData() {
    try {
      recipe.value = arguments;
      isLoading.value = false;
    } catch (e) {
      errorMessage.value = 'Failed to load recipe: ${e.toString()}';
      isLoading.value = false;
      Future.delayed(const Duration(seconds: 2), () => Get.back());
    }
  }

  void checkLanguage() {
    if (PISATranslations.locale == Language.english.lang) {
      isEnglish.value = true;
    } else {
      isEnglish.value = false;
    }

    String getTitle(bool isEnglish) {
      if (recipe.value == null) return isEnglish ? 'No title' : 'គ្មានចំណងជើង';
      return isEnglish
          ? recipe.value!.recipesTitleEn
          : recipe.value!.recipesTitleKm;
    }

    String getDescription(bool isEnglish) {
      if (recipe.value == null)
        return isEnglish ? 'No description' : 'គ្មានការពិពណ៌នា';
      return isEnglish
          ? recipe.value!.recipesDescriptionEn
          : recipe.value!.recipesDescriptionKm;
    }
  }
}
