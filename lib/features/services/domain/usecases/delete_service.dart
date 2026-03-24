import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/services/domain/repositories/service_repository.dart';
import 'package:dartz/dartz.dart';

class DeleteServiceUseCase {
  final ServiceRepository repository;

  DeleteServiceUseCase({required this.repository});

  Future<Either<Failure, Unit>> call(String name) async {
    return await repository.deleteService(name);
  }
}
