import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'app_usage_tracker_platform_interface.dart';

/// An implementation of [AppUsageTrackerPlatform] that uses method channels.
class MethodChannelAppUsageTracker extends AppUsageTrackerPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('app_usage_tracker');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
