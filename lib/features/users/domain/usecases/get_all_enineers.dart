import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:car_fix_app/features/users/domain/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetAllEngineersUseCase {
  final UserRepository userRepository;
  const GetAllEngineersUseCase({required this.userRepository});
  Future<Either<Failure, List<User>>> call() {
    return userRepository.getAllEngineers();
  }
}
