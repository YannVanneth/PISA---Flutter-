import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:pisa/core/config/app_env.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

class PusherEventPayload {
  final String channelName;
  final String eventName;
  final Map<String, dynamic> data;

  const PusherEventPayload({
    required this.channelName,
    required this.eventName,
    required this.data,
  });
}

class PusherService {
  PusherService._();

  static final PusherService instance = PusherService._();

  final PusherChannelsFlutter _pusher = PusherChannelsFlutter.getInstance();
  final _eventController = StreamController<PusherEventPayload>.broadcast();
  bool _initialized = false;

  Stream<PusherEventPayload> get events => _eventController.stream;

  Future<void> initialize() async {
    if (_initialized) return;
    final apiKey = AppEnv.pusherApiKey;
    if (apiKey.isEmpty) {
      debugPrint('PusherService: PUSHER_API_KEY not configured; skipping.');
      return;
    }

    try {
      await _pusher.init(
        apiKey: apiKey,
        cluster: AppEnv.pusherCluster,
        useTLS: true,
        onEvent: _handleEvent,
      );
      await _pusher.connect();
      _initialized = true;
    } catch (e) {
      debugPrint('PusherService init error: $e');
    }
  }

  Future<void> subscribe(String channelName) async {
    if (!_initialized) return;
    try {
      await _pusher.subscribe(channelName: channelName);
    } catch (e) {
      debugPrint('PusherService subscribe($channelName) error: $e');
    }
  }

  Future<void> unsubscribe(String channelName) async {
    if (!_initialized) return;
    try {
      await _pusher.unsubscribe(channelName: channelName);
    } catch (e) {
      debugPrint('PusherService unsubscribe($channelName) error: $e');
    }
  }

  Future<void> disconnect() async {
    if (!_initialized) return;
    try {
      await _pusher.disconnect();
      _initialized = false;
    } catch (e) {
      debugPrint('PusherService disconnect error: $e');
    }
  }

  void _handleEvent(PusherEvent event) {
    final raw = event.data;
    if (raw == null) return;

    Map<String, dynamic>? parsed;
    if (raw is Map<String, dynamic>) {
      parsed = raw;
    } else if (raw is String && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          parsed = decoded;
        }
      } catch (_) {
        return;
      }
    }

    if (parsed == null || parsed['title'] == 'null') return;

    _eventController.add(
      PusherEventPayload(
        channelName: event.channelName,
        eventName: event.eventName,
        data: parsed,
      ),
    );
  }
}
