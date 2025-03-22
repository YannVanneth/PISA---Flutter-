import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_server.dart';

enum SearchType { recipe, category, ingredient, all }

class SearchDataController extends GetxController {
  var imgurl =
      "https://mysiemreaptours.com/wp-content/uploads/2024/08/15-Must-Try-Khmer-Recipes-That-Will-Make-Your-Taste-Buds-Dance.jpg"
          .obs;
  var title = "ឆាឡុកឡាក់".obs;
  var padding = 16.0.obs;
  var searchlist = [].obs;
  var serverSearch = PisaServer();
  var isloading = false.obs;
  var searchText = TextEditingController();
  FocusNode focusNode = FocusNode();
  Timer? _debounce;
  SearchType currentSearchType = SearchType.all;
  var selectedCategoryIndex = 0.obs;
  bool isSelected = false;
  var ingredientList = <dynamic>[].obs;

  @override
  void onInit() {
    super.onInit();
    searchText.addListener(_onSearchTextChanged);
  }

  @override
  void onClose() {
    searchText.removeListener(_onSearchTextChanged);
    searchText.dispose();
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    super.onClose();
  }

  // This function is called when the search text changes
  void _onSearchTextChanged() {
    if (_debounce?.isActive ?? false)
      _debounce?.cancel(); // Cancel previous debounce
    _debounce = Timer(const Duration(milliseconds: 20), () {
      if (searchText.text.isEmpty) {
        searchlist.clear();
        return;
      }
      switch (currentSearchType) {
        case SearchType.all:
          performSearchByAll();
          break;

        case SearchType.recipe:
          performSearchByRecipes();
          break;

        case SearchType.category:
          performSearchByCategory();
          break;

        case SearchType.ingredient:
          performSearchByIngredient();
          break;

        default:
          // Fallback if no case matches
          print("Unknown SearchType");
          break;
      }
      // performSearchByRecipes();
    });
  }

  void onCategorySelected(int index) {
    selectedCategoryIndex.value = index;

    switch (index) {
      case 0:
        currentSearchType = SearchType.all;
        break;
      case 1:
        currentSearchType = SearchType.recipe;
        break;
      case 2:
        currentSearchType = SearchType.category;
        break;
      default:
        currentSearchType = SearchType.category;
    }
    _onSearchTextChanged();

    print('Selected Index $currentSearchType');
  }

  void performSearchByRecipes() async {
    isloading.value = true;

    try {
      var response = await serverSearch.dio
          .get("${serverSearch.baseURL}/v1/search/recipes", queryParameters: {
        'recipeName': searchText.text,
      });
      if (response.statusCode == 200) {
        if (response.data.isEmpty) {
          searchlist.clear();
        } else {
          searchlist.value = response.data;
        }
      } else {
        Get.snackbar('Error', 'No results found');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch data');
      print('Dio error: $e');
    } finally {
      isloading.value = false;
    }
  }

  void performSearchByCategory() async {
    isloading.value = true;

    try {
      var response = await serverSearch.dio.get(
          "${serverSearch.baseURL}/v1/search/categoryies",
          queryParameters: {
            'category': searchText.text,
          });
      if (response.statusCode == 200) {
        if (response.data.isEmpty) {
          searchlist.clear();
        } else {
          searchlist.value = response.data;
        }
      } else {
        Get.snackbar('Error', 'No results found');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch data');
      print('Dio error: $e');
    } finally {
      isloading.value = false;
    }
  }

  void performSearchByIngredient() async {
    isloading.value = true;

    try {
      // Split searchText into list (e.g., comma-separated)
      List<String> ingredientsList = searchText.text
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();

      if (ingredientsList.isEmpty) {
        searchlist.clear();
        isloading.value = false;
        return;
      }

      var response = await serverSearch.dio.get(
        "${serverSearch.baseURL}/v1/search/ingredients",
        queryParameters: {
          'ingredients': ingredientsList,
        },
      );

      if (response.statusCode == 200) {
        if (response.data.isEmpty) {
          searchlist.clear();
        } else {
          searchlist.value = response.data;
        }
      } else {
        Get.snackbar('Error', 'No results found');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch data');
      print('Dio error: $e');
    } finally {
      isloading.value = false;
    }
  }

  void performSearchByAll() async {
    isloading.value = true;

    try {
      var response = await serverSearch.dio.get(
        "${serverSearch.baseURL}/v1/search",
        queryParameters: {
          'ingredients': searchText.text,
        },
      );

      if (response.statusCode == 200) {
        if (response.data.isEmpty) {
          searchlist.clear();
          Get.snackbar('Info', 'No recipes found');
        } else {
          searchlist.value = response.data;
        }
      } else {
        Get.snackbar('Error', 'No results found');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch data');
      print('Dio error: $e');
    } finally {
      isloading.value = false;
    }
  }
  void performGetAllIngredients() async {
    isloading.value = true;

    try {
      var response = await serverSearch.dio.get(
        "${serverSearch.baseURL}/v1/ingredients",
      );

      if (response.statusCode == 200) {
        if (response.data.isEmpty) {
          ingredientList.clear();
          Get.snackbar('Info', 'No ingredients found');
        } else {
          ingredientList.value = response.data;
        }
      } else {
        Get.snackbar('Error', 'Failed to fetch ingredients');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch ingredients');
      print('Dio error: $e');
    } finally {
      isloading.value = false;
    }
  }

}
