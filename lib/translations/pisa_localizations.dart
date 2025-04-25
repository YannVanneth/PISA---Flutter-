import 'dart:ui';

import 'package:get/get.dart';
import 'package:pisa/features/authentication/localization/settings_localization.dart';
import 'package:pisa/features/search_screen/localization/search_localization.dart';
import 'package:pisa/translations/pisa_localization.dart';

import '../features/bottom_nav/localization/bottom_localization.dart';
import '../features/details/localization/detail_localization.dart';
import '../features/filter_screen/localization/filter_localization.dart';
import '../features/home_screen/home/localization/home_localization.dart';
import '../features/notification/localization/notification_localization.dart';
import '../widgets/Localization/item_card_localization.dart';
import '../widgets/Localization/tile_localization.dart';

class PISATranslations extends Translations {
  static Locale locale = Language.english.lang;

  final List<PISALocalizations> localizations = [
    HomeLocalization(),
    DetailLocalization(),
    SettingsLocalization(),
    SearchLocalzations(),
    BottomLocalization(),
    ItemCardLocalization(),
    TileLocalization(),
    NotificationLocalization(),
    FilterLocalizations(),
  ];

  @override
  Map<String, Map<String, String>> get keys {
    Map<String, String> english = {};
    Map<String, String> khmer = {};

    try {
      for (var localization in localizations) {
        var eng = localization.langEnglish();
        var khm = localization.langKhmer();

        // check if have duplicate keys
        eng.forEach((key, value) {
          if (english.containsKey(key)) {
            Exception(
                'Warning: Duplicate key "$key" found. Overwriting "$key": "${english[key]}" with "$value"');
          }
          english[key] = value;
        });

        khm.forEach((key, value) {
          if (khmer.containsKey(key)) {
            Exception(
                'Warning: Duplicate key "$key" found. Overwriting "$key": "${khmer[key]}" with "$value"');
          }
          khmer[key] = value;
        });
      }

      return {
        'en': english,
        'km': khmer,
      };
    } catch (e) {
      return {};
    }
  }

  PISATranslations();
  static void changeLocale(Language language) {
    locale = language.lang;
    Get.updateLocale(locale);
  }
}

enum Language {
  english(
    Locale('en', 'English'),
  ),
  khmer(
    Locale('km', 'Khmer'),
  );

  final Locale lang;
  const Language(this.lang);
}
