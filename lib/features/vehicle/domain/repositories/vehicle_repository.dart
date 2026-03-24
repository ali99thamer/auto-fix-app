import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/vehicle/domain/entities/vehicle.dart';
import 'package:dartz/dartz.dart';

abstract class VehicleRepository {
  Future<Either<Failure, List<Vehicle>>> getMyVehicle();
  Future<Either<Failure, Vehicle>> createVehicle(Vehicle vehicle);
  Future<Either<Failure, Vehicle>> updateVehicle(Vehicle vehicle);
}
