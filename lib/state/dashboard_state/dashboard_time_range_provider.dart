// import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'dashboard_time_range.dart';

final dashboardTimeRangeProvider =
    StateProvider<DashboardTimeRange>(
      (ref) => DashboardTimeRange.thisMonth,
    );