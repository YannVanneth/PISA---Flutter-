import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/translations/pisa_localizations.dart';

import 'features/home_screen/views/home_view.dart';

void main() => runApp(GetMaterialApp(
      home: const PISAapp(),
      translations: PISATranslations(),
      locale: PISATranslations.locale,
    ));

class PISAapp extends StatefulWidget {
  const PISAapp({super.key});

  @override
  State<PISAapp> createState() => _PISAappState();
}

class _PISAappState extends State<PISAapp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Builder(
        builder: (context) {
          return Scaffold(body: HomeView());
        },
      ),
    );
  }
}
