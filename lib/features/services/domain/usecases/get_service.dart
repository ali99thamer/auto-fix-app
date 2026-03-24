import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/services/domain/entity/service.dart';
import 'package:dartz/dartz.dart';
import 'package:car_fix_app/features/services/domain/repositories/service_repository.dart';

class GetServiceUseCase {
  final ServiceRepository repository;

  GetServiceUseCase({required this.repository});

  Future<Either<Failure, Service>> call(String name) async {
    return await repository.getServiceByName(name);
  }
}
