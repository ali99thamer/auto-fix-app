import 'package:car_fix_app/core/connection/network.dart';
import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/vehicle/domain/entities/vehicle.dart';
import 'package:car_fix_app/features/vehicle/domain/repositories/vehicle_repository.dart';
import 'package:dartz/dartz.dart';

class VehicleRepositoryImp implements VehicleRepository {
  final NetworkInfo networkInfo;
  VehicleRepositoryImp({required this.networkInfo});
  @override
  Future<Either<Failure, Vehicle>> createVehicle(Vehicle vehicle) {
    // TODO: implement createVehicle
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<Vehicle>>> getMyVehicle() {
    // TODO: implement getMyVehicle
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Vehicle>> updateVehicle(Vehicle vehicle) {
    // TODO: implement updateVehicle
    throw UnimplementedError();
  }
}
