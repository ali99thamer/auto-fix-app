import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/services/domain/entity/service.dart';
import 'package:car_fix_app/features/services/domain/repositories/service_repository.dart';
import 'package:dartz/dartz.dart';

class CreateServiceUseCase {
  final ServiceRepository repository;

  CreateServiceUseCase({required this.repository});

  Future<Either<Failure, Service>> call(
    Service service, {
    String? imagePath,
  }) async {
    return await repository.createService(service, imagePath: imagePath);
  }
}
