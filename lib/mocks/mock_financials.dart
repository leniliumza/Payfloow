import 'package:payflow/data/models/monthly_financial_snapshot.dart';

final List<FinancialSnapshot> mockThisMonth = [
  FinancialSnapshot(
    periodStart: DateTime(2026, 1, 1),
    periodEnd: DateTime(2026, 1, 7),
    revenue: 12000,
    expenses: 7000,
  ),
  FinancialSnapshot(
    periodStart: DateTime(2026, 1, 8),
    periodEnd: DateTime(2026, 1, 14),
    revenue: 14500,
    expenses: 8200,
  ),
  FinancialSnapshot(
    periodStart: DateTime(2026, 1, 15),
    periodEnd: DateTime(2026, 1, 21),
    revenue: 13800,
    expenses: 7900,
  ),
  FinancialSnapshot(
    periodStart: DateTime(2026, 1, 22),
    periodEnd: DateTime(2026, 1, 31),
    revenue: 16000,
    expenses: 8800,
  ),
];

final List<FinancialSnapshot> mockLast30Days = [
  FinancialSnapshot(
    periodStart: DateTime(2025, 12, 1),
    periodEnd: DateTime(2025, 12, 15),
    revenue: 27000,
    expenses: 15800,
  ),
  FinancialSnapshot(
    periodStart: DateTime(2025, 12, 16),
    periodEnd: DateTime(2025, 12, 31),
    revenue: 29500,
    expenses: 17100,
  ),
];

final List<FinancialSnapshot> mockThisYear = [
  FinancialSnapshot(
    periodStart: DateTime(2026, 1, 1),
    periodEnd: DateTime(2026, 1, 31),
    revenue: 45000,
    expenses: 28000,
  ),
  FinancialSnapshot(
    periodStart: DateTime(2026, 2, 1),
    periodEnd: DateTime(2026, 2, 28),
    revenue: 48000,
    expenses: 29500,
  ),
  FinancialSnapshot(
    periodStart: DateTime(2026, 3, 1),
    periodEnd: DateTime(2026, 3, 31),
    revenue: 52000,
    expenses: 31000,
  ),
  FinancialSnapshot(
    periodStart: DateTime(2026, 4, 1),
    periodEnd: DateTime(2026, 4, 30),
    revenue: 50000,
    expenses: 30500,
  ),
];

