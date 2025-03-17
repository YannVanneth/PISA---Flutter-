import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/controller/theme_controller.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/routes/screen_routes.dart';
import 'package:pisa/translations/pisa_localizations.dart';

void main() {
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
        debugShowCheckedModeBanner: false,
        title: 'PISA App',
        themeMode: themeController.themeMode.value,
        theme: ThemeData(
          primaryColor: AppColor.secondaryColor,
          scaffoldBackgroundColor: AppColor.primaryColor,
          appBarTheme: AppBarTheme(
            backgroundColor: AppColor.secondaryColor,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
          colorScheme: ColorScheme.light(
            primary: AppColor.secondaryColor,
            secondary: AppColor.tertiaryColor,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.secondaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        darkTheme: ThemeData.dark().copyWith(
          primaryColor: AppColor.secondaryColor,
          scaffoldBackgroundColor: Colors.black,
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
          colorScheme: ColorScheme.dark(
            primary: AppColor.secondaryColor,
            secondary: AppColor.tertiaryColor,
            surface: const Color(0xFF121212),
            background: Colors.black,
          ),
          cardColor: const Color(0xFF121212),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.secondaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          dialogBackgroundColor: Colors.black,
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            backgroundColor: Colors.black,
          ),
        ),
        translations: PISATranslations(),
        locale: PISATranslations.locale,
        initialRoute: RoutesName.boardingone,
        getPages: appRoutes,
      ),
    );
  }
}

class PISAappController extends GetxController {
  final _connectivity = Connectivity();
  final isConnected = false.obs;

  @override
  void onInit() {
    super.onInit();
    _connectivity.onConnectivityChanged.listen(_updateConnectivityStatus);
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
}

// void main() => runApp(const MyApp());
