import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_server.dart';
import 'package:pisa/features/home_screen/controller/home_controller.dart';
import 'package:pisa/features/home_screen/model/recipe_model.dart';
import 'package:pisa/features/home_screen/model/user_model.dart';
import 'package:pisa/routes/app_routes.dart';

import '../../../core/models/category_model.dart';
import '../../home_screen/model/ingredients_model.dart';

enum SearchType { recipe, category, ingredient, all }

class SearchDataController extends GetxController {
  // UI Related Observables
  final imgurl = RxString("https://example.com/default-image.jpg");
  final title = RxString("Default Title");
  final padding = RxDouble(16.0);
  final searchlist = RxList<dynamic>([]);
  final isloading = RxBool(false);
  final selectedCategoryIndex = RxInt(0);
  final selectedValue = RxString('');
  final recipesList = RxList<dynamic>([]);
  final ingredientList = RxList<IngredientsModel>([]);
  final categoryList = RxList<CategoryModel>([]);
  final selectedIngredients = RxList<IngredientsModel>([]);
  final categorySelected = RxList<CategoryModel>([]);

  // Controllers and Focus
  final searchText = TextEditingController();
  final FocusNode focusNode = FocusNode();

  // Search Configuration
  final serverSearch = PisaServer();
  SearchType currentSearchType = SearchType.all;
  Timer? _debounce;
  CancelToken? _currentCancelToken;

  //ingredient time
  Timer? _searchDebounceTimer;
  final _searchDebounceDuration = const Duration(milliseconds: 200);

  //category time
  Timer? _categorySearchTimer;
  final _searchDelay = const Duration(milliseconds: 200);
  Timer? _searchTimer;

  int _retryCount = 0;

  late final UserModel account;

  bool isInitialized = true;

  // Dio Client with optimized configuration
  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
    persistentConnection: true,
  ));

  @override
  void onInit() {
    super.onInit();
    account = Get.arguments as UserModel;
    searchText.addListener(_onSearchTextChanged);
    _initializeData();
    _onSearchEmpty();
  }

  @override
  void onClose() {
    searchText.removeListener(_onSearchTextChanged);
    _debounce?.cancel();
    _currentCancelToken?.cancel();
    _categorySearchTimer?.cancel();
    searchText.dispose();
    focusNode.dispose();
    super.onClose();
  }

  Future<void> _initializeData() async {
    await Future.wait([
      fetchIngredients(),
      getAllCategory(),
    ]);
  }

  void navigateToDetail(RecipeModel recipe, UserModel account) {
    try {
      Get.toNamed(RoutesName.details, arguments: {
        'recipe': recipe.toJson(),
        'account': account.toJson(),
      });
    } catch (e) {
      print("navigate error $e");
    }
  }

  void _onSearchEmpty() async {
    if (isInitialized) {
      searchlist.value =
          (await Get.find<HomeController>().fetchRecipesForPage(1))
              .toList()
              .map(
                (e) => e.toJson(),
              )
              .toList();
      isInitialized = false;
    }
  }

  void _onSearchTextChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (searchText.text.isEmpty) {
        searchlist.clear();
        isInitialized = true;
        _onSearchEmpty();

        return;
      }
      _cancelPendingRequests();
      _performSearchBasedOnType();
    });
  }

  void _cancelPendingRequests() {
    _currentCancelToken?.cancel();
    _currentCancelToken = CancelToken();
  }

  void _performSearchBasedOnType() {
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
    }
  }

  Future<bool> isConnected() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }

  void onCategorySelected(int index) {
    selectedCategoryIndex.value = index;
    currentSearchType = switch (index) {
      0 => SearchType.all,
      1 => SearchType.recipe,
      2 => SearchType.category,
      _ => SearchType.all,
    };
    _onSearchTextChanged();
  }

  Future<void> performSearchByAll() async {
    _searchTimer?.cancel();
    _currentCancelToken?.cancel();
    _currentCancelToken = CancelToken();

    final queryText = searchText.text.trim();

    if (queryText.isEmpty || queryText.length < 2) {
      searchlist.clear();
      return;
    }

    _searchTimer = Timer(_searchDelay, () async {
      if (isloading.value) return;
      isloading.value = true;

      try {
        final response = await serverSearch.dio.get(
          "${serverSearch.baseURL}/v1/search",
          queryParameters: {'ingredients': queryText},
          cancelToken: _currentCancelToken,
          options: Options(
            headers: {
              HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
            },
            responseType: ResponseType.json,
            validateStatus: (status) => true,
          ),
        );

        if (response.statusCode == 200) {
          await _handleResponse(response, queryText);
        } else {
          throw Exception('API returned ${response.statusCode}');
        }
      } on DioException catch (e) {
        if (e.type != DioExceptionType.cancel) {
          _handleDioError(e, queryText);
        }
      } finally {
        isloading.value = false;
      }
    });
  }

  Future<void> _handleResponse(response, String queryText) async {
    if (response.statusCode == 200) {
      try {
        final data = await compute(_parseResponseData, response.data);
        if (data.isNotEmpty) {
          searchlist.assignAll(data);
        } else {
          searchlist.clear();
        }
      } catch (e) {
        searchlist.clear();
      }
    } else {
      searchlist.clear();
    }
  }

  static List<dynamic> _parseResponseData(dynamic data) {
    if (data is! List || data.isEmpty) return [];

    final uniqueData = <dynamic>[];
    final uniqueIds = <int>{};

    for (var recipe in data.cast<Map<String, dynamic>>()) {
      final recipesId = recipe['recipes_id'];
      if (!uniqueIds.contains(recipesId)) {
        uniqueData.add(recipe);
        uniqueIds.add(recipesId);
      }
    }
    return uniqueData;
  }

  void _handleDioError(DioException e, String queryText) {
    searchlist.clear();

    if (_retryCount < 2 && e.type != DioExceptionType.cancel) {
      _retryCount++;
      Future.delayed(const Duration(seconds: 1), () => performSearchByAll());
      return;
    }

    final errorMsg = switch (e.type) {
      DioExceptionType.connectionTimeout => 'Connection timeout',
      DioExceptionType.sendTimeout => 'Send timeout',
      DioExceptionType.receiveTimeout => 'Receive timeout',
      DioExceptionType.connectionError => 'No internet connection',
      DioExceptionType.badResponse => 'Server error: ${e.response?.statusCode}',
      DioExceptionType.cancel => 'Request cancelled',
      _ => 'Failed to search for "$queryText"',
    };

    if (e.type != DioExceptionType.cancel) {
      print("Error $errorMsg");
    }
  }

  Future<void> performSearchByRecipes() async {
    // Cancel any pending search
    _categorySearchTimer?.cancel();
    _currentCancelToken?.cancel();
    _currentCancelToken = CancelToken();

    final queryText = searchText.text.trim();
    if (queryText.isEmpty) {
      searchlist.clear();
      return;
    }

    // Set up new delayed search
    _categorySearchTimer = Timer(_searchDelay, () async {
      if (isloading.value) return;
      isloading.value = true;

      try {
        final response = await _dio.get(
          "${serverSearch.baseURL}/v1/search/recipes",
          queryParameters: {'recipeName': queryText},
          cancelToken: _currentCancelToken,
          options: Options(
            headers: {
              HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
            },
          ),
        );

        await _handleResponse(response, queryText);
      } on DioException catch (e) {
        _handleDioError(e, queryText);
      } finally {
        isloading.value = false;
      }
    });
  }

  Future<void> performSearchByCategory() async {
    _categorySearchTimer?.cancel();
    _currentCancelToken?.cancel();
    _currentCancelToken = CancelToken();

    // Set up new delayed search
    _categorySearchTimer = Timer(_searchDelay, () async {
      if (isloading.value) return;
      isloading.value = true;

      try {
        final response = await _dio.get(
          "${serverSearch.baseURL}/v1/search/categoryies",
          queryParameters: {'category': selectedValue.value},
          cancelToken: _currentCancelToken,
          options: Options(
            headers: {
              HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
            },
          ),
        );
        if (response.statusCode == 200) {
          searchlist.assignAll((response.data as List?)
                  ?.map((item) => item as Map<String, dynamic>)
                  .toList() ??
              []);
        } else if (response.statusCode == 404) {
          searchlist.clear();
        }
      } on DioException catch (e) {
        if (e.type != DioExceptionType.cancel) {
          print('error ${e.message}');
        }
      } finally {
        isloading.value = false;
      }
    });
  }

  Future<void> performSearchByIngredient() async {
    // 1. Cancel previous timer and request
    _searchDebounceTimer?.cancel();
    _currentCancelToken?.cancel();
    _currentCancelToken = CancelToken();

    // 2. Start new debounce timer
    _searchDebounceTimer = Timer(_searchDebounceDuration, () async {
      if (isloading.value) return;
      isloading.value = true;

      try {
        final ingredientsList = selectedIngredients
            .where(
                (ingredient) => ingredient.ingredientsNameEn.trim().isNotEmpty)
            .map((ingredient) => ingredient.ingredientsNameEn.trim())
            .toList();

        if (ingredientsList.isEmpty) {
          searchlist.clear();
          return;
        }

        final response = await _dio.get(
          "${serverSearch.baseURL}/v1/search/ingredients",
          queryParameters: {'ingredients': ingredientsList},
          cancelToken: _currentCancelToken,
          options: Options(
            headers: {
              HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
            },
          ),
        );

        if (response.statusCode == 200) {
          searchlist.assignAll((response.data as List? ?? []));
        }
      } on DioException catch (e) {
        print('Faild to search ingredient $e');
      } finally {
        isloading.value = false;
      }
    });
  }

  Future<void> fetchIngredients() async {
    isloading.value = true; // Start loading
    try {
      final response = await _dio.get(
        "${serverSearch.baseURL}/v1/ingredients",
        cancelToken: _currentCancelToken,
        options: Options(
          headers: {
            HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
          },
        ),
      );

      if (response.statusCode == 200 && response.data is List) {
        final data = response.data as List;
        final tempList = <IngredientsModel>[];
        final uniqueNames = <String>{};

        for (var json in data.cast<Map<String, dynamic>>()) {
          final ingredient = IngredientsModel.fromJson(json);
          final uniqueKey =
              '${ingredient.ingredientsNameEn}|${ingredient.ingredientsNameKm}';
          if (uniqueNames.add(uniqueKey)) {
            tempList.add(ingredient);
          }
        }

        ingredientList.assignAll(tempList);
      }
    } on DioException catch (e) {
      if (e.type != DioExceptionType.cancel) {
        print('Failed to load ingredients --------------');
      }
    } finally {
      isloading.value = false;
    }
  }

  Future<void> getAllCategory() async {
    isloading.value = true;
    try {
      final response = await _dio.get(
        "${serverSearch.baseURL}/v1/recipeCategories",
        cancelToken: _currentCancelToken,
        options: Options(
          headers: {
            HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
          },
        ),
      );

      if (response.statusCode == 200 && response.data is List) {
        final data = response.data as List;
        final tempList = <CategoryModel>[];
        final uniqueNames = <String>{};

        for (var json in data.cast<Map<String, dynamic>>()) {
          final category = CategoryModel.fromJson(json);
          final uniqueKey =
              '${category.recipeCategoriesEn}|${category.recipeCategoriesKm}';
          if (uniqueNames.add(uniqueKey)) {
            tempList.add(category);
          }
        }

        categoryList.assignAll(tempList);
      }
    } on DioException catch (e) {
      if (e.type != DioExceptionType.cancel) {
        print('Failed to load categories---------------');
      }
    } finally {
      isloading.value = false;
    }
  }
}
