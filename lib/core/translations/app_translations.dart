import 'dart:ui';

import 'package:get/get.dart';

enum AppLanguage {
  english(Locale('en', 'US')),
  khmer(Locale('km', 'KH'));

  final Locale locale;
  const AppLanguage(this.locale);
}

class AppTranslations extends Translations {
  static Locale currentLocale = AppLanguage.english.locale;

  @override
  Map<String, Map<String, String>> get keys => {
        'en': _en,
        'km': _km,
      };

  static const Map<String, String> _en = {
    // Navigation
    'nav_home': 'Home',
    'nav_favorite': 'Favorites',
    'nav_chat': 'AI Chef',
    'nav_setting': 'Settings',

    // Home
    'HomeScreen_Good_Morning': 'Good Morning',
    'HomeScreen_Good_Afternoon': 'Good Afternoon',
    'HomeScreen_Good_Evening': 'Good Evening',
    'HomeScreen_Good_Night': 'Good Night',
    'home_popular_recipe': 'Popular Recipes',
    'home_see_all': 'See All',
    'home_khmer_food': 'Khmer Food',
    'home_search': 'Search recipes, ingredients...',
    'all_recipes': 'All Recipes',
    'home_duration': 'min',
    'home_soup_category': 'Soup',
    'home_fried_category': 'Stir-Fry',
    'home_dessert_category': 'Dessert',
    'home_grill_category': 'Grill',
    'home_bakery_category': 'Bakery',
    'home_other_category': 'More',

    // Detail
    'detail_title': 'Recipe Details',
    'detail_comment': 'Comments',
    'label_comment': 'Write a comment...',
    'detail_seemore': 'Read More',
    'detail_seeless': 'Show Less',
    'detail_ingredient': 'Ingredients',
    'detail_cooking_instructions': 'Cooking Steps',
    'detail_rating': 'Rate this recipe',
    'detail_no_comment': 'No comments yet',
    'detail_no_comment_desc': 'Be the first to share your thoughts!',
    'replying_to': 'Replying to',

    // Favorites
    'fav_no_favorite': 'No saved recipes yet',
    'fav_no_favorite_desc':
        'Tap the heart icon on any recipe to save it for quick access.',

    // Filter & Search
    'filter_duration': 'Duration',
    'filter_minutes': 'min',
    'filter_allrecipes': 'All Recipes',
    'filter_loading': 'Loading...',
    'filter_popular': 'Popular',
    'search_hint': 'Search recipes or ingredients...',
    'search_duration': 'Duration',
    'search_minute': 'min',
    'search_not_found': 'No recipes found',
    'search_not_found_desc': 'Try another keyword, category, or ingredient.',
    'filter_search': 'Search here...',
    'filter_apply': 'Apply',
    'filter_Reset': 'Reset',
    'filter_all': 'All',
    'category_cancel': 'Cancel',
    'select_category': 'Select Category',

    // Notifications
    'noti_notification': 'Notifications',
    'noti_no_notification': 'No notifications yet',
    'noti_no_notification_desc':
        'When someone replies or likes your comment, you will see it here.',

    // Settings & Auth
    'settings_title': 'Settings',
    'language': 'Language',
    'theme': 'Appearance',
    'dark_mode': 'Dark',
    'light_mode': 'Light',
    'change_info': 'Edit Profile',
    'change_password': 'Change Password',
    'logout': 'Log Out',
    'english': 'English',
    'khmer': 'Khmer',
    'logout_confirm': 'Are you sure you want to log out?',
    'cancel': 'Cancel',
    'confirm': 'Confirm',
    'verify_email': 'Reset Password',
    'verify_description':
        'Enter your email address and we will send you a verification code.',
    'email_phone_label': 'Email address',
    'send_code': 'Send Verification Code',
    'back_to_login': 'Back to Sign In',
    'duration': 'Duration',
    'minutes': 'min',
    'rating': 'Rating',
    'welcome_back': 'Welcome back,',
    'welcome_new': 'Welcome to PISA,',
    'retry': 'Try Again',
    'offline_title': 'No Internet Connection',
    'offline_desc': 'Please check your connection and try again.',
    'chat_title': 'PISA AI Chef',
    'chat_hint': 'Ask for a recipe, substitute, or cooking tip...',
    'chat_welcome': 'What are we cooking today?',
    'chat_subtitle':
        'Ask me for Khmer dishes, quick dinner ideas, or ingredient substitutes.',
  };

  static const Map<String, String> _km = {
    // Navigation
    'nav_home': 'ទំព័រដើម',
    'nav_favorite': 'ចំណូលចិត្ត',
    'nav_chat': 'ជំនួយការ AI',
    'nav_setting': 'ការកំណត់',

    // Home
    'HomeScreen_Good_Morning': 'អរុណសួស្តី',
    'HomeScreen_Good_Afternoon': 'ទិវាសួស្តី',
    'HomeScreen_Good_Evening': 'សាយណ្ណសួស្ដី',
    'HomeScreen_Good_Night': 'រាត្រីសួស្តី',
    'home_popular_recipe': 'ពេញនិយម',
    'home_see_all': 'មើលទាំងអស់',
    'home_khmer_food': 'ម្ហូបខ្មែរ',
    'home_search': 'ស្វែងរកម្ហូប ឬគ្រឿងផ្សំ...',
    'all_recipes': 'ម្ហូបទាំងអស់',
    'home_duration': 'នាទី',
    'home_soup_category': 'សម្លរ',
    'home_fried_category': 'ឆា',
    'home_dessert_category': 'បង្អែម',
    'home_grill_category': 'អាំង',
    'home_bakery_category': 'នំប៉័ង',
    'home_other_category': 'ផ្សេងៗ',

    // Detail
    'detail_title': 'មីនុយម្ហូប',
    'detail_comment': 'មតិយោបល់',
    'label_comment': 'បញ្ចូលមតិយោបល់...',
    'detail_seemore': 'មើលលម្អិត',
    'detail_seeless': 'មើលតិច',
    'detail_ingredient': 'គ្រឿងផ្សំ',
    'detail_cooking_instructions': 'វិធីធ្វើ',
    'detail_rating': 'ការវាយតម្លៃ',
    'detail_no_comment': 'មិនមានមតិយោបល់ទេ',
    'detail_no_comment_desc': 'ជាអ្នកបញ្ចេញមតិយោបល់ដំបូង!',
    'replying_to': 'ឆ្លើយតបទៅ',

    // Favorites
    'fav_no_favorite': 'មិនមានម្ហូបចំណូលចិត្តទេ',
    'fav_no_favorite_desc': 'ចុចរូបបេះដូងលើម្ហូបណាមួយដើម្បីរក្សាទុក។',

    // Filter & Search
    'filter_duration': 'រយៈពេល',
    'filter_minutes': 'នាទី',
    'filter_allrecipes': 'ម្ហូបទាំងអស់',
    'filter_loading': 'កំពុងដំណើរការ...',
    'filter_popular': 'ពេញនិយម',
    'search_hint': 'ស្វែងរកម្ហូប ឬគ្រឿងផ្សំ...',
    'search_duration': 'រយៈពេល',
    'search_minute': 'នាទី',
    'search_not_found': 'មិនមានលទ្ធផល',
    'search_not_found_desc': 'សូមសាកល្បងពាក្យគន្លឹះ ឬប្រភេទផ្សេង។',
    'filter_search': 'ស្វែងរកទីនេះ...',
    'filter_apply': 'អនុវត្ត',
    'filter_Reset': 'កំណត់ឡើងវិញ',
    'filter_all': 'ទាំងអស់',
    'category_cancel': 'បោះបង់',
    'select_category': 'ជ្រើសរើសប្រភេទ',

    // Notifications
    'noti_notification': 'ការជូនដំណឹង',
    'noti_no_notification': 'គ្មានការជូនដំណឹងទេ',
    'noti_no_notification_desc':
        'នៅពេលមានអ្នកឆ្លើយតប ឬចូលចិត្តមតិរបស់អ្នក វានឹងបង្ហាញនៅទីនេះ។',

    // Settings & Auth
    'settings_title': 'ការកំណត់',
    'language': 'ភាសា',
    'theme': 'រូបរាង',
    'dark_mode': 'ងងឹត',
    'light_mode': 'ភ្លឺ',
    'change_info': 'ផ្លាស់ប្តូរព័ត៌មាន',
    'change_password': 'ផ្លាស់ប្តូរពាក្យសម្ងាត់',
    'logout': 'ចាកចេញ',
    'english': 'អង់គ្លេស',
    'khmer': 'ខ្មែរ',
    'logout_confirm': 'តើអ្នកប្រាកដថាចង់ចាកចេញមែនទេ?',
    'cancel': 'បោះបង់',
    'confirm': 'យល់ព្រម',
    'verify_email': 'កំណត់ពាក្យសម្ងាត់ឡើងវិញ',
    'verify_description': 'យើងនឹងផ្ញើលេខកូដ OTP ទៅកាន់អ៊ីមែលរបស់អ្នក។',
    'email_phone_label': 'បញ្ចូលអ៊ីមែលរបស់អ្នក',
    'send_code': 'ផ្ញើលេខកូដផ្ទៀងផ្ទាត់',
    'back_to_login': 'ត្រឡប់ទៅការចូល',
    'duration': 'រយៈពេល',
    'minutes': 'នាទី',
    'rating': 'ការវាយតម្លៃ',
    'welcome_back': 'សូមស្វាគមន៍ការត្រឡប់មកវិញ,',
    'welcome_new': 'សូមស្វាគមន៍មកកាន់ PISA,',
    'retry': 'ព្យាយាមម្តងទៀត',
    'offline_title': 'គ្មានការតភ្ជាប់អ៊ីនធឺណិត',
    'offline_desc': 'សូមពិនិត្យការតភ្ជាប់អ៊ីនធឺណិតរបស់អ្នក រួចព្យាយាមម្តងទៀត។',
    'chat_title': 'ជំនួយការចុងភៅ AI',
    'chat_hint': 'សួរអំពីមុខម្ហូប ឬវិធីធ្វើម្ហូប...',
    'chat_welcome': 'តើថ្ងៃនេះយើងធ្វើម្ហូបអ្វីដែរ?',
    'chat_subtitle': 'សួរខ្ញុំអំពីម្ហូបខ្មែរ គំនិតអាហារ ឬគ្រឿងផ្សំជំនួស។',
  };
}
