part of 'app_assets.dart';

class AssetPath {
  const AssetPath._();

  static String gif(String assetName) => 'assets/gif/$assetName';
  static String icon(String assetName) => 'assets/icon/$assetName';
  static String icons(String assetName) => 'assets/icons/$assetName';
  static String imagesBoarding(String assetName) => 'assets/images/boarding/$assetName';
}

abstract class _AssetManagerContext {
  _Gif gif = _Gif();
  _Icon icon = _Icon();
  _Icons icons = _Icons();
  _ImagesBoarding imagesBoarding = _ImagesBoarding();
}

class _Gif {
  final String error404 = AssetPath.gif("error404.gif");
  final List<String> values = const [
    "assets/gif/error404.gif",
  ];
}

class _Icon {
  final String pisaLogo = AssetPath.icon("PISA - Logo.png");
  final List<String> values = const [
    "assets/icon/PISA - Logo.png",
  ];
}

class _Icons {
  final String antLogo = AssetPath.icons("ANT_logo.svg");
  final String cbrdLogo = AssetPath.icons("CBRD_logo.svg");
  final String frame6842 = AssetPath.icons("Frame 6842.svg");
  final String ingredient = AssetPath.icons("Ingredient.svg");
  final String mptcLogo = AssetPath.icons("MPTC_logo.svg");
  final String pisaLogo = AssetPath.icons("PISA_logo.svg");
  final String account = AssetPath.icons("account.svg");
  final String arrowNext = AssetPath.icons("arrow_next.svg");
  final String arrowback = AssetPath.icons("arrowback.svg");
  final String arrowdown = AssetPath.icons("arrowdown.svg");
  final String arrowright = AssetPath.icons("arrowright.svg");
  final String arrowup = AssetPath.icons("arrowup.svg");
  final String backArrow = AssetPath.icons("back_arrow.svg");
  final String bakery = AssetPath.icons("bakery.svg");
  final String cart = AssetPath.icons("cart.svg");
  final String comentFill = AssetPath.icons("coment_fill.svg");
  final String comentOutLine = AssetPath.icons("coment_out_line.svg");
  final String email = AssetPath.icons("email.svg");
  final String facebook = AssetPath.icons("facebook.svg");
  final String favouriteFill = AssetPath.icons("favourite_fill.svg");
  final String favouriteOutLine = AssetPath.icons("favourite_out_line.svg");
  final String fry = AssetPath.icons("fry.svg");
  final String google = AssetPath.icons("google.svg");
  final String grill = AssetPath.icons("grill.svg");
  final String group = AssetPath.icons("group.svg");
  final String heart = AssetPath.icons("heart.svg");
  final String home = AssetPath.icons("home.svg");
  final String iconCooking = AssetPath.icons("icon-cooking.svg");
  final String iconfilter = AssetPath.icons("iconfilter.svg");
  final String noProfile = AssetPath.icons("no_profile.svg");
  final String notVisible = AssetPath.icons("not-visible.svg");
  final String others = AssetPath.icons("others.svg");
  final String password = AssetPath.icons("password.svg");
  final String sartOutLine = AssetPath.icons("sart_out_line.svg");
  final String search = AssetPath.icons("search.svg");
  final String send = AssetPath.icons("send.svg");
  final String setting = AssetPath.icons("setting.svg");
  final String soup = AssetPath.icons("soup.svg");
  final String starFill = AssetPath.icons("star_fill.svg");
  final String trash = AssetPath.icons("trash.svg");
  final String username = AssetPath.icons("username.svg");
  final String visible = AssetPath.icons("visible.svg");
  final List<String> values = const [
    "assets/icons/ANT_logo.svg",
    "assets/icons/CBRD_logo.svg",
    "assets/icons/Frame 6842.svg",
    "assets/icons/Ingredient.svg",
    "assets/icons/MPTC_logo.svg",
    "assets/icons/PISA_logo.svg",
    "assets/icons/account.svg",
    "assets/icons/arrow_next.svg",
    "assets/icons/arrowback.svg",
    "assets/icons/arrowdown.svg",
    "assets/icons/arrowright.svg",
    "assets/icons/arrowup.svg",
    "assets/icons/back_arrow.svg",
    "assets/icons/bakery.svg",
    "assets/icons/cart.svg",
    "assets/icons/coment_fill.svg",
    "assets/icons/coment_out_line.svg",
    "assets/icons/email.svg",
    "assets/icons/facebook.svg",
    "assets/icons/favourite_fill.svg",
    "assets/icons/favourite_out_line.svg",
    "assets/icons/fry.svg",
    "assets/icons/google.svg",
    "assets/icons/grill.svg",
    "assets/icons/group.svg",
    "assets/icons/heart.svg",
    "assets/icons/home.svg",
    "assets/icons/icon-cooking.svg",
    "assets/icons/iconfilter.svg",
    "assets/icons/no_profile.svg",
    "assets/icons/not-visible.svg",
    "assets/icons/others.svg",
    "assets/icons/password.svg",
    "assets/icons/sart_out_line.svg",
    "assets/icons/search.svg",
    "assets/icons/send.svg",
    "assets/icons/setting.svg",
    "assets/icons/soup.svg",
    "assets/icons/star_fill.svg",
    "assets/icons/trash.svg",
    "assets/icons/username.svg",
    "assets/icons/visible.svg",
  ];
}

class _ImagesBoarding {
  final String connectwithothercheft = AssetPath.imagesBoarding("connectWithOtherCheft.png");
  final String discover = AssetPath.imagesBoarding("discover.png");
  final List<String> values = const [
    "assets/images/boarding/connectWithOtherCheft.png",
    "assets/images/boarding/discover.png",
  ];
}

