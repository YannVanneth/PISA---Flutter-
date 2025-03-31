import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_server.dart';
import 'package:pisa/features/notification/controller/notification_controller.dart';

import '../../../routes/app_routes.dart';
import '../model/recipe_model.dart';
import '../model/user_model.dart';

class HomeController extends GetxController {
  var imgurl =
      "https://i.pinimg.com/736x/88/aa/9c/88aa9c78a8c4704bea98e776fdb32863.jpg"
          .obs;
  var title = "ឆាឡុកឡាក់".obs;
  final greeting = "អរុណសួស្តី".obs;
  final unReadNotification = 0.obs;
  final List<RecipeModel> popularRecipes = <RecipeModel>[].obs;

  var soupRecipes = <RecipeModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  final hasError = false.obs;

  final RxList<RecipeModel> recipes = <RecipeModel>[].obs;

  final isLoadingMore = false.obs;
  int currentPage = 1;
  final int perPage = 10;
  final hasMore = true.obs;

  var isEnglish = false.obs;

  var homeServer = PisaServer();

  @override
  void onInit() {
    super.onInit();
    greetingTime();
    loadRecipes();
    loadPopular();
  }

  Future<void> loadPopular() async {
    final response =
        await PisaServer().dio.get('${PisaServer().baseURL}/v1/recipes');
    if (response.statusCode == 200) {
      final data = List<RecipeModel>.from(
          response.data.map((x) => RecipeModel.fromJson(x)));

      popularRecipes.addAll(data);
    }
    update();
  }

  Future<void> updateUnReadNotification() async {
    unReadNotification(
        Get.find<NotificationController>().countUnreadNotifications());
  }

  void greetingTime() {
    var time = DateTime.now().hour;
    if (time >= 6 && time < 12) {
      greeting('HomeScreen_Good_Morning'.tr);
    } else if (time >= 12 && time < 18) {
      greeting('HomeScreen_Good_Afternoon'.tr);
    } else if (time >= 18 && time < 21) {
      greeting('HomeScreen_Good_Evening'.tr);
    } else {
      greeting('HomeScreen_Good_Night'.tr);
    }
  }

  Future<void> loadRecipes({bool loadMore = false}) async {
    try {
      if (isLoading.value ||
          (loadMore && (!hasMore.value || isLoadingMore.value))) {
        return;
      }

      loadMore ? isLoadingMore(true) : isLoading(true);

      if (!loadMore) {
        currentPage = 1;
        hasMore(true);
      }

      final response = await homeServer.dio.get(
        '${homeServer.baseURL}/v1/recipes',
        queryParameters: {
          'page': currentPage,
          'per_page': perPage,
        },
        options: Options(
          receiveTimeout: const Duration(seconds: 15),
          sendTimeout: const Duration(seconds: 15),
        ),
      );

      if (response.statusCode == 200) {
        print("Data Response ${response.data}");
        final responseData = response.data['data'] as List; // Assuming Laravel pagination format
//         final responseData =
//             response.data['data'] as List; // Assuming Laravel pagination format
        final meta = response.data['meta'];
        print("Data Response ${meta}");
        final newRecipes = responseData
            .map((item) => RecipeModel.fromJson(item))
            .where((recipe) => recipe.recipesId != 0)
            .toList();

        // Update pagination info
        hasMore(meta['current_page'] < meta['last_page']);

        if (loadMore) {
          recipes.addAll(newRecipes);
          currentPage++;
        } else {
          recipes.assignAll(newRecipes);
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        // Handle empty results gracefully
        if (!loadMore) {
          recipes.clear();
        }
        hasMore(false);
      } else {
        errorMessage(e.message ?? 'Unknown error occurred');
        hasError(true);
      }
      if (loadMore) currentPage--;
    } finally {
      isLoading(false);
      isLoadingMore(false);
    }
  }

  Future<void> loadMoreRecipes() async {
    await loadRecipes(loadMore: true);
  }

  Future<void> refreshRecipes() async {
    await loadRecipes();
  }

  void navigateToDetail(RecipeModel recipe, UserModel account) {
    Get.toNamed(RoutesName.details, arguments: {
      'recipe': recipe.toJson(),
      'account': account.toJson(),
    });
  }
}
