import 'package:pisa/core/network/api_client.dart';
import 'package:pisa/core/storage/secure_storage_service.dart';
import 'package:pisa/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:pisa/features/auth/data/models/user_model.dart';
import 'package:pisa/features/auth/domain/entities/user_entity.dart';
import 'package:pisa/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final SecureStorageService _storage;
  final ApiClient _api;

  AuthRepositoryImpl({
    AuthRemoteDataSource? remote,
    SecureStorageService? storage,
    ApiClient? api,
  })  : _remote = remote ?? AuthRemoteDataSource(),
        _storage = storage ?? SecureStorageService.instance,
        _api = api ?? ApiClient.instance;

  @override
  Future<AuthSessionResult> loginWithEmail({
    required String email,
    required String password,
  }) async {
    final result = await _remote.loginWithEmail(email: email, password: password);
    await saveSession(user: result.user, token: result.token, provider: 'email');
    return AuthSessionResult(
      user: result.user,
      token: result.token,
      provider: 'email',
    );
  }

  @override
  Future<AuthSessionResult> loginWithGoogle() async {
    final result = await _remote.loginWithGoogle();
    await saveSession(
      user: result.user,
      token: result.token,
      provider: 'Google',
    );
    return AuthSessionResult(
      user: result.user,
      token: result.token,
      provider: 'Google',
    );
  }

  @override
  Future<AuthSessionResult> loginWithFacebook() async {
    final result = await _remote.loginWithFacebook();
    await saveSession(
      user: result.user,
      token: result.token,
      provider: 'Facebook',
    );
    return AuthSessionResult(
      user: result.user,
      token: result.token,
      provider: 'Facebook',
    );
  }

  @override
  Future<({String token, String message})> register({
    required String email,
    required String firstName,
    required String lastName,
    required String password,
    String? imagePath,
    String? imageFileName,
  }) {
    return _remote.register(
      email: email,
      firstName: firstName,
      lastName: lastName,
      password: password,
      imagePath: imagePath,
      imageFileName: imageFileName,
    );
  }

  @override
  Future<void> sendForgotPasswordOtp(String email, {bool isResend = false}) =>
      _remote.sendForgotPasswordOtp(email, isResend: isResend);

  @override
  Future<void> resendRegisterOtp(String email) =>
      _remote.resendRegisterOtp(email);

  @override
  Future<UserEntity> verifyOtp({
    required String email,
    required String otpCode,
  }) async {
    final result = await _remote.verifyOtp(email: email, otpCode: otpCode);
    await saveSession(
      user: result.user,
      token: result.token,
      provider: 'email',
    );
    return result.user;
  }

  @override
  Future<bool> cancelRegistration(String email) =>
      _remote.cancelRegistration(email);

  @override
  Future<UserEntity> updateProfile({
    required int profileId,
    String? firstName,
    String? lastName,
    String? password,
    String? imagePath,
    String? imageFileName,
  }) async {
    final updated = await _remote.updateProfile(
      firstName: firstName,
      lastName: lastName,
      password: password,
      imagePath: imagePath,
      imageFileName: imageFileName,
    );
    await _storage.writeJson(StorageKeys.userAccount, updated.toJson());
    return updated;
  }

  @override
  Future<UserEntity?> getCachedUser() async {
    final loggedIn = await _storage.read(StorageKeys.isLoggedIn);
    if (loggedIn != 'true') return null;
    final json = await _storage.readJson(StorageKeys.userAccount);
    if (json == null) return null;
    return UserModel.fromJson(json);
  }

  @override
  Future<void> saveSession({
    required UserEntity user,
    required String token,
    required String provider,
  }) async {
    if (token.isNotEmpty) {
      await _api.saveToken(token);
    }
    await Future.wait([
      _storage.write(StorageKeys.isLoggedIn, 'true'),
      _storage.write(StorageKeys.loginWith, provider),
      _storage.writeJson(
        StorageKeys.userAccount,
        UserModel.fromEntity(user).toJson(),
      ),
    ]);
  }

  @override
  Future<void> logout() async {
    await _remote.logout();
    await _remote.signOutSocialProviders();
    await _api.clearToken();
    await _storage.clearSession();
  }
}
