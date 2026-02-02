enum ActivityType {
  income,
  expense,
  invoicePaid,
  invoiceSent,
  refund,
}

enum ActivityDirection {
  inflow,
  outflow,
}

class ActivityItem{
  final String id;
  final ActivityType type;
  final ActivityDirection direction;
  final double amount;
  final String title;
  final String subtitle;
  final DateTime timestamp;

  const ActivityItem({
    required this.id,
    required this.type,
    required this.direction,
    required this.amount,
    required this.title,
    required this.subtitle,
    required this.timestamp,
  });
}