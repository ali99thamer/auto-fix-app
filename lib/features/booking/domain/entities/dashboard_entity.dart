import 'package:equatable/equatable.dart';

import 'booking_entity.dart';

class DashboardEntity extends Equatable {
  final int? total;
  final int? pending;
  final int? completed;
  final int? cancelled;
  final int? inProgress;
  final List<Booking>? recentBookings;

  const DashboardEntity({
    this.total,
    this.pending,
    this.completed,
    this.cancelled,
    this.inProgress,
    this.recentBookings,
  });

  @override
  List<Object?> get props => [
    total,
    pending,
    completed,
    cancelled,
    inProgress,
    recentBookings,
  ];
}
