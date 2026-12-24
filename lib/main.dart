import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/config/app_env.dart';
import 'package:pisa/core/controllers/app_controller.dart';
import 'package:pisa/core/network/api_client.dart';
import 'package:pisa/core/routes/app_pages.dart';
import 'package:pisa/core/routes/app_routes.dart';
import 'package:pisa/core/services/firebase_messaging_service.dart';
import 'package:pisa/core/services/local_notification_service.dart';
import 'package:pisa/core/theme/app_theme.dart';
import 'package:pisa/core/theme/theme_controller.dart';
import 'package:pisa/core/translations/app_translations.dart';
import 'package:pisa/features/auth/presentation/bindings/auth_binding.dart';
import 'package:pisa/features/favorites/data/repositories/favorite_repository_impl.dart';
import 'package:pisa/features/favorites/domain/repositories/favorite_repository.dart';
import 'package:pisa/features/favorites/presentation/controllers/favorite_controller.dart';
import 'package:pisa/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:pisa/features/notifications/domain/repositories/notification_repository.dart';
import 'package:pisa/features/notifications/presentation/controllers/notification_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppEnv.load();
  await _initFirebaseSafely();
  await LocalNotificationService.instance.initialize();
  await ApiClient.instance.loadToken();

  final themeController = Get.put(ThemeController(), permanent: true);
  await themeController.loadPreferences();

  Get.put(AppController(), permanent: true);
  AuthBinding().dependencies();

  Get.put<FavoriteRepository>(FavoriteRepositoryImpl(), permanent: true);
  Get.put(
    FavoriteController(repository: Get.find<FavoriteRepository>()),
    permanent: true,
  );

  Get.put<NotificationRepository>(
    NotificationRepositoryImpl(),
    permanent: true,
  );
  Get.put(
    NotificationController(repository: Get.find<NotificationRepository>()),
    permanent: true,
  );

  runApp(const PisaApp());
}

Future<void> _initFirebaseSafely() async {
  try {
    await Firebase.initializeApp();
    await FirebaseMessagingService.instance.initialize();
  } catch (e) {
    debugPrint('Firebase initialization skipped: $e');
  }
}

class PisaApp extends StatelessWidget {
  const PisaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Obx(() {
      final activeLocale = themeController.locale.value;
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'PISA',
        themeMode: themeController.themeMode.value,
        theme: AppTheme.light(activeLocale),
        darkTheme: AppTheme.dark(activeLocale),
        translations: AppTranslations(),
        locale: activeLocale,
        fallbackLocale: AppLanguage.english.locale,
        initialRoute: AppRoutes.splash,
        getPages: AppPages.pages,
      );
    });
  }
}
