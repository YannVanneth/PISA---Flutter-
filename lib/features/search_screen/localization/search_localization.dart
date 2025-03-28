import 'package:pisa/translations/pisa_localization.dart';

class SearchLocalzations implements PISALocalizations {
  @override
  Map<String, String> langEnglish() {
    return {
      "search_hint": "Search",
      "search_duration": "Duration",
      "search_minute": "minutes",
      "search_not_found": "No Result Found",
      "filter_search": "Search Here..",
      "filter_apply": "Apply",
      "filter_Reset": "Reset",
      "filter_all": "All",
      "category_cancel": "Cancel",
      "select_category":"Select Category",
    };
  }

  @override
  Map<String, String> langKhmer() {
    return {
      "search_hint": "ស្វែងរក",
      "search_duration": "រយះពេល",
      "search_minute": "នាទី",
      "search_not_found": "មិនមានលទ្ធផល",
      "filter_search": "ស្វែងរកទីនេះ..",
      "filter_apply": "អនុវត្ត",
      "filter_Reset": "កំណត់ឡើងវិញ",
      "filter_all": "ទាំងអស់",
      "category_cancel": "បោះបង់",
      "select_category":"រើសរើសប្រភេទ",
    };
  }
}
