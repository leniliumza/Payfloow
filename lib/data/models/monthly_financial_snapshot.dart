class FinancialSnapshot {
  final DateTime periodStart;
  final DateTime periodEnd;
  final double revenue;
  final double expenses;

  const FinancialSnapshot({
    required this.periodStart,
    required this.periodEnd,
    required this.revenue,
    required this.expenses,
  });

  double get profit => revenue - expenses;
}