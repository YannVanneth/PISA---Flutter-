import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:pisa/controller/theme_controller.dart';
import 'package:pisa/core/constants/pisa_theme.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/routes/screen_routes.dart';
import 'package:pisa/translations/pisa_localizations.dart';

Future main() async {
  await dotenv.load(fileName: ".env");
  runApp(const PISAapp());
  Get.put<PISAappController>(PISAappController(), permanent: true);
  Get.lazyPut(
    () => ThemeController(),
  );
}

class PISAapp extends StatelessWidget {
  const PISAapp({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PISAappController>();
    final themeController = Get.find<ThemeController>();

    return Obx(
      () => GetMaterialApp(
        key: Get.key,
        debugShowCheckedModeBanner: false,
        title: 'PISA App',
        themeMode: themeController.themeMode.value,
        theme: PisaTheme.lightTheme,
        darkTheme: PisaTheme.darkTheme,
        translations: PISATranslations(),
        locale: PISATranslations.locale,
        initialRoute: RoutesName.splashScreen,
        getPages: appRoutes,
      ),
    );
  }
}

class PISAappController extends GetxController {
  final _connectivity = Connectivity();
  final isConnected = false.obs;
  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;
  final GlobalKey<NavigatorState> navigatorKey = Get.key;

  @override
  void onInit() {
    super.onInit();
    _connectivity.onConnectivityChanged.listen(_updateConnectivityStatus);
    _initDeepLinks();
  }

  @override
  void onClose() {
    _linkSubscription?.cancel();
    super.onClose();
  }

  void _updateConnectivityStatus(List<ConnectivityResult> connectivity) {
    if (connectivity.contains(ConnectivityResult.none)) {
      Get.snackbar(
        "No Internet Connection",
        "Please check your internet connection",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: Duration(days: 1),
      );
      isConnected(false);
    } else {
      Get.snackbar(
        "Internet Connection",
        "You are now connected to the internet",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      isConnected(true);
      Get.closeCurrentSnackbar();
    }
  }

  void _initDeepLinks() async {
    final Uri? initialLink = await _appLinks.getInitialLink();
    if (initialLink != null) {
      _handleDeepLink(initialLink);
    } else {
      Get.offAllNamed(RoutesName.splashScreen);
    }

    _linkSubscription = _appLinks.uriLinkStream.listen((Uri uri) {
      _handleDeepLink(uri);
    }, onError: (err) {
      print("Deep link error: $err");
    });
  }

  void _handleDeepLink(Uri uri) {
    if (uri.host == "open") {
      navigatorKey.currentState?.pushReplacementNamed(
        uri.path,
      );
    }
  }
}
