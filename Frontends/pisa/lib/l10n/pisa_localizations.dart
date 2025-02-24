import 'dart:io';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'dart:convert';

class PISALocalizations {
  PISALocalizations._();

  static Locale _locale = Locale('en');

  static const Iterable<LocalizationsDelegate<dynamic>> localizationsDelegates =
      [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  static const Iterable<Locale> supportedLocales = [
    Locale('en'),
    Locale('km'),
  ];

  static Locale get locale {
    return _locale;
  }

  static void changeLocale(Locale newLocale) {
    _locale = newLocale;
  }

  static AppLocalizations? of(BuildContext context) {
    return AppLocalizations.of(context);
  }

  /*
  
  hOW TO USE ?
  
  Example:
    We have multiple localizations like :
        
      - noted : ensure the group of locale

      for English
        en_homescreen.arb
        en_settings.arb
        en_notifications.arb
        en_search.arb
    
      void main(){

        PISALocalizations.mergeLocalizations(
          [
           "lib/l10n/en_homescreen.arb", 
           "lib/l10n/en_settings.arb", 
           "lib/l10n/en_notifications.arb", 
           "lib/l10n/en_search.arb",
          ]
        );
      
      }

  */

  static Future<void> mergeLocalizations(
      {required List<String> localizationCollections,
      required mainfilepath}) async {
    try {
      Map<String, String> localizations = {};

      var file = File(mainfilepath);

      for (String collection in localizationCollections) {
        var file = File(collection);
        if (await file.exists()) {
          var jsonString = await file.readAsString();
          var jsonMap = json.decode(jsonString);
          localizations.addAll(jsonMap);
        } else {
          throw Exception('Localization file not found: $collection');
        }
      }
      // write to file
      await file.writeAsString(jsonEncode(localizations));
    } catch (e) {
      print(e);
    }
  }
}
