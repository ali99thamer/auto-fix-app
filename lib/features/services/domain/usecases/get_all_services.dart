import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/services/domain/entity/service.dart';
import 'package:dartz/dartz.dart';
import 'package:car_fix_app/features/services/domain/repositories/service_repository.dart';

class GetAllServicesUseCase {
  final ServiceRepository repository;

  GetAllServicesUseCase({required this.repository});

  Future<Either<Failure, List<Service>>> call({
    int page = 1,
    int limit = 10,
  }) async {
    return await repository.getAllServices(page: page, limit: limit);
  }
}
