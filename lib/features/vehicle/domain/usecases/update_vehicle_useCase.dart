import 'package:car_fix_app/features/vehicle/domain/repositories/vehicle_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/vehicle.dart';

class UpdateVehicleUsecase {
  final VehicleRepository vehicleRepository;
  const UpdateVehicleUsecase({required this.vehicleRepository});
  Future<Either<Failure, Vehicle>> call(Vehicle vehicle) {
    return vehicleRepository.updateVehicle(vehicle);
  }
}
