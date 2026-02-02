import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:payflow/state/dashboard_state/dashboard_financials_provider.dart';

double percentageChange({
  required double current,
  required double previous,
}) {
  if (previous == 0) return 0;
  return ((current - previous) / previous) * 100;
}

final incomeDeltaProvider = Provider<double>((ref) {
  final data = ref.watch(dashboardFinancialsProvider);

  if (data.length < 2) return 0;

  final latest = data.last.revenue;
  final previous = data[data.length - 2].revenue;

  return percentageChange(
    current: latest,
    previous: previous,
  );
});

final expenseDeltaProvider = Provider<double>((ref) {
  final data = ref.watch(dashboardFinancialsProvider);

  if (data.length < 2) return 0;

  final latest = data.last.expenses;
  final previous = data[data.length - 2].expenses;

  return percentageChange(
    current: latest,
    previous: previous,
  );
});