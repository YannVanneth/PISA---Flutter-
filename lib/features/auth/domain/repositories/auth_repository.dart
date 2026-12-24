import 'package:pisa/features/auth/domain/entities/user_entity.dart';

class AuthSessionResult {
  final UserEntity user;
  final String token;
  final String provider;

  const AuthSessionResult({
    required this.user,
    required this.token,
    required this.provider,
  });
}

abstract class AuthRepository {
  Future<AuthSessionResult> loginWithEmail({
    required String email,
    required String password,
  });

  Future<AuthSessionResult> loginWithGoogle();

  Future<AuthSessionResult> loginWithFacebook();

  Future<({String token, String message})> register({
    required String email,
    required String firstName,
    required String lastName,
    required String password,
    String? imagePath,
    String? imageFileName,
  });

  Future<void> sendForgotPasswordOtp(String email, {bool isResend = false});

  Future<void> resendRegisterOtp(String email);

  Future<UserEntity> verifyOtp({
    required String email,
    required String otpCode,
  });

  Future<bool> cancelRegistration(String email);

  Future<UserEntity> updateProfile({
    required int profileId,
    String? firstName,
    String? lastName,
    String? password,
    String? imagePath,
    String? imageFileName,
  });

  Future<UserEntity?> getCachedUser();

  Future<void> saveSession({
    required UserEntity user,
    required String token,
    required String provider,
  });

  Future<void> logout();
}
