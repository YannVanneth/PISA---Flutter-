import 'package:get/get.dart';
import 'package:pisa/features/authentication/binding/login_screen_binding.dart';
import 'package:pisa/features/authentication/views/login_screen.dart';
import 'package:pisa/features/boarding_screen/boarding1.dart';
import 'package:pisa/features/bottom_nav/binding/home_binding.dart';
import 'package:pisa/features/bottom_nav/nav_screen.dart';
import 'package:pisa/features/chatbot/binding/chatbot_binding.dart';
import 'package:pisa/features/chatbot/view/chat_bot.dart';
import 'package:pisa/features/details/detail_screen.dart';
import 'package:pisa/features/filter_screen/filter_screen.dart';
import 'package:pisa/features/home_screen/views/home_view.dart';
import 'package:pisa/features/notification/views/notification_screen.dart';
import 'package:pisa/features/search_screen/search_screen.dart';
import 'package:pisa/features/settings/binding/setting_binding.dart';
import 'package:pisa/features/settings/setting_screen.dart';
import 'package:pisa/features/wistlist_screen/wistlist_screen.dart';
import 'package:pisa/routes/app_routes.dart';

var appRoutes = [
  GetPage(name: RoutesName.details, page: () => DetailScreen()),
  GetPage(name: RoutesName.search, page: () => SearchScreen()),
  GetPage(name: RoutesName.home, page: () => HomeView()),
  GetPage(name: RoutesName.notification, page: () => NotificationScreen()),
  GetPage(name: RoutesName.filterscreen, page: () => FilterScreen()),
  GetPage(
    name: RoutesName.navigation,
    page: () => NavigationBarScreen(),
    binding: HomeBinding(),
  ),
  GetPage(name: RoutesName.wistlist, page: () => WistlistScreen()),
  GetPage(
    name: RoutesName.chat,
    page: () => ChatView(),
    binding: ChatbotBinding(),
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
    page: () => SettingScreen(),
    binding: SettingBinding(),
  ),
];
