import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:payflow/configs/app_colors.dart';
import 'package:payflow/data/models/monthly_financial_snapshot.dart';

class DashboardChart extends StatelessWidget {
  final List<FinancialSnapshot> data;

  const DashboardChart({
    super.key,
    required this.data,
  });

  List<FlSpot> _incomeToSpots() {
    return List.generate(data.length, (index) {
      return FlSpot(
        index.toDouble(),
        data[index].revenue,
      );
    });
  }

  // calculate y-axis bounds
  double get _minRevenue => 
      data.map((e) => e.revenue).reduce((a, b) => a < b ? a : b);

  double get _maxRevenue => 
      data.map((e) => e.revenue).reduce((a, b) => a > b ? a : b);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(16),
        ),
        color: AppColors.primaryAccent.withOpacity(0.5),
      ),
      child: LineChart(
        LineChartData(
          minY: _minRevenue * 0.95,
          maxY: _maxRevenue * 1.05,
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(show: false),
          lineTouchData: LineTouchData(enabled: false),
          borderData: FlBorderData(show: false),

          lineBarsData: [
            LineChartBarData(
              spots: _incomeToSpots(),
              color: AppColors.primaryColor.withOpacity(0.5),
              barWidth: 2,
              isCurved: true,
              dotData: FlDotData(show: false),

              // soft are fill
              belowBarData: BarAreaData(
                show: true,
                color: AppColors.primaryColor.withOpacity(0.15),
              )
            ),
          ],
        ),
      ),
    );
  }
}