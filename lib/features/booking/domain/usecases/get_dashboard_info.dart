import 'package:car_fix_app/features/booking/domain/repositories/booking_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/dashboard_entity.dart';

class GetDashboardInfo {
  final BookingRepository bookingRepository;
  const GetDashboardInfo({required this.bookingRepository});
  Future<Either<Failure, DashboardEntity>> call() async {
    final dashboard = await bookingRepository.getDashboardData();
    print(dashboard);
    return dashboard;
  }
}
