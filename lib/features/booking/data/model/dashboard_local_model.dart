import 'package:isar_community/isar.dart';

import 'booking_local_model.dart'; // Import your BookingLocal collection

part 'dashboard_local_model.g.dart';

@Collection()
class DashboardLocal {
  Id id = 0;
  int? total;
  int? pending;
  int? completed;
  int? cancelled;
  int? inProgress;

  // This creates a relationship to the BookingLocal collection.
  // IsarLinks acts like a List that stays in sync with the database.
  final recentBookings = IsarLinks<BookingLocal>();

  // Helper method to convert Entity to Local for saving
  // Note: Mapping the links happens in the Data Source/Repository
  static DashboardLocal fromEntity(dynamic entity) {
    return DashboardLocal()
      ..total = entity.total
      ..pending = entity.pending
      ..completed = entity.completed
      ..cancelled = entity.cancelled
      ..inProgress = entity.inProgress;
  }
}
