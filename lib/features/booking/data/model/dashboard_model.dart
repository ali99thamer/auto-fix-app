import '../../domain/entities/dashboard_entity.dart';
import 'booking_model.dart';

class DashboardModel extends DashboardEntity {
  const DashboardModel({
    super.total,
    super.pending,
    super.completed,
    super.cancelled,
    super.inProgress,
    super.recentBookings,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    // Navigate to the 'stats' object if it exists
    final stats = json['stats'] as Map<String, dynamic>?;
    return DashboardModel(
      total: stats?['total'],
      pending: stats?['pending'],
      completed: stats?['completed'],
      cancelled: stats?['cancelled'],
      inProgress: stats?['in_progress'],
      recentBookings: (json['recent_bookings'] as List?)
          ?.map((bookingJson) => BookingModel.fromJson(bookingJson))
          .toList(),
    );
  }
}
