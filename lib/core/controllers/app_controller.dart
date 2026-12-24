import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class AppController extends GetxController {
  final Connectivity _connectivity = Connectivity();
  final AppLinks _appLinks = AppLinks();

  final RxBool isConnected = true.obs;

  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;
  StreamSubscription<Uri>? _linkSub;

  @override
  void onInit() {
    super.onInit();
    checkConnectivity();
    _connectivitySub =
        _connectivity.onConnectivityChanged.listen(_handleConnectivity);
    _initDeepLinks();
  }

  @override
  void onClose() {
    _connectivitySub?.cancel();
    _linkSub?.cancel();
    super.onClose();
  }

  Future<void> checkConnectivity() async {
    try {
      final results = await _connectivity.checkConnectivity();
      _handleConnectivity(results);
    } catch (e) {
      debugPrint('Connectivity check error: $e');
    }
  }

  void _handleConnectivity(List<ConnectivityResult> results) {
    final online = results.any((r) => r != ConnectivityResult.none);
    isConnected.value = online;
  }

  Future<void> _initDeepLinks() async {
    try {
      final initialLink = await _appLinks.getInitialLink();
      if (initialLink != null) {
        _handleDeepLink(initialLink);
      }

      _linkSub = _appLinks.uriLinkStream.listen(
        _handleDeepLink,
        onError: (Object err) => debugPrint('Deep link error: $err'),
      );
    } catch (e) {
      debugPrint('Deep link init error: $e');
    }
  }

  void _handleDeepLink(Uri uri) {
    if (uri.host == 'open' && uri.path.isNotEmpty) {
      Get.toNamed(uri.path);
    }
  }
}
