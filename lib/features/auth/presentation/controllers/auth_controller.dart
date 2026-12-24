import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pisa/core/routes/app_routes.dart';
import 'package:pisa/core/utils/validators.dart';
import 'package:pisa/features/auth/domain/entities/user_entity.dart';
import 'package:pisa/features/auth/domain/repositories/auth_repository.dart';

class AuthController extends GetxController {
  final AuthRepository repository;

  AuthController({required this.repository});

  final Rx<UserEntity?> currentUser = Rx<UserEntity?>(null);
  final RxBool isLoading = false.obs;

  // Login controllers
  final loginEmailCtrl = TextEditingController();
  final loginPasswordCtrl = TextEditingController();
  final loginEmailError = ''.obs;
  final loginPasswordError = ''.obs;

  // Register controllers
  final regFirstNameCtrl = TextEditingController();
  final regLastNameCtrl = TextEditingController();
  final regEmailCtrl = TextEditingController();
  final regPasswordCtrl = TextEditingController();
  final regConfirmPasswordCtrl = TextEditingController();
  final regFirstNameError = ''.obs;
  final regLastNameError = ''.obs;
  final regEmailError = ''.obs;
  final regPasswordError = ''.obs;
  final regConfirmPasswordError = ''.obs;
  final Rx<XFile?> pickedAvatar = Rx<XFile?>(null);

  // Verify email / OTP / Update password
  final verifyEmailCtrl = TextEditingController();
  final verifyEmailError = ''.obs;
  final otpCtrl = TextEditingController();
  final updatePasswordCtrl = TextEditingController();
  final updateConfirmPasswordCtrl = TextEditingController();
  final updatePasswordError = ''.obs;
  final updateConfirmPasswordError = ''.obs;

  // Update profile
  final editFirstNameCtrl = TextEditingController();
  final editLastNameCtrl = TextEditingController();
  final editPasswordCtrl = TextEditingController();

  @override
  void onClose() {
    loginEmailCtrl.dispose();
    loginPasswordCtrl.dispose();
    regFirstNameCtrl.dispose();
    regLastNameCtrl.dispose();
    regEmailCtrl.dispose();
    regPasswordCtrl.dispose();
    regConfirmPasswordCtrl.dispose();
    verifyEmailCtrl.dispose();
    otpCtrl.dispose();
    updatePasswordCtrl.dispose();
    updateConfirmPasswordCtrl.dispose();
    editFirstNameCtrl.dispose();
    editLastNameCtrl.dispose();
    editPasswordCtrl.dispose();
    super.onClose();
  }

  Future<UserEntity?> restoreSession() async {
    final user = await repository.getCachedUser();
    currentUser.value = user;
    return user;
  }

  void setCurrentUser(UserEntity user) {
    currentUser.value = user;
    editFirstNameCtrl.text = user.firstName ?? '';
    editLastNameCtrl.text = user.lastName ?? '';
    editPasswordCtrl.clear();
  }

  Future<void> loginWithEmail() async {
    loginEmailError.value = Validators.email(loginEmailCtrl.text) ?? '';
    loginPasswordError.value =
        Validators.password(loginPasswordCtrl.text) ?? '';
    if (loginEmailError.value.isNotEmpty ||
        loginPasswordError.value.isNotEmpty) {
      return;
    }

    isLoading.value = true;
    try {
      final session = await repository.loginWithEmail(
        email: loginEmailCtrl.text.trim(),
        password: loginPasswordCtrl.text,
      );
      setCurrentUser(session.user);
      Get.offAllNamed(
        AppRoutes.welcome,
        arguments: {
          'user': session.user,
          'fromRegistration': false,
        },
      );
    } catch (e) {
      _showError('Sign In Failed', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loginWithGoogle() async {
    isLoading.value = true;
    try {
      final session = await repository.loginWithGoogle();
      setCurrentUser(session.user);
      Get.offAllNamed(
        AppRoutes.welcome,
        arguments: {
          'user': session.user,
          'fromRegistration': false,
        },
      );
    } catch (e) {
      _showError('Google Sign-In Failed', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loginWithFacebook() async {
    isLoading.value = true;
    try {
      final session = await repository.loginWithFacebook();
      setCurrentUser(session.user);
      Get.offAllNamed(
        AppRoutes.welcome,
        arguments: {
          'user': session.user,
          'fromRegistration': false,
        },
      );
    } catch (e) {
      _showError('Facebook Sign-In Failed', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register() async {
    regFirstNameError.value =
        Validators.name(regFirstNameCtrl.text, fieldName: 'First name') ?? '';
    regLastNameError.value =
        Validators.name(regLastNameCtrl.text, fieldName: 'Last name') ?? '';
    regEmailError.value = Validators.email(regEmailCtrl.text) ?? '';
    regPasswordError.value =
        Validators.password(regPasswordCtrl.text, minLength: 8) ?? '';
    regConfirmPasswordError.value = Validators.confirmPassword(
          regConfirmPasswordCtrl.text,
          regPasswordCtrl.text,
        ) ??
        '';

    if (regFirstNameError.value.isNotEmpty ||
        regLastNameError.value.isNotEmpty ||
        regEmailError.value.isNotEmpty ||
        regPasswordError.value.isNotEmpty ||
        regConfirmPasswordError.value.isNotEmpty) {
      return;
    }

    isLoading.value = true;
    try {
      final result = await repository.register(
        email: regEmailCtrl.text.trim(),
        firstName: regFirstNameCtrl.text.trim(),
        lastName: regLastNameCtrl.text.trim(),
        password: regPasswordCtrl.text,
        imagePath: pickedAvatar.value?.path,
        imageFileName: pickedAvatar.value?.name,
      );
      _showSuccess('Account Created', result.message);
      Get.toNamed(
        AppRoutes.otp,
        arguments: {
          'email': regEmailCtrl.text.trim(),
          'firstName': regFirstNameCtrl.text.trim(),
          'token': result.token,
          'isFromVerify': false,
        },
      );
    } catch (e) {
      _showError('Registration Failed', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendResetCode() async {
    verifyEmailError.value = Validators.email(verifyEmailCtrl.text) ?? '';
    if (verifyEmailError.value.isNotEmpty) return;

    isLoading.value = true;
    try {
      await repository.sendForgotPasswordOtp(verifyEmailCtrl.text.trim());
      _showSuccess('OTP Sent', 'Check your inbox for the verification code.');
      Get.toNamed(
        AppRoutes.otp,
        arguments: {
          'email': verifyEmailCtrl.text.trim(),
          'isFromVerify': true,
        },
      );
    } catch (e) {
      _showError('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyOtp({
    required String email,
    required bool isFromVerify,
    String? token,
  }) async {
    final code = otpCtrl.text.trim();
    if (code.length < 4) {
      _showError('Invalid OTP', 'Please enter the complete verification code.');
      return;
    }

    isLoading.value = true;
    try {
      final user = await repository.verifyOtp(email: email, otpCode: code);
      if (token != null && token.isNotEmpty) {
        await repository.saveSession(
          user: user,
          token: token,
          provider: 'email',
        );
      }
      setCurrentUser(user);
      otpCtrl.clear();

      if (isFromVerify) {
        Get.offAllNamed(AppRoutes.updatePassword, arguments: {'user': user});
      } else {
        Get.offAllNamed(
          AppRoutes.welcome,
          arguments: {'user': user, 'fromRegistration': true},
        );
      }
    } catch (e) {
      _showError('Invalid OTP', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resendOtp({
    required String email,
    required bool isFromVerify,
  }) async {
    try {
      if (isFromVerify) {
        await repository.sendForgotPasswordOtp(email, isResend: true);
      } else {
        await repository.resendRegisterOtp(email);
      }
      _showSuccess('OTP Sent', 'A new verification code was sent to $email.');
    } catch (e) {
      _showError('Resend Failed', e.toString());
    }
  }

  Future<void> updateProfile() async {
    final user = currentUser.value;
    if (user?.userProfileId == null) return;

    isLoading.value = true;
    try {
      final updated = await repository.updateProfile(
        profileId: user!.userProfileId!,
        firstName: editFirstNameCtrl.text.trim(),
        lastName: editLastNameCtrl.text.trim(),
        password: editPasswordCtrl.text.trim(),
        imagePath: pickedAvatar.value?.path,
        imageFileName: pickedAvatar.value?.name,
      );
      setCurrentUser(updated);
      pickedAvatar.value = null;
      _showSuccess('Profile Updated', 'Your information has been saved.');
      Get.back();
    } catch (e) {
      _showError('Update Failed', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updatePassword(UserEntity user) async {
    updatePasswordError.value =
        Validators.password(updatePasswordCtrl.text, minLength: 6) ?? '';
    updateConfirmPasswordError.value = Validators.confirmPassword(
          updateConfirmPasswordCtrl.text,
          updatePasswordCtrl.text,
        ) ??
        '';
    if (updatePasswordError.value.isNotEmpty ||
        updateConfirmPasswordError.value.isNotEmpty) {
      return;
    }
    if (user.userProfileId == null) return;

    isLoading.value = true;
    try {
      final updated = await repository.updateProfile(
        profileId: user.userProfileId!,
        password: updatePasswordCtrl.text,
      );
      setCurrentUser(updated);
      updatePasswordCtrl.clear();
      updateConfirmPasswordCtrl.clear();
      _showSuccess('Password Updated', 'Please sign in with your new password.');
      Get.offAllNamed(AppRoutes.login);
    } catch (e) {
      _showError('Update Failed', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickAvatar() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      pickedAvatar.value = file;
    }
  }

  Future<void> logout() async {
    await repository.logout();
    currentUser.value = null;
    Get.offAllNamed(AppRoutes.login);
  }

  void _showError(String title, String message) {
    Get.snackbar(
      title,
      message.replaceFirst('ServerException(null): ', '').replaceFirst('Exception: ', ''),
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red.shade700,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
    );
  }

  void _showSuccess(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.green.shade700,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
    );
  }
}
