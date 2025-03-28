import 'package:cached_network_image/cached_network_image.dart';
import 'package:choice/choice.dart';
import 'package:filter_list/filter_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:multiple_search_selection/multiple_search_selection.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/features/search_screen/controller/search_controller.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/widgets/pisa_food_item_card.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';

import '../../core/models/Ingredient_models.dart';
import '../../core/models/category_model.dart';
import '../../core/models/recipes_model.dart';
import '../../data/search_category.dart';
import '../../translations/pisa_localizations.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDarkMode = brightness == Brightness.dark;
    return GetBuilder<SearchDataController>(
      init: SearchDataController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(),
        body: SafeArea(
            child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SizedBox(
                height: 20,
              ),
              _searchField(),
              SizedBox(
                height: 20,
              ),
              SizedBox(
                height: 30,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(width: 15),
                    scrollDirection: Axis.horizontal,
                    itemCount: search_category.length,
                    itemBuilder: (context, index) {
                      var item = search_category[index];
                      return builItemCategory(item, controller, index);
                    },
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Expanded(
                child: Obx(() {
                  if (controller.isloading.value) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (controller.searchlist.isEmpty) {
                    return _notFound();
                  }
                  return ListView.separated(
                    itemCount: controller.searchlist.length,
                    itemBuilder: (context, index) {
                      RecipeModel recipeItem =
                          RecipeModel.fromJson(controller.searchlist[index]);
                      String recipestitle;
                      if (PISATranslations.locale == Language.english.lang) {
                        recipestitle = recipeItem.recipesTitleEn;
                      } else {
                        recipestitle = recipeItem.recipesTitleKm;
                      }

                      return PisaFoodItemCard(
                        name: recipestitle,
                        duration: 10,
                        rating: 4.5,
                        imageUrl: recipeItem.recipesImageURL.first,
                        onTap: () {
                          Get.toNamed(RoutesName.details);
                        },
                        heroTag: 'heroTag_$index',
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(
                        height: 10,
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        )),
      ),
    );
  }

  Widget builItemCategory(var item, var controller, int index) {
    final brightness = Theme.of(context).brightness;
    final isDarkMode = brightness == Brightness.dark;
    return Bounceable(
      scaleFactor: 0.6,
      onTap: () {
        controller.selectedCategoryIndex.value = index;
        controller.onCategorySelected(index);
        if (controller.selectedCategoryIndex.value == 2) {
          // controller.searchText.clear();
          openCategoryDialog();
        }
      },
      child: Obx(() {
        bool isSelected = controller.selectedCategoryIndex.value == index;

        return Container(
          padding: EdgeInsets.symmetric(horizontal: controller.padding.value),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            border: Border.all(
              color: isSelected
                  ? (isDarkMode
                      ? AppColor.secondaryColor
                      : AppColor.secondaryColor)
                  : (isDarkMode
                      ? AppColor.primaryColor
                      : AppColor.textSecondaryColor),
              width: 1,
            ),
          ),
          child: Center(
            child: Text(
              PISATranslations.locale == Language.english.lang
                  ? item['name_en'] ?? ''
                  : item['name_km'] ?? '',
              style: TextStyle(
                color: isSelected
                    ? (isDarkMode
                        ? AppColor.secondaryColor
                        : AppColor.secondaryColor)
                    : (isDarkMode
                        ? AppColor.primaryColor
                        : AppColor.textSecondaryColor),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _notFound() {
    final brightness = Theme.of(context).brightness;
    final isDarkMode = brightness == Brightness.dark;
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 15,
        children: [
          SvgPicture.asset(
            'assets/icons/search.svg',
            height: 64,
            width: 64,
            colorFilter: ColorFilter.mode(
                isDarkMode
                    ? AppColor.textPrimaryColor
                    : AppColor.secondaryColor,
                BlendMode.srcIn),
          ),
          Text(
            'search_not_found'.tr,
            style: TextStyle(
              color: isDarkMode
                  ? AppColor.textPrimaryColor
                  : AppColor.secondaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _searchField() {
    final brightness = Theme.of(context).brightness;
    final isDarkMode = brightness == Brightness.dark;
    var controller = Get.find<SearchDataController>();

    return Hero(
      tag: 'search_field',
      child: Material(
        type: MaterialType.transparency,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            spacing: 5,
            children: [
              Expanded(
                child: TextField(
                  controller: controller.searchText,
                  autofocus: true,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : AppColor.secondaryColor,
                  ),
                  decoration: InputDecoration(
                    hintText: 'search_hint'.tr,
                    hintStyle: TextStyle(
                      color: isDarkMode
                          ? Colors.grey[400]
                          : AppColor.textSecondaryColor,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      weight: 0.1,
                      color: isDarkMode ? Colors.grey[400] : null,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: isDarkMode
                            ? Colors.grey[600]!
                            : AppColor.texttieraryColor,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: isDarkMode
                            ? Colors.grey[600]!
                            : AppColor.texttieraryColor,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    filled: true,
                    fillColor:
                        isDarkMode ? Colors.grey[800] : AppColor.primaryColor,
                  ),
                ),
              ),
              Bounceable(
                scaleFactor: 0.8,
                onTap: () {
                  controller.searchText.clear();
                  openFilterDialog();
                },
                child: Icon(
                  Icons.filter_list,
                  size: 32,
                  color: isDarkMode
                      ? AppColor.primaryColor
                      : AppColor.secondaryColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget listCardItem(SearchDataController controller) {
    return Bounceable(
      onTap: () {
        Get.toNamed(RoutesName.details);
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: AppColor.texttieraryColor.withOpacity(0.02),
        ),
        width: Get.width,
        height: Get.height * 0.1,
        child: Row(
          spacing: 16,
          children: [
            SizedBox(
              height: Get.height * 0.1,
              width: Get.width * 0.2,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Image.network(
                  controller.imgurl.value,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: 5,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 5,
                children: [
                  Text(
                    controller.title.value,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColor.secondaryColor,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.alarm,
                        color: AppColor.textSecondaryColor,
                        size: 14,
                      ),
                      Text(
                        " រយៈពេល 10 នាទី",
                        style: TextStyle(
                          color: AppColor.textSecondaryColor,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: Color(0xFFFCD400),
                        size: 14,
                      ),
                      Text(
                        "4.5",
                        style: TextStyle(
                          color: AppColor.textSecondaryColor,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void openFilterDialog() async {
    final brightness = Theme.of(context).brightness;
    final isDarkMode = brightness == Brightness.dark;
    var controller = Get.find<SearchDataController>();
    final isKhmer = PISATranslations.locale == Language.khmer.lang;
    if (controller.ingredientList.isEmpty) {
      await Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );
      await controller.fetchIngredients();
      if (Get.isDialogOpen!) Get.back();
    }
    await FilterListDialog.display<IngredientModel>(
      context,
      listData: controller.ingredientList,
      selectedListData: controller.selectedIngredients,
      choiceChipLabel: (ingredient) => isKhmer
          ? ingredient!.ingredientsNameKm
          : ingredient!.ingredientsNameEn,
      validateSelectedItem: (list, val) => list!.contains(val),
      onItemSearch: (ingredient, query) {
        return isKhmer
            ? ingredient.ingredientsNameKm
                .toLowerCase()
                .contains(query.toLowerCase())
            : ingredient.ingredientsNameEn
                .toLowerCase()
                .contains(query.toLowerCase());
      },
      onApplyButtonClick: (list) {
        controller.selectedIngredients.value = List.from(list!);
        controller.performSearchByIngredient();
        Get.back();
      },
      applyButtonText: 'filter_apply'.tr,
      resetButtonText: 'filter_Reset'.tr,
      allButtonText: 'filter_all'.tr,
      themeData: FilterListThemeData(
        context,
        backgroundColor:
            isDarkMode ? AppColor.backgrounddark : AppColor.primaryColor,
        choiceChipTheme: ChoiceChipThemeData(
          selectedBackgroundColor: AppColor.secondaryColor,
          selectedTextStyle: TextStyle(
            color: isDarkMode
                ? AppColor.textSecondaryColor
                : AppColor.primaryColor,
          ),
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: isDarkMode
                  ? AppColor.texttieraryColor
                  : AppColor.texttieraryColor,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: TextStyle(
            color: isDarkMode ? AppColor.textDark : AppColor.textSecondaryColor,
          ),
        ),
        headerTheme: HeaderThemeData(
          closeIconColor:
              isDarkMode ? AppColor.primaryColor : AppColor.secondaryColor,
          searchFieldIconColor: isDarkMode
              ? AppColor.textPrimaryColor
              : AppColor.textSecondaryColor,
          backgroundColor:
              isDarkMode ? AppColor.backgrounddark : AppColor.primaryColor,
          searchFieldHintTextStyle: TextStyle(
            color: isDarkMode
                ? AppColor.textPrimaryColor
                : AppColor.textSecondaryColor,
          ),
          searchFieldInputBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: isDarkMode ? AppColor.texttieraryColor : AppColor.textDark,
            ),
            borderRadius: BorderRadius.circular(30),
          ),
          searchFieldBackgroundColor: isDarkMode
              ? AppColor.texttieraryColor
              : AppColor.texttieraryColor,
          searchFieldHintText: 'filter_search'.tr,
        ),
        controlButtonBarTheme: ControlButtonBarThemeData(
          context,
          backgroundColor:
              isDarkMode ? AppColor.backButton : AppColor.primaryColor,
          margin: EdgeInsets.only(top: 64, bottom: 16),
          controlButtonTheme: ControlButtonThemeData(
            textStyle: TextStyle(
              color:
                  isDarkMode ? AppColor.primaryColor : AppColor.secondaryColor,
            ),
            primaryButtonTextStyle: TextStyle(
              color:
                  isDarkMode ? AppColor.primaryColor : AppColor.secondaryColor,
            ),
          ),
        ),
      ),
    );
  }

  void openCategoryDialog() async {
    var controller = Get.find<SearchDataController>();

    try {
      await WoltModalSheet.show(
        context: Get.context!,
        pageListBuilder: (modalSheetContext) => [
          WoltModalSheetPage(
            hasSabGradient: false,
            stickyActionBar: Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                onPressed: Navigator.of(modalSheetContext).pop,
                child: SizedBox(
                  height: 48,
                  width: Get.width,
                  child: Center(
                    child: Text('category_cancel'.tr),
                  ),
                ),
              ),
            ),
            topBarTitle: Text(
              'select_category'.tr,
              style: Theme.of(modalSheetContext).textTheme.titleSmall,
            ),
            isTopBarLayerAlwaysVisible: true,
            trailingNavBarWidget: IconButton(
              padding: const EdgeInsets.all(16),
              icon: const Icon(Icons.close),
              onPressed: Get.back,
            ),
            child: Obx(() {
              if(controller.categoryList.isEmpty){
                return Center(child: CircularProgressIndicator());
              }
              List<CategoryModel> choices = controller.categoryList.value;
              return Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 70),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: choices.map((category) {
                    String selectedCategory =
                        PISATranslations.locale == Language.khmer.lang
                            ? category.recipeCategoriesKm
                            : category.recipeCategoriesEn;

                    return ChoiceChip(
                      selected:
                          controller.selectedValue.value == selectedCategory,
                      onSelected: (selected) {
                        if (selected) {
                          controller.selectedValue.value = selectedCategory;
                          controller.searchText.value =
                              TextEditingValue(text: selectedCategory);
                        }
                        Navigator.of(modalSheetContext).pop();
                      },
                      label: Text(selectedCategory),
                    );
                  }).toList(),
                ),
              );
            }),
          ),
        ],
      );
    } catch (e, s) {
      print(s);
    }
  }

  List<String> carousel = [
    "https://i.pinimg.com/736x/a5/ca/8b/a5ca8b9e87534889376785579a280c32.jpg",
    "https://i.pinimg.com/736x/aa/8f/6a/aa8f6ac5e9494aaeba3362e286d0a1fd.jpg",
    "https://i.pinimg.com/736x/e0/f3/8d/e0f38d50bff326447e931b35e3aaba0c.jpg",
  ];
}
