import 'package:pisa/translations/pisa_localization.dart';

class HomeLocalization implements PISALocalizations {
  @override
  Map<String, String> langEnglish() {
    return {
      "HomeScreen_Text": "Home Screen",
      "HomeScreen_btn": "Change Language",
      "Go_To_Detail_Screen": "Go to detail screen",
      "Detail_Screen_Text": "Detail Screen"
    };
  }

  @override
  Map<String, String> langKhmer() {
    return {
      "HomeScreen_Text": "ទំព័រដើម",
      "HomeScreen_btn": "ប្ដូរភាសារ",
      "Go_To_Detail_Screen": "ទៅកាន់ទំព័រមីនុយ",
      "Detail_Screen_Text": "ទំព័រមីនុយ"
    };
  }
}
