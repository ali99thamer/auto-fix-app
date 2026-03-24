import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/vehicle.dart';
import '../repositories/vehicle_repository.dart';

class GetMyVehiclesUseCase {
  final VehicleRepository vehicleRepository;
  const GetMyVehiclesUseCase({required this.vehicleRepository});
  Future<Either<Failure, List<Vehicle>>> call({
    required int page,
    required int limit,
  }) {
    return vehicleRepository.getMyVehicle();
  }
}
