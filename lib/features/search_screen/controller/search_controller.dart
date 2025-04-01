import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_server.dart';
import '../../../core/models/category_model.dart';
import '../../home_screen/model/ingredients_model.dart';

enum SearchType { recipe, category, ingredient, all }

class LRUCache<K, V> {
  final int maxSize;
  final LinkedHashMap<K, V> _cache = LinkedHashMap();

  LRUCache({required this.maxSize});

  bool containsKey(K key) => _cache.containsValue(key);

  V? operator [](K key) {
    final value = _cache.remove(key);
    if (value != null) {
      _cache[key] = value;
    }
    return value;
  }

  void operator []=(K key, V value) {
    _cache[key] = value;
    if (_cache.length > maxSize) {
      _cache.remove(_cache.keys.first);
    }
  }

  void clear() => _cache.clear();
}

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

  // Cache and State Management
  final _searchCache = LRUCache<String, List<dynamic>>(maxSize: 20);
  String? _lastSuccessfulQuery;
  int _retryCount = 0;

  // Dio Client with optimized configuration
  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
    persistentConnection: true,
  ));

  @override
  void onInit() {
    super.onInit();
    searchText.addListener(_onSearchTextChanged);
    _initializeData();
  }

  @override
  void onClose() {
    searchText.removeListener(_onSearchTextChanged);
    _debounce?.cancel();
    _currentCancelToken?.cancel();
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

  void _onSearchTextChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (searchText.text.isEmpty) {
        searchlist.clear();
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
    if (isloading.value) return;

    final queryText = searchText.text.trim();
    if (queryText.isEmpty || queryText.length < 2) {
      searchlist.clear();
      return;
    }

    if (_searchCache.containsKey(queryText)) {
      searchlist.assignAll(_searchCache[queryText]!);
      return;
    }

    if (_lastSuccessfulQuery == queryText) return;

    isloading.value = true;
    _retryCount = 0;

    try {
      final response = await serverSearch.dio.get(
        "${serverSearch.baseURL}/v1/search/ingredients",
        queryParameters: {'ingredients': queryText},
        cancelToken: _currentCancelToken,
      );
      print("API Response: ${response.data}");


      await _handleResponse(response, queryText);
      _retryCount = 0;
    } on DioException catch (e) {
      _handleDioError(e, queryText);
    } on TimeoutException catch (_) {
      _handleTimeout(queryText);
    } catch (e) {
      _handleGenericError(e, queryText);
    } finally {
      isloading.value = false;
    }
  }

  Future<void> _handleResponse(response, String queryText) async {
    if (response.statusCode == 200) {
      try {
        final data = await compute(_parseResponseData, response.data);
        print("Parsed Data: $data");
        if (data.isNotEmpty) {
          searchlist.assignAll(data);
        } else {
          searchlist.clear();
        }
      } catch (e) {
        print('Data parsing error: $e');
        searchlist.clear();
      }
    } else {
      searchlist.clear();
    }
  }


  static List<dynamic> _parseResponseData(dynamic data) {
    print("Raw Data Before Parsing: $data");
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
    print("Filtered Unique Data: $uniqueData");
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
      Get.snackbar('Error', errorMsg);
    }
  }

  void _handleTimeout(String queryText) {
    searchlist.clear();
    if (_retryCount < 2) {
      _retryCount++;
      Future.delayed(const Duration(seconds: 1), () => performSearchByAll());
    } else {
      Get.snackbar('Error', 'Request timed out');
    }
  }

  void _handleGenericError(dynamic e, String queryText) {
    searchlist.clear();
    Get.snackbar('Error', 'An unexpected error occurred');
  }

  Future<void> performSearchByRecipes() async {
    if (isloading.value) return;

    final queryText = searchText.text.trim();
    if (queryText.isEmpty) {
      searchlist.clear();
      return;
    }

    isloading.value = true;

    try {
      final response = await _dio.get(
        "${serverSearch.baseURL}/v1/search/recipes",
        queryParameters: {'recipeName': queryText},
        cancelToken: _currentCancelToken,
      );

      await _handleResponse(response, queryText);
    } on DioException catch (e) {
      _handleDioError(e, queryText);
    } finally {
      isloading.value = false;
    }
  }

  Future<void> performSearchByCategory() async {
    if (isloading.value) return;

    isloading.value = true;

    try {
      final response = await _dio.get(
        "${serverSearch.baseURL}/v1/search/categoryies",
        queryParameters: {'category': selectedValue.value},
        cancelToken: _currentCancelToken,
      );

      if (response.statusCode == 200) {
        searchlist.assignAll(response.data ?? []);
      }
    } on DioException catch (e) {
      _handleCategorySearchError(e);
    } finally {
      isloading.value = false;
    }
  }

  void _handleCategorySearchError(DioException e) {
    searchlist.clear();
    if (e.type != DioExceptionType.cancel) {
      Get.snackbar('Error', 'Failed to search categories');
    }
  }

  Future<void> performSearchByIngredient() async {
    if (isloading.value) return;

    isloading.value = true;

    try {
      final ingredientsList = selectedIngredients
          .where((ingredient) => ingredient.ingredientsNameEn.trim().isNotEmpty)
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
      );

      if (response.statusCode == 200) {
        searchlist.assignAll(response.data ?? []);
      }
    } on DioException catch (e) {
      if (e.type != DioExceptionType.cancel) {
        Get.snackbar('Error', 'Failed to search by ingredients');
      }
    } finally {
      isloading.value = false;
    }
  }

  Future<void> fetchIngredients() async {
    try {
      final response = await _dio.get(
        "${serverSearch.baseURL}/v1/ingredients",
        cancelToken: _currentCancelToken,
      );

      if (response.statusCode == 200) {
        ingredientList.assignAll(
          (response.data as List).map((json) => IngredientsModel.fromJson(json)).toList(),
        );
      }
    } on DioException catch (e) {
      if (e.type != DioExceptionType.cancel) {
        Get.snackbar("Error", "Failed to load ingredients");
      }
    }
  }

  Future<void> getAllCategory() async {
    isloading.value = true;
    try {
      final response = await _dio.get(
        "${serverSearch.baseURL}/v1/recipeCategories",
        cancelToken: _currentCancelToken,
      );

      if (response.statusCode == 200 && response.data is List) {
        final data = response.data as List;
        final tempList = <CategoryModel>[];
        final uniqueNames = <String>{};

        for (var json in data.cast<Map<String, dynamic>>()) {
          final category = CategoryModel.fromJson(json);
          final uniqueKey = '${category.recipeCategoriesEn}|${category.recipeCategoriesKm}';
          if (uniqueNames.add(uniqueKey)) {
            tempList.add(category);
          }
        }

        categoryList.assignAll(tempList);
      }
    } on DioException catch (e) {
      if (e.type != DioExceptionType.cancel) {
        Get.snackbar('Error', 'Failed to load categories');
      }
    } finally {
      isloading.value = false;
    }
  }
}