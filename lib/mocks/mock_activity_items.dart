import 'package:payflow/data/models/activity_item.dart';

final List<ActivityItem> mockActivityItems = [
  ActivityItem(
    id: 'a1',
    type: ActivityType.income,
    direction: ActivityDirection.inflow,
    amount: 8500.00,
    title: 'Invoice paid',
    subtitle: 'Acme Consulting',
    timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
  ),

  ActivityItem(
    id: 'a2',
    type: ActivityType.expense,
    direction: ActivityDirection.outflow,
    amount: 1200.00,
    title: 'Office supplies',
    subtitle: 'Stationery World',
    timestamp: DateTime.now().subtract(const Duration(hours: 3)),
  ),

  ActivityItem(
    id: 'a3',
    type: ActivityType.invoiceSent,
    direction: ActivityDirection.inflow,
    amount: 15000.00,
    title: 'Invoice sent',
    subtitle: 'BlueWave Ltd',
    timestamp: DateTime.now().subtract(const Duration(hours: 20)),
  ),

  ActivityItem(
    id: 'a4',
    type: ActivityType.expense,
    direction: ActivityDirection.outflow,
    amount: 450.00,
    title: 'Transport',
    subtitle: 'Uber',
    timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
  ),

  ActivityItem(
    id: 'a5',
    type: ActivityType.refund,
    direction: ActivityDirection.inflow,
    amount: 600.00,
    title: 'Refund received',
    subtitle: 'Cloud Services',
    timestamp: DateTime.now().subtract(const Duration(days: 2)),
  ),

  ActivityItem(
    id: 'a6',
    type: ActivityType.expense,
    direction: ActivityDirection.outflow,
    amount: 3200.00,
    title: 'Equipment purchase',
    subtitle: 'TechMart',
    timestamp: DateTime.now().subtract(const Duration(days: 4)),
  ),

  ActivityItem(
    id: 'a7',
    type: ActivityType.invoicePaid,
    direction: ActivityDirection.inflow,
    amount: 22000.00,
    title: 'Invoice paid',
    subtitle: 'Nova Industries',
    timestamp: DateTime.now().subtract(const Duration(days: 6)),
  ),
];
