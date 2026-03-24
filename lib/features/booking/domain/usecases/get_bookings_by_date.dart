import 'package:car_fix_app/features/booking/domain/entities/booking_entity.dart';
import 'package:car_fix_app/features/booking/domain/repositories/booking_repository.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';

class GetBookingsByDateUseCase {
  final BookingRepository repository;

  GetBookingsByDateUseCase({required this.repository});

  Future<Either<Failure, List<Booking>>> call(String date) {
    return repository.getBookingsByDate(date);
  }
}
