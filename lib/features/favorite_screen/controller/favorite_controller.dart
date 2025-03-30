import 'package:get/get.dart';

import '../../../core/constants/pisa_server.dart';

class FavoriteController extends GetxController {
  var imageUrl =
      'https://www.siemreap.net/wp-content/uploads/2023/05/Butterfly-Pea-Restaurant.jpeg.webp'
          .obs;
  var name = 'អាម៉ុកត្រីផ្លាធូ'.obs;
  var padding = 16.0.obs;
  var description =
      'មុខម្ហូបដែលមានរស់ជាតិឈ្ងុយឆ្ងាញ់មួយនៅក្នុងប្រទេសកម្ពុជា'.obs;
  var serverFavorite = PisaServer();
  var isLoading = false.obs;

  Future<void> addToFavorite({
    required int recipesId,
    required int profileId,
  }) async {
    try {
      isLoading(true);

      final response = await serverFavorite.dio.post(
        "${serverFavorite.baseURL}/v1/favorite",
        data: {
          "recipes_id": recipesId,
          "profile_id": profileId,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar(
          'Success'.tr,
          'Added to favorites successfully'.tr,
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        throw Exception('Failed to add to favorites');
      }
    } catch (e) {
      Get.snackbar(
        'Error'.tr,
        'Failed to add to favorites: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading(false);
    }
  }
  Future<void> removeFavorite({
    required int recipesId,
    required int profileId,
  }) async {
    try {
      final response = await serverFavorite.dio.delete(
        '${serverFavorite.baseURL}/favorite/remove',
        queryParameters: {
          'recipes_id': recipesId,
          'profile_id': profileId,
        },
      );

      if (response.statusCode == 200) {
        Get.snackbar(
          'Success',
          'Removed from favorites',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to remove favorite: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
