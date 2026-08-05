import 'package:flutter/foundation.dart';
import 'package:posthog_flutter/posthog_flutter.dart';

import '../../core/config/app_config.dart';

class AnalyticsService {
  static AnalyticsService? _instance;

  AnalyticsService._internal();

  final Posthog _posthog = Posthog();
  bool _isInitialized = false;

  static AnalyticsService get instance {
    _instance ??= AnalyticsService._internal();
    return _instance!;
  }

  static Future<void> initialize() async {
    final analytics = instance;
    final config = AppConfig.instance;

    if (config.posthogProjectToken.isEmpty) {
      if (kDebugMode) {
        throw StateError(
          'POSTHOG_PROJECT_TOKEN variable required by PostHog is missing or '
          'un-configured, this causes events to be silently missed. This '
          'error stops appearing once POSTHOG_PROJECT_TOKEN is configured',
        );
      }
      return;
    }

    if (config.posthogHost.isEmpty) {
      if (kDebugMode) {
        throw StateError(
          'POSTHOG_HOST variable required by PostHog is missing or '
          'un-configured, this causes events to be silently missed. This '
          'error stops appearing once POSTHOG_HOST is configured',
        );
      }
      return;
    }

    final postHogConfig = PostHogConfig(config.posthogProjectToken);
    postHogConfig.host = config.posthogHost;
    postHogConfig.debug = kDebugMode;

    await analytics._posthog.setup(postHogConfig);
    analytics._isInitialized = true;
  }

  Future<void> capture(
    String eventName, {
    Map<String, Object>? properties,
  }) async {
    if (!_isInitialized) return;

    await _posthog.capture(
      eventName: eventName,
      properties: properties,
    );
  }

  Future<void> identifyUser(
    String userId, {
    Map<String, Object>? properties,
  }) async {
    if (!_isInitialized) return;

    await _posthog.identify(
      userId: userId,
      userProperties: properties,
    );
  }

  Future<void> reset() async {
    if (!_isInitialized) return;

    await _posthog.reset();
  }
}
