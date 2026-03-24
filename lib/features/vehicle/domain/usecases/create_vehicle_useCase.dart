import 'package:car_fix_app/features/vehicle/domain/repositories/vehicle_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/vehicle.dart';

class CreateVehicleUseCase {
  final VehicleRepository vehicleRepository;
  const CreateVehicleUseCase({required this.vehicleRepository});
  Future<Either<Failure, Vehicle>> call(Vehicle vehicle) {
    return vehicleRepository.createVehicle(vehicle);
  }
}
