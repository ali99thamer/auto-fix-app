import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/services/domain/entity/service.dart';
import 'package:car_fix_app/features/services/domain/repositories/service_repository.dart';
import 'package:dartz/dartz.dart';

class GetDeactivatedServicesUseCase {
  final ServiceRepository repository;

  GetDeactivatedServicesUseCase({required this.repository});

  Future<Either<Failure, List<Service>>> call({
    required int page,
    required int limit,
  }) {
    return repository.getDeactivatedServices(page: page, limit: limit);
  }
}
