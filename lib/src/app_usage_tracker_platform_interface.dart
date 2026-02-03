import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'app_usage_tracker_method_channel.dart';

abstract class AppUsageTrackerPlatform extends PlatformInterface {
  /// Constructs a AppUsageTrackerPlatform.
  AppUsageTrackerPlatform() : super(token: _token);

  static final Object _token = Object();

  static AppUsageTrackerPlatform _instance = MethodChannelAppUsageTracker();

  /// The default instance of [AppUsageTrackerPlatform] to use.
  ///
  /// Defaults to [MethodChannelAppUsageTracker].
  static AppUsageTrackerPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [AppUsageTrackerPlatform] when
  /// they register themselves.
  static set instance(AppUsageTrackerPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
  Future<Map<String, int>> getTodayUsage(){
    return _instance.getTodayUsage();
  }
}
