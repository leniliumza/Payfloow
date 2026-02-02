import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:payflow/data/models/activity_item.dart';
import 'package:payflow/mocks/mock_activity_items.dart';
import 'package:payflow/state/dashboard_state/dashboard_time_range.dart';
import 'package:payflow/state/dashboard_state/dashboard_time_range_provider.dart';
import 'activity_source_provider.dart';

final activityItemProvider =
    Provider<List<ActivityItem>>((ref) {
      final allActivity = ref.watch(activitySourceProvider);
      final timeRange = ref.watch(dashboardTimeRangeProvider);

      final now = DateTime.now();

      DateTime rangeStart;
      
      switch (timeRange) {
        case DashboardTimeRange.thisMonth:
          rangeStart = DateTime(now.year, now.month, 1);
          break;
        
        case DashboardTimeRange.last30Days:
          rangeStart = now.subtract(const Duration(days: 30));
          break;

        case DashboardTimeRange.thisYear:
          rangeStart = DateTime(now.year, 1, 1);
          break;
      }

      final filtered = allActivity
          .where((activity) => activity.timestamp.isAfter(rangeStart))
          .toList();

      filtered.sort(
        (a, b) => b.timestamp.compareTo(a.timestamp),
      );

      return filtered;
    }); 