import 'package:hive_flutter/hive_flutter.dart';

class CacheService {
  CacheService._();

  static const String dashboardBoxName = 'dashboard_cache';

  static Future<void> init() async {
    await Hive.openBox<dynamic>(dashboardBoxName);
  }

  static Box<dynamic> get dashboardBox => Hive.box<dynamic>(dashboardBoxName);

  static DateTime? get lastDashboardSync {
    final value = dashboardBox.get('last_sync') as String?;
    return value == null ? null : DateTime.tryParse(value);
  }

  static Future<void> markDashboardSynced() {
    return dashboardBox.put('last_sync', DateTime.now().toIso8601String());
  }

  static Future<void> clear() async {
    await dashboardBox.clear();
  }
}
