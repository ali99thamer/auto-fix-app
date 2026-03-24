import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/booking/domain/entities/booking_entity.dart';
import 'package:car_fix_app/features/booking/domain/entities/dashboard_entity.dart';
import 'package:dartz/dartz.dart';

abstract class BookingRepository {
  Future<Either<Failure, List<Booking>>> getAllBooking({
    required int page,
    required int limit,
  });
  Future<Either<Failure, DashboardEntity>> getDashboardData();
  Future<Either<Failure, String>> assignStaff({
    required int bookingId,
    required String engineerEmail,
    required List<String> technicianEmails,
    required String scheduleTime,
  });
  Future<Either<Failure, String>> cancelBooking({required int bookingId});
  Future<Either<Failure, List<Booking>>> getBookingsByDate(String date);
  Future<Either<Failure, List<Booking>>> getMyBookings();
}
