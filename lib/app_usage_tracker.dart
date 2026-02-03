
import 'src/app_usage_tracker_platform_interface.dart';
import 'src/method_channel_app_usage_tracker.dart';

class AppUsageTracker {
   final AppUsageTrackerPlatform _instance =
  MethodChannelAppUsageTracker();

   Future<Map<String, int>> getTodayUsage() {
    return _instance.getTodayUsage();
  }
}

