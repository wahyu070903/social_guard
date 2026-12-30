import 'package:usage_stats/usage_stats.dart';

class UsageService {
  Future <bool> hasPermission() async {
    return await UsageStats.checkUsagePermission() ?? false;
  }

  Future <void> requestPermission() async {
    await UsageStats.grantUsagePermission();
  }

  Future <Map<String, UsageInfo>> getTodayUsage() async {
    final now = DateTime.now();
    final start = DateTime(
      now.year,
      now.month,
      now.day,
    );

    final usage = await UsageStats.queryAndAggregateUsageStats(start, now);

    return usage;
  }
}