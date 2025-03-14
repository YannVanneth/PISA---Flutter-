import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:pisa/core/constants/pisa_theme.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/routes/screen_routes.dart';
import 'package:pisa/translations/pisa_localizations.dart';

import 'features/authentication/views/login_screen.dart';

void main() => runApp(GetMaterialApp(
      home: const PISAapp(),
      theme: PisaTheme.lightTheme,
      darkTheme: PisaTheme.darkTheme,
      themeMode: PisaTheme.themeMode,
      translations: PISATranslations(),
      locale: PISATranslations.locale,
      initialRoute: RoutesName.navigation,
      getPages: appRoutes,
    ));

class PISAapp extends StatefulWidget {
  const PISAapp({super.key});
  @override
  State<PISAapp> createState() => _PISAappState();
}

class _PISAappState extends State<PISAapp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LoginScreen(),
    );
  }
}
