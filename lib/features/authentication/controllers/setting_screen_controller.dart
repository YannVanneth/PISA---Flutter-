import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_theme.dart';

import '../../../core/utils/pisa_notification.dart';
import '../../../routes/app_routes.dart';
import '../../../translations/pisa_localizations.dart';
import '../../home_screen/model/user_model.dart';

class SettingScreenController extends GetxController {
  final count = 0.obs;
  RxBool isDarkMode = false.obs;

  final engLanguageURL =
      "https://lh3.googleusercontent.com/fife/ALs6j_GcrGGtGjJda-AaeHY3DYKwXpau9YhB1UDd0sn9-gaRLeKqghFPBxBl_No90bU04Jtu-UIMYQ7CuKhnUHHWSqEz3WgAVHgpC-X7DRgx6Sf8BXhrmlSs33GJ9kOm3_Smj-gs3dG8gApGLYV5WUfMsj2W7qIxKR6bGrciuZUIg0biWv3xzTctiReE3MV9sVyRXafd1f532tYZqyoO4nEGIs75VZkDF7q_Nv4MLLjcUZOHlPjp-VqaodvtpBEFT1pAY8s5vvUEGh-BsO-YD2T6hkc2wmHiLggCz5plq6GLaCMN1ryjp-cf4zHgtroxEns6Zb8KLVFo0s-MjQmQVM-B2KO1uFVSQf9Lm7xEoe5voRQXijEm8nXr2AIBiuMhrP7wu_m5kyqgmevKxAdqWqmd7DxHBB8obaJ_5RkEE6vbXOfw8sQcInBCde1SWrNYey663V8_9QVy8BKOxcJSt2dLosCMPAxzRxPEbRtURJ23e7nEyVKj3yugA23xRvMYeKQTMAE2q86ofYTsMbRv-I43PcwLVfc2cxYlXbXkDCifavY8yac7WOmO_JD6BTgsGILrnx02WDcOnbZa7r1jnsFuq8paYyaDpjqgoLEeWMwyTP8jZB0HeJgyoMz6sNh69bTa4-km9PXSrzrhio1bdmpPomAg7TVbnZaa136KOskvM45bAIfbVw9y_XZpzm6GWFLACzb26j0PZEHDMvuykPh8MwuQfTgVkoNpEkw8tQWu0gc1gOEzhhDARsHiIOk8l4Lck1hSfL2sOnpS3SQQkFR3I2zGBGaylQYxl2jl7ziAhafDuTDMiJIpm8DPnoL7GHvMbWSHWGBhAfhKgKgXken9wFO-ihZeX7YzjTGCaLHVJxoXQLPZLgi3H2eO3GJHX19ucg0PbI68I0h83XwPmJXZjOcXg1-8uKPJ7kRB08PWlV26koYOgkjUviLikpip8UNuAojD-LBmX14JxFit1zY1hMf_-4ybGWpcC-lGYv1i_Gpk6JIOfBnooGWc1NKvKyc_iZ6TggcP-WfHuF54XA1coqKiej_gk7GsY3V22R_X1BaH3WuFSxsuFjkWWQL6IuzSgEq2P5D-BmX4JCdmQUnTk75h3sz-Q3bwI18w4OR1kzYfPWQH38nVnxyV-EcfkiKg6O0VKNOhw7rLjiAGOS3FNCWX9uXpIPRlgVdQ8Wxae4J3d-UD7z1th_ro73rQIZW3pAR0HRtcW12VsTs4S3txv6lS6aGtDPdRWDhs8NB8e0QfHqyjNCIoxwsCVwdWYVnfY4K5QEtDYVVxDUfjKow8UECsEyF4950DzkLUegwsMMfxSmqlx0EYCOyFGAHC1rgszE7oPqJatLeVBxy3wB0Tv77pUi3sQCZHDCTg7LCRWFMp3ntPSYruU5No8vgmwMCyB0aHIsfGpp7jypeI727LyDTC6dzWU_sdGz0Zae66OeBQTFcwvsiLS1vG-lcM86iC7zWfWGR4XOn7CvtyAe9d3mfC4ls9lOCCdAEHfRaNBiYWXA27VlrjuIOebodSlUb1vnzIYHmcWrJJ4-Cp-TIlnwMs-B5eaAkB0oo6Ibnz311DlDDIl6c5G67MpFuFJQ3aUDgn9UjtYQbp4pATxzj4W8FHG9YV3RGZy6JTzft4ciMJ45ZLTCx7orqMNZ9pGgdtIhd8pmp-i8QKFzA5_t_rGN92p3WQNxu-NYmm-3W5Mqa8VP6bjIiofsprmwDEGw=w1470-h809";
  final kmLanguageURL =
      "https://lh3.googleusercontent.com/fife/ALs6j_FZ2lKqHWP9spGyY8Cppyp6ndK16olaZgVU6vxW2DsWyQPH0UeKDnfpfnSshMXIcvl0BwACVZLl2XNuXCJ-3WmTsJ_CkLEVhhB0XABJfmYozb3wgr5DMDilerw20U6RcQlVbJ7FtNZgbXlvTTvndINYWSe1y6o4FpfV8B62yMg3deMGRXzQkLZRUjmwAdSN4gzeMQhqjDJQKw6KvCOAsOu6bslo58PPTsrviBKg8IR3RAV07wzNZCREdGMeAdE-nVySKfEro3dM2dEDHW6DwoQdSadtLpvyvMybRBPv0JvcYE9UAomXg1UAqFJDiGkmvENzRPOvH3Ra9PcVSipp979dALATrv1t8yt8Z0sD6txsQZutZVWPedLSY9pzx9raiswOQ_1K9TOvqIH276pS3EFYJY2jXCLXiQh0pedRhwNJA55F_69JWEXxed8ORx7bph42Zx196Dg3ixqA3a_-0FlNn-vA7vOiAiHSFUrvFCdFHZdlAuVbv4w_OTa4SLQ06Wq6WxHCraRyuoTn1iJGT1VC4LL0yj8r4PSSoBB2qehVcrN_68P8vGiIG18Mp584Be0By-hgEaxxPmSNfbb-JmTLZ16HZaJYVJcQdq4-gs-II_39dSl8sTZ2oo7LgdHXaIzU9EDYtGpFoecwF_i9PHsSvQbIlxVLDYdDc1cCKqwWn_db6_XxfSHZlCJJFcKJ36JpQGwwr0fb8yFFCJ3GtzfOw6RrXDr18mgXCrdmnxqE1sPQGgDFgNFOmOoeEK_poHWVdnOEmy7fclhn8A_1zKmWNKzYCkllVT_pQ-o0UhD-yWwcqzzRNurRVsk0Okj0--lFuMHsOB8YvDnq2ab3PzG9T32DgFLbVwo9zQyUewL5cXSyWN2VSnQ218gcEh8Xf0ozk7Ls77Zz7uJR4bb9AZv-qap4EGJNXgtw_H8lt4hbfCJ8IooFbnNHA0DCHi73RKWoWWVmoAbxDvLqrK3_YKG34TNtiSNmak-b8fFka5xbbACmEVAotr3oNMskZghLlHGUWeVoalsr_uvU_GDdFpcuBd4Kdr0SeD1GSAU9lgsLF9CEuDumm0_9ujuo_Vz5tNMHPtr51gs1WOU-_TNdBB5SAtuIUjLRHnr1L9YRmTEU2cnFal3GAXieadyf9mABBKSuMC4E2ZqheYRg_UvNK-TysiCqceuXX1TWiOpFjib1vNMNKZsyPrH_fOvbsPk7uPIpT1JNdZE24MN1rMiA6Aq6NEX7C2J8JHpvVDlkCCMup9A076rbhDYCk0YQhiyqcXkJslEtgzmzinZDfI-yfkD5JkI94tAO2lm7KiCPEOzrtD9LulSiT0mnnZaamA0OP6FY9i40Hu2dacN-5U6KuI133hfUuJMa0mcuqagqSw69FaN9h-lwuuebpKIF3xHHoM3fYN60_2vkIVOGU6BUMaY-0ZKjPCy1YIREmdPqeuBMnXkhK5ebRhXoQn0ulvhQacC6C2le3UDo75wmNboAVATCv0ruTTxJjahBk1LqPVWzG_ULSh8myg-6GQFJsHFZpRJY4ksbg9DKOR6UVKJxnOaXxOaNNf1FgluGgzawVhu8K9UGlDYErrvmhu4k2PlmuoteSvPBfu8iOZFOOH50OLB7ptRBajvXqU1OcWttpsQWrn-mh1Xznzz7TZGr8q4-KGBG4zKy7mSoMbz2ovswzJSkk-NZGnVLUfq-a0QGpSbE39vuq208IZEOqzOd=w1470-h809";

  late Rx<Color> heroBackgroundColor = Colors.white.obs;

  final Rx<UserModel> account = UserModel().obs;
  final RxString loginWith = ''.obs;

  @override
  void onInit() {
    loadLoginWith();

    super.onInit();
  }

  void loadAccount(UserModel user) {
    account.value = user;
  }

  void loadLoginWith() async {
    final storage = FlutterSecureStorage(
        aOptions: AndroidOptions(encryptedSharedPreferences: true));

    final loginWithValue = await storage.read(key: 'LOGIN_WITH');
    if (loginWithValue != null) {
      loginWith.value = loginWithValue;
    }
  }

  // methods
  void changeLanguage() {
    final lang = PISATranslations.locale == Language.english.lang
        ? Language.khmer
        : Language.english;

    PISATranslations.changeLocale(lang);
  }

  void logout() {
    final storage = FlutterSecureStorage(
        aOptions: AndroidOptions(encryptedSharedPreferences: true));

    storage.write(key: 'IS_LOGIN', value: 'false');
    storage.delete(key: 'USER_ACCOUNT');
    storage.delete(key: 'LOGIN_WITH');

    PisaNotification().show();

    Future.delayed(const Duration(seconds: 7), () {
      Get.offAllNamed(RoutesName.login);
    });
    // Get.offAllNamed(RoutesName.login);
  }

  void changeTheme() {
    if (PisaTheme.themeMode != ThemeMode.dark) {
      Get.changeThemeMode(ThemeMode.dark);
      isDarkMode(true);
    } else {
      Get.changeThemeMode(ThemeMode.light);
      isDarkMode(false);
    }
  }

  void navigateToChangeUserInfo(UserModel account) {
    Get.toNamed(RoutesName.updateinfo, arguments: account.toJson());
  }
}
