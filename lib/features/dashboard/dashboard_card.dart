import 'package:flutter/material.dart';
import 'package:payflow/configs/app_colors.dart';

// this is going to be a reusable kpi style card for the dashboard

/// it'll be responsible for 
/// - visual structure (padding, background, radius)
/// - information hierarchy (title -> value -> delta)
/// - semantic meaning (positive vs negative change)
/// - optionally hosting a child widget
/// 
/// the card itself will not fetch any data but it'll present the data passed into it

class DashboardCard extends StatelessWidget {
  final String title;
  final String value; // primary value users will care about $$$
  final double delta; // this will represent the percentage changed compared to a previous period
  final String deltaLabel;
  final Widget? child;

  const DashboardCard({
    super.key,
    required this.title,
    required this.value,
    required this.delta,
    required this.deltaLabel,
    this.child,
  });

  /// determines whter the delta represents growth or decline
  /// this is logic, not ui so we might put this in a provider later on
  /// the ui will later react to this value
  bool get _isPositive => delta >= 0;

  @override
  Widget build(BuildContext context) {
    final deltaColor = _isPositive ? Colors.green : AppColors.overdueColor;
    final deltaSign = _isPositive ? '+' : '';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.secondaryAccent,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primaryAccent.withOpacity(0.6),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.titleColor.withOpacity(0.8),
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: 8),

          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.titleColor,
            ),
          ),

          const SizedBox(height: 4),

          RichText(
            text: TextSpan(
              text: '$deltaLabel ',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textColor.withOpacity(0.7),
              ),
              children: [
                TextSpan(
                  text: '$deltaSign${delta.toStringAsFixed(1)}%',
                  style: TextStyle(
                    fontSize: 12,
                    color: deltaColor,
                    fontWeight: FontWeight.w600,
                  )
                ),
              ],
            ),
          ),

          if (child != null) ...[
            const SizedBox(height: 16),
            child!,
          ],
        ],
      ),
    );
  }
}