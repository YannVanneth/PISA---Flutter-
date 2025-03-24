import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:pisa/controller/theme_controller.dart';
import 'package:pisa/core/constants/pisa_server.dart';
import 'package:pisa/core/constants/pisa_theme.dart';
import 'package:pisa/features/notification/controller/notification_controller.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/routes/screen_routes.dart';
import 'package:pisa/translations/pisa_localizations.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

Future main() async {
  await dotenv.load(fileName: ".env");

  Get.put(PISAappController(), permanent: true);
  Get.put(NotificationController(), permanent: true); // Co

  runApp(const PISAapp());
  Get.lazyPut(
    () => ThemeController(),
  );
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
  final pusher = PusherChannelsFlutter.getInstance();

  @override
  void onInit() {
    super.onInit();
    _connectivity.onConnectivityChanged.listen(_updateConnectivityStatus);
    _initDeepLinks();
    initPusher();
  }

  @override
  void onClose() {
    _linkSubscription?.cancel();
    PisaServer().unsubscribe('users');
    pusher.disconnect();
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
      Get.key.currentState?.pushReplacementNamed(
        uri.path,
      );
    }
  }

  void initPusher() async {
    try {
      await PisaServer().initPusher();
    } catch (e) {
      print('Error decoding event data: $e');
    }
  }
}
