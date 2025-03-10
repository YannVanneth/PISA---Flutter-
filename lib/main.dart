import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/features/home_screen/views/home_view.dart';
import 'package:pisa/routes/app_routes.dart';
import 'package:pisa/routes/screen_routes.dart';
import 'package:pisa/translations/pisa_localizations.dart';

// import 'routes/approutes.dart';

// var item;

void main() => runApp(GetMaterialApp(
      home: const PISAapp(),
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
      body: HomeView(),
    );
  }
}
