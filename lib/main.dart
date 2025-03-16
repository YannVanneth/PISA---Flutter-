import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/routes/screen_routes.dart';
import 'package:pisa/translations/pisa_localizations.dart';

import 'core/constants/pisa_theme.dart';

void main() {
  runApp(const PISAapp());
  Get.put<PISAappController>(PISAappController(), permanent: true);
}

class PISAapp extends StatelessWidget {
  const PISAapp({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PISAappController>();

    return Obx(
      () => MaterialApp(
        home: Scaffold(
          body: Stack(
            children: [
              GetMaterialApp(
                theme: PisaTheme.lightTheme,
                darkTheme: PisaTheme.darkTheme,
                themeMode: PisaTheme.themeMode,
                translations: PISATranslations(),
                locale: PISATranslations.locale,
                initialRoute: RoutesName.boardingone,
                getPages: appRoutes,
              ),
              if (!controller.isConnected.value)
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: Colors.black.withOpacity(0.5),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(),
                    ],
                  ),
                ),
            ],
          ),
        ),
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
