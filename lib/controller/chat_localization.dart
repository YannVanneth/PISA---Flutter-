import 'package:pisa/translations/pisa_localization.dart';

class ChatLocalization implements PISALocalizations {
  @override
  Map<String, String> langEnglish() {
    return {
      'chat_title': 'Chat with Pisey',
      'hint_message': 'Send a message to Pisey..',
    };
  }

  @override
  Map<String, String> langKhmer() {
    return {
      'chat_title': 'ឆាតជាមួយពិសី',
      'hint_message': 'ផ្ញើសារទៅពិសី..',
    };
  }
}
