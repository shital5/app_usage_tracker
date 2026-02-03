import 'package:flutter/services.dart';
import 'app_usage_tracker_platform_interface.dart';

class MethodChannelAppUsageTracker extends AppUsageTrackerPlatform {
  static const MethodChannel _channel = MethodChannel('app_usage_tracker');

  Future<Map<String, int>> getTodayUsage() async {
    final result = await _channel.invokeMethod<Map>('getTodayUsage');
    return Map<String, int>.from(result ?? {});
  }
}
