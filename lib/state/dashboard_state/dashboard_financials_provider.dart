import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:payflow/data/models/monthly_financial_snapshot.dart';
import 'package:payflow/mocks/mock_financials.dart';
import 'package:payflow/state/dashboard_state/dashboard_time_range.dart';
import 'package:payflow/state/dashboard_state/dashboard_time_range_provider.dart';

final dashboardFinancialsProvider =
    Provider<List<FinancialSnapshot>>((ref) {
      final range = ref.watch(dashboardTimeRangeProvider);

      switch (range) { 
        case DashboardTimeRange.thisMonth:
          return mockThisMonth;

        case DashboardTimeRange.last30Days:
          return mockLast30Days;

        case DashboardTimeRange.thisYear:
          return mockThisYear;
      }
});

final totalIncomeProvider = Provider<double>((ref) {
  final data = ref.watch(dashboardFinancialsProvider);
  return data.fold(0.0, (sum, item) => sum + item.revenue);
});

final totalExpensesProvider = Provider<double>((ref) {
  final data = ref.watch(dashboardFinancialsProvider);
  return data.fold(0.0, (sum, item) => sum + item.expenses);
});

