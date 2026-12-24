import 'package:get/get.dart';
import 'package:pisa/core/routes/app_routes.dart';
import 'package:pisa/features/auth/presentation/bindings/auth_binding.dart';
import 'package:pisa/features/auth/presentation/pages/login_page.dart';
import 'package:pisa/features/auth/presentation/pages/otp_page.dart';
import 'package:pisa/features/auth/presentation/pages/register_page.dart';
import 'package:pisa/features/auth/presentation/pages/update_password_page.dart';
import 'package:pisa/features/auth/presentation/pages/update_profile_page.dart';
import 'package:pisa/features/auth/presentation/pages/verify_email_page.dart';
import 'package:pisa/features/chat/presentation/pages/chat_page.dart';
import 'package:pisa/features/favorites/presentation/pages/favorites_page.dart';
import 'package:pisa/features/navigation/presentation/bindings/navigation_binding.dart';
import 'package:pisa/features/navigation/presentation/pages/navigation_page.dart';
import 'package:pisa/features/notifications/presentation/pages/notifications_page.dart';
import 'package:pisa/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:pisa/features/recipes/presentation/bindings/recipe_bindings.dart';
import 'package:pisa/features/recipes/presentation/pages/filter_page.dart';
import 'package:pisa/features/recipes/presentation/pages/home_page.dart';
import 'package:pisa/features/recipes/presentation/pages/recipe_detail_page.dart';
import 'package:pisa/features/recipes/presentation/pages/search_page.dart';
import 'package:pisa/features/settings/presentation/pages/settings_page.dart';
import 'package:pisa/features/splash/presentation/pages/splash_page.dart';
import 'package:pisa/features/splash/presentation/pages/welcome_page.dart';

class AppPages {
  AppPages._();

  static final List<GetPage<dynamic>> pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingPage(),
    ),
    GetPage(
      name: AppRoutes.welcome,
      page: () => const WelcomePage(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.verifyEmail,
      page: () => const VerifyEmailPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.otp,
      page: () => const OtpPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.updateProfile,
      page: () => const UpdateProfilePage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.updatePassword,
      page: () => const UpdatePasswordPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.navigation,
      page: () => const NavigationPage(),
      binding: NavigationBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.recipeDetail,
      page: () => const RecipeDetailPage(),
      binding: RecipeDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.search,
      page: () => const SearchPage(),
      binding: SearchBinding(),
    ),
    GetPage(
      name: AppRoutes.filter,
      page: () => const FilterPage(),
      binding: FilterBinding(),
    ),
    GetPage(
      name: AppRoutes.favorites,
      page: () => const FavoritesPage(),
    ),
    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationsPage(),
    ),
    GetPage(
      name: AppRoutes.chat,
      page: () => const ChatPage(),
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsPage(),
    ),
  ];
}
