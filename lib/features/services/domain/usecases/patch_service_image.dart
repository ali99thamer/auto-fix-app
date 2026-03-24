import 'package:car_fix_app/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:car_fix_app/features/services/domain/repositories/service_repository.dart';

class PatchServiceImageUseCase {
  final ServiceRepository repository;

  PatchServiceImageUseCase({required this.repository});

  Future<Either<Failure, Unit>> call(String name, String image) async {
    return await repository.patchServiceImage(name, image);
  }
}
