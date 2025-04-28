import 'package:get/get.dart';
import 'package:pisa/features/Splash%20Screen/view/splash_screen.dart';
import 'package:pisa/features/authentication/binding/RegisterScreenBinding.dart';
import 'package:pisa/features/authentication/views/login_screen.dart';
import 'package:pisa/features/authentication/views/otp_screen.dart';
import 'package:pisa/features/authentication/views/register_screen.dart';
import 'package:pisa/features/authentication/views/update_password.dart';
import 'package:pisa/features/boarding_screen/boarding1.dart';
import 'package:pisa/features/bottom_nav/binding/home_binding.dart';
import 'package:pisa/features/bottom_nav/nav_screen.dart';
import 'package:pisa/features/chat/chat_screen.dart';
import 'package:pisa/features/details/view/detail_screen.dart';
import 'package:pisa/features/favorite_screen/binding/favorite_binding.dart';
import 'package:pisa/features/filter_screen/binding/filter_binding.dart';
import 'package:pisa/features/filter_screen/filter_screen.dart';
import 'package:pisa/features/home_screen/views/home_view.dart';
import 'package:pisa/features/notification/views/notification_screen.dart';
import 'package:pisa/features/search_screen/search_screen.dart';
import 'package:pisa/features/welcome_user/view/welcome_splash_screen.dart';
import 'package:pisa/routes/app_routes.dart';

import '../core/widgets/pisa_widgets.dart';
import '../features/Splash Screen/binding/splash_screen_binding.dart';
import '../features/authentication/binding/login_screen_binding.dart';
import '../features/authentication/binding/otp_screen_binding.dart';
import '../features/authentication/binding/setting_binding.dart';
import '../features/authentication/binding/update_info_binding.dart';
import '../features/authentication/binding/update_password_binding.dart';
import '../features/authentication/binding/verify_screen_binding.dart';
import '../features/authentication/views/setting_screen.dart';
import '../features/authentication/views/update_information.dart';
import '../features/authentication/views/verify_screen.dart';
import '../features/details/binding/detail_screen_binding.dart';
import '../features/favorite_screen/favorite_screen.dart';

var appRoutes = [
  GetPage(
    name: RoutesName.lostConnection,
    page: () => PageLostConnection(),
  ),
  GetPage(
    name: RoutesName.details,
    page: () => DetailScreen(),
    binding: DetailScreenBinding(),
  ),
  GetPage(name: RoutesName.search, page: () => SearchScreen()),
  GetPage(
    name: RoutesName.home,
    page: () => HomeView(),
    binding: HomeBinding(),
  ),
  GetPage(
    name: RoutesName.notification,
    page: () => NotificationScreen(),
    binding: HomeBinding(),
  ),
  GetPage(
    name: RoutesName.filterscreen,
    page: () => FilterScreen(),
    binding: FilterBinding(),
  ),
  GetPage(
    name: RoutesName.navigation,
    page: () => NavigationBarScreen(),
    binding: HomeBinding(),
  ),
  GetPage(
    name: RoutesName.favorite,
    page: () => FavoriteScreen(),
    binding: FavoriteBinding(),
  ),
  GetPage(
      name: RoutesName.verify,
      page: () => VerifyScreen(),
      binding: VerifyScreenBinding()),
  GetPage(
    name: RoutesName.updateinfo,
    page: () => UpdateInformation(),
    binding: UpdateInfoBinding(),
  ),
  GetPage(
    name: RoutesName.verify,
    page: () => VerifyScreen(),
  ),
  GetPage(name: RoutesName.settings, page: () => SettingsScreen()),
  GetPage(
    name: RoutesName.register,
    page: () => RegisterScreen(),
    binding: RegisterScreenBinding(),
  ),
  GetPage(
      name: RoutesName.otp,
      page: () => OtpScreen(),
      binding: OtpScreenBinding()),
  GetPage(
    name: RoutesName.chat,
    page: () => const ChatScreen(),
  ),
  GetPage(
    name: RoutesName.login,
    page: () => LoginScreen(),
    binding: LoginScreenBinding(),
  ),
  GetPage(name: RoutesName.boardingone, page: () => BoardingOne()),
  GetPage(name: RoutesName.login, page: () => LoginScreen()),
  GetPage(
    name: RoutesName.settings,
    page: () => SettingsScreen(),
    binding: SettingBinding(),
  ),
  GetPage(
    name: RoutesName.splashScreen,
    page: () => SplashScreen(),
    binding: SplashScreenBinding(),
  ),
  GetPage(
    name: RoutesName.welcomeSplashScreen,
    page: () => WelcomeSplashScreen(),
    binding: WelcomeSplashScreenBinding(),
  ),
  GetPage(
    name: RoutesName.updatePassword,
    page: () => UpdatePassword(),
    binding: UpdatePasswordBinding(),
  )
];
