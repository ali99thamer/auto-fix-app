import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/booking_entity.dart';
import '../repositories/booking_repository.dart';

class GetMyBookingsUseCase {
  final BookingRepository bookingRepository;

  GetMyBookingsUseCase({required this.bookingRepository});

  Future<Either<Failure, List<Booking>>> call() {
    return bookingRepository.getMyBookings();
  }
}
