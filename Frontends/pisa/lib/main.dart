import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/features/details/detail_screen.dart';
import 'package:pisa/features/home_screen/home_screen.dart';
import 'package:pisa/translations/pisa_localizations.dart';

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
      // home: Builder(
      //   builder: (context) {
      //     return Scaffold(
      //       appBar: AppBar(),
      //       body: Center(
      //         child: Column(
      //           children: [
      //             Text("HomeScreen_Text".tr),
      //             ElevatedButton(
      //               onPressed: () =>
      //                   PISATranslations.locale == Language.ENGLISH.lang
      //                       ? PISATranslations.changeLocale(Language.KHMER)
      //                       : PISATranslations.changeLocale(Language.ENGLISH),
      //               child: Text("HomeScreen_btn".tr),
      //             ),
      //             Text("Detail_Screen_Text".tr),
      //             ElevatedButton(
      //               child: Text("Go_To_Detail_Screen".tr),
      //               onPressed: () => Get.to(DetailScreen()),
      //             ),
      //           ],
      //         ),
      //       ),
      //     );
      //   },
      // ),
      home: HomeScreen(),
    );
  }
}
