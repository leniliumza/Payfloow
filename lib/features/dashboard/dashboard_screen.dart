import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:payflow/configs/app_colors.dart';
import 'package:payflow/features/dashboard/dashboard_card.dart';
import 'package:payflow/features/dashboard/dashboard_chart.dart';
import 'package:payflow/state/dashboard_state/dashboard_financials_provider.dart';
import 'package:payflow/state/dashboard_state/dashboard_kpi_providers.dart';
import 'package:payflow/state/dashboard_state/dashboard_time_range.dart';
import 'package:payflow/state/dashboard_state/dashboard_time_range_provider.dart';
import 'package:payflow/widgets/common/buttons/app_primary_button.dart';
//import 'package:payflow/widgets/common/buttons/app_secondary_button.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timeRange = ref.watch(dashboardTimeRangeProvider);
    final financials = ref.watch(dashboardFinancialsProvider);

    final totalIncome = ref.watch(totalIncomeProvider);
    final totalExpenses = ref.watch(totalExpensesProvider);

    final incomeDelta = ref.watch(incomeDeltaProvider);
    final expenseDelta = ref.watch(expenseDeltaProvider);


    return Scaffold(
      appBar: AppBar(
        leading: const CircleAvatar(
          radius: 20,
          backgroundColor: Colors.blueGrey,
        ),
        title: Text(
          'PayFloow',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.secondaryAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
            color: Colors.white,
          )
        ],
      ),

      body: Container(
        color: AppColors.secondaryColor,
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Good Morning, Muna',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.titleColor,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  AppPrimaryButton(
                    label: 'This month',
                    onPressed: () {
                      ref.read(dashboardTimeRangeProvider.notifier).state =
                          DashboardTimeRange.thisMonth;
                    },
                    isActive: timeRange == DashboardTimeRange.thisMonth
                  ),

                  const SizedBox(width: 6),

                  AppPrimaryButton(
                    label: 'Last 30 Days',
                    onPressed: () {
                      ref.read(dashboardTimeRangeProvider.notifier).state =
                          DashboardTimeRange.last30Days;
                    },
                    isActive: timeRange == DashboardTimeRange.last30Days,
                  ),
                  const SizedBox(width:6),

                  AppPrimaryButton(
                    label: 'This Year',
                    onPressed: () {
                      ref.read(dashboardTimeRangeProvider.notifier).state =
                          DashboardTimeRange.thisYear;
                    },
                    isActive: timeRange == DashboardTimeRange.thisYear,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              DashboardCard(
                title: 'Total Income',
                value: 'R${totalIncome.toStringAsFixed(2)}',
                delta: incomeDelta,
                deltaLabel: _deltaLabel(timeRange),
                child: DashboardChart(
                  data: financials,
                ),
              ),

              const SizedBox(height: 16),

              DashboardCard(
                title: 'Total Expenses',
                value: 'R${totalExpenses.toStringAsFixed(2)}',
                delta: expenseDelta,
                deltaLabel: _deltaLabel(timeRange),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  AppPrimaryButton(
                    label: 'Creaate Invoice',
                    onPressed: () {},
                  ),

                  const SizedBox(width: 16),

                  AppPrimaryButton(
                    label: 'Capture Invoice',
                    onPressed: () {},
                  ),
                ],
              ),

              const SizedBox(height: 16),

              
            ],
          ),
        ),
      ),
    );
  }
  String _deltaLabel(DashboardTimeRange range) {
    switch (range) {
      case DashboardTimeRange.thisMonth:
        return 'This Month';
      case DashboardTimeRange.last30Days:
        return 'Last 30 Days';
      case DashboardTimeRange.thisYear:
        return 'This Year';
    }
  }
}