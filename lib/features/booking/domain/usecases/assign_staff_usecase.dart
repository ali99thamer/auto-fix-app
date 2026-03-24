import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../repositories/booking_repository.dart';

class AssignStaffUseCase {
  final BookingRepository bookingRepository;

  AssignStaffUseCase({required this.bookingRepository});

  Future<Either<Failure, String>> call({
    required int bookingId,
    required String engineerEmail,
    required List<String> technicianEmails,
    required String scheduleTime,
  }) async {
    return await bookingRepository.assignStaff(
      bookingId: bookingId,
      engineerEmail: engineerEmail,
      technicianEmails: technicianEmails,
      scheduleTime: scheduleTime,
    );
  }
}
