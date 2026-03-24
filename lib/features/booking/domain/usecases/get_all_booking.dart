import 'package:car_fix_app/features/booking/domain/entities/booking_entity.dart';
import 'package:car_fix_app/features/booking/domain/repositories/booking_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';

class GetAllBookingUseCase {
  final BookingRepository bookingRepository;
  GetAllBookingUseCase({required this.bookingRepository});
  Future<Either<Failure, List<Booking>>> call({
    required int page,
    required int limit,
  }) {
    return bookingRepository.getAllBooking(page: page, limit: limit);
  }
}
