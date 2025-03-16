import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WishListHelper extends GetxService{
  late SharedPreferences _prefs;
  var wishlist = <String>[].obs;

  Future<WishListHelper> init() async {
    _prefs = await SharedPreferences.getInstance();
    loadWishlist();
    return this;
  }

  void addToWishlist(String product) {
    if (!wishlist.contains(product)) {
      wishlist.add(product);
      saveWishlist();
    }
  }
  void saveWishlist() {
    _prefs.setString('wishlist', jsonEncode(wishlist));
  }
  void loadWishlist() {
    String? storedWishlist = _prefs.getString('wishlist');
    if (storedWishlist != null) {
      wishlist.assignAll(List<String>.from(jsonDecode(storedWishlist)));
    }
  }
}