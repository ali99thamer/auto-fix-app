import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/services/domain/entity/service.dart';
import 'package:dartz/dartz.dart';

abstract class ServiceRepository {
  Future<Either<Failure, List<Service>>> getAllServices({
    int page = 1,
    int limit = 10,
  });
  Future<Either<Failure, List<Service>>> getDeactivatedServices({
    int page = 1,
    int limit = 10,
  });
  Future<Either<Failure, Unit>> reactivateService(String serviceId);
  Future<Either<Failure, Service>> getServiceByName(String name);
  Future<Either<Failure, Service>> createService(
    Service service, {
    String? imagePath,
  });
  Future<Either<Failure, Service>> updateService(
    Service service, {
    String? imagePath,
    required String oldName,
  });
  Future<Either<Failure, Unit>> deleteService(String name);
  Future<Either<Failure, Unit>> patchServiceImage(String id, String image);
}
