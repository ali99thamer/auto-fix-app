import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/services/domain/repositories/service_repository.dart';
import 'package:dartz/dartz.dart';

class ReactivateServiceUseCase {
  final ServiceRepository repository;

  ReactivateServiceUseCase({required this.repository});

  Future<Either<Failure, Unit>> call(String serviceName) {
    return repository.reactivateService(serviceName);
  }
}
