import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:car_fix_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class RegisterUseCase {
  final AuthRepository authRepository;
  const RegisterUseCase({required this.authRepository});

  Future<Either<Failure, Unit>> call(User user) {
    return authRepository.register(user);
  }
}
