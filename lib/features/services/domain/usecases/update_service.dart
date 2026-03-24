import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/services/domain/entity/service.dart';
import 'package:car_fix_app/features/services/domain/repositories/service_repository.dart';
import 'package:dartz/dartz.dart';

class UpdateServiceUseCase {
  final ServiceRepository repository;

  UpdateServiceUseCase({required this.repository});

  Future<Either<Failure, Service>> call(
    Service service, {
    String? imagePath,
    required String oldName,
  }) async {
    return await repository.updateService(
      service,
      imagePath: imagePath,
      oldName: oldName,
    );
  }
}
