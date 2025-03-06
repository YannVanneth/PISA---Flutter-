import 'package:google_sign_in/google_sign_in.dart';

class Authentication {
  Authentication._();

  static Future<GoogleSignInAccount?> googleAuth() async {
    try {
      const List<String> scopes = <String>[
        'openid',
        'https://www.googleapis.com/auth/userinfo.email',
        'https://www.googleapis.com/auth/userinfo.profile',
      ];

      final GoogleSignIn googleSignIn = GoogleSignIn(
        clientId:
            "131856609178-e5ac9rut8puods2hjao23phh9eslv6co.apps.googleusercontent.com",
        scopes: scopes,
      );

      final GoogleSignInAccount? account = await googleSignIn.signIn();

      if (account == null) {
        print('Sign-in cancelled by user');
        return null;
      }

      final GoogleSignInAuthentication auth = await account.authentication;
      print('Access Token: ${auth.accessToken}');
      print('ID Token: ${auth.idToken}');

      return account;
    } catch (error, stackTrace) {
      print('Google Sign-In Error: $error');
      print('Stack trace: $stackTrace');
      return null;
    }
  }
}
