import 'package:pisa/translations/pisa_localization.dart';

class DetailLocalization implements PISALocalizations {
  @override
  Map<String, String> langEnglish() {
    return {
      "detail_title": "Detail Screen",
      "detail_comment": "Comment",
      "label_comment":"Add comment...",
      "detail_seemore": "See More",
      "detail_seeless": "See Less",
      "detail_ingredient": "Ingredient",
      "detail_cooking_instructions": "Cooking Instructions",
     
      
    };
  }

  @override
  Map<String, String> langKhmer() {
    return {
      "detail_title": "មីនុយម្ហូម",
      "detail_comment": "មតិយោបល់",
      "label_comment":"បញ្ចូលមតិយោបល",
      "detail_seemore": "មើលលម្អិត",
      "detail_seeless": "មើលតិច",
      "detail_ingredient": "គ្រឿងផ្សំ",
      "detail_cooking_instructions": "វិធីធ្វើ",
      "home_popular_recipe": "ពេញនិយម",
    };
  }
}
