import 'package:flutter/material.dart';
import 'package:pisa/features/screen/filter_screen.dart';
import 'package:pisa/features/screen/home_screen.dart';
import 'package:pisa/l10n/pisa_localizations.dart';

void main() => runApp(const PISAapp());

class PISAapp extends StatefulWidget {
  const PISAapp({super.key});

  @override
  State<PISAapp> createState() => _PISAappState();
}

class _PISAappState extends State<PISAapp> {
  void _changeLocale(Locale newLocale) {
    setState(() {
      PISALocalizations.changeLocale(newLocale);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: PISALocalizations.locale,
      localizationsDelegates: PISALocalizations.localizationsDelegates,
      supportedLocales: PISALocalizations.supportedLocales,
      // home: Builder(
      //   builder: (context) {
      //     final localization = PISALocalizations.of(context);

      //     return Scaffold(
      //       body: Center(
      //         child: Column(
      //           mainAxisAlignment: MainAxisAlignment.center,
      //           children: [
      //             Text(
      //               localization?.app_title ?? "No title",
      //               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      //             ),
      //             SizedBox(height: 10),
      //             ElevatedButton(
      //               onPressed: () => _changeLocale(Locale('en')),
      //               child: Text("English"),
      //             ),
      //             SizedBox(height: 10),
      //             ElevatedButton(
      //               onPressed: () => _changeLocale(Locale('km')),
      //               child: Text("Khmer"),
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
