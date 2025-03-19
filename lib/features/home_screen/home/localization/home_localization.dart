import 'package:pisa/translations/pisa_localization.dart';

class HomeLocalization implements PISALocalizations {
  @override
  Map<String, String> langEnglish() {
    return {
      "HomeScreen_Text": "Home Screen",
      "HomeScreen_btn": "Change Language",
      "Go_To_Detail_Screen": "Go to detail screen",
      "Detail_Screen_Text": "Detail Screen",
      "home_popular_recipe": "Popular",
      "home_see_all": "See All",
      "home_khmer_food": "Khmer Food",
      "home_search": "Search",
    };
  }

  @override
  Map<String, String> langKhmer() {
    return {
      "HomeScreen_Text": "ទំព័រដើម",
      "HomeScreen_btn": "ប្ដូរភាសារ",
      "Go_To_Detail_Screen": "ទៅកាន់ទំព័រមីនុយ",
      "Detail_Screen_Text": "ទំព័រមីនុយ",
      "home_popular_recipe": "ពេញនិយម",
      "home_see_all": "មើលទាំងអស់",
      "home_khmer_food": "ម្ហូបខ្មែរ",
      "home_search": "ស្វែងរក",
    };
  }
}
