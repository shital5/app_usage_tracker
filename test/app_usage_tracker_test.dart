import 'package:flutter_test/flutter_test.dart';
import 'package:app_usage_tracker/app_usage_tracker.dart';
import 'package:app_usage_tracker/src/app_usage_tracker_platform_interface.dart';
import 'package:app_usage_tracker/src/app_usage_tracker_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockAppUsageTrackerPlatform
    with MockPlatformInterfaceMixin
    implements AppUsageTrackerPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<Map<String, int>> getTodayUsage() {
    // TODO: implement getTodayUsage
    throw UnimplementedError();
  }
}

void main() {
  final AppUsageTrackerPlatform initialPlatform = AppUsageTrackerPlatform.instance;

  test('$MethodChannelAppUsageTracker is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelAppUsageTracker>());
  });

  test('getTodayUsage returns mocked data', () async {
    final tracker = AppUsageTracker();
    final result = await tracker.getTodayUsage();

    expect(result['com.whatsapp'], 30);
    expect(result.isNotEmpty, true);
  });

}
