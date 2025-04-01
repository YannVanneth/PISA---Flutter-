import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_server.dart';

class FavoriteController extends GetxController {
  var isFav = false.obs;
  var favoriteServer = PisaServer();

  Future<void> toggleFavorite(int recipeId, int profileId) async {
    try {
      var response = await favoriteServer.dio.post(
        "${favoriteServer.baseURL}/v1/favorite",
        data: {
          'recipe_id': recipeId,
          'profile_id': profileId,
        },
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        isFav.value = !isFav.value;
      } else {
        print("Error: ${response.data}");
      }
    } catch (e) {
      print("Exception: $e");
    }
  }
}
