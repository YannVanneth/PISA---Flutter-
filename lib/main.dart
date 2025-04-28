import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:pisa/controller/theme_controller.dart';
import 'package:pisa/core/constants/pisa_server.dart';
import 'package:pisa/core/constants/pisa_theme.dart';
import 'package:pisa/core/service/firebase_service.dart';
import 'package:pisa/features/details/controller/detail_screen_controller.dart';
import 'package:pisa/features/favorite_screen/controller/favorite_controller.dart';
import 'package:pisa/features/filter_screen/controller/filter_controller.dart';
import 'package:pisa/features/notification/controller/notification_controller.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/routes/screen_routes.dart';
import 'package:pisa/translations/pisa_localizations.dart';

import 'core/utils/pisa_notification.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await Firebase.initializeApp();
  await FirebaseService().initNotification();

  await PisaNotification().initializeLocalNotifications();
  await PisaServer().loadToken();
  await PisaServer().interceptor();

  print('AUTH TOKEN : ${PisaServer.token}');
  Get.put(PISAappController(), permanent: true);
  Get.put(NotificationController(), permanent: true);
  Get.put(FavoriteController(), permanent: true);
  Get.lazyPut(() => FilterController());
  Get.lazyPut(
    () => ThemeController(),
  );
  runApp(PISAapp());
}

class PISAapp extends StatelessWidget {
  const PISAapp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    return Obx(
      () => GetMaterialApp(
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
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      isConnected(false);
    } else {
      Get.snackbar(
        "Internet Connection",
        "You are now connected to the internet",
        snackPosition: SnackPosition.TOP,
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
      Get.key.currentState?.pushReplacementNamed(
        uri.path,
      );
    }
  }
}
