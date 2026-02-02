import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:payflow/data/models/activity_item.dart';
import 'package:payflow/mocks/mock_activity_items.dart';

/// this is gonna provide the list of activity events in the system
///  this is raw, unfiltered data
final activitySourceProvider = Provider<List<ActivityItem>>((ref) {
  return mockActivityItems;
});