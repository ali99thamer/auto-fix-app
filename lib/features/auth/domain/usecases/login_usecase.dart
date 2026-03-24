import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:car_fix_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class LoginUseCase {
  final AuthRepository authRepository;
  const LoginUseCase({required this.authRepository});
  Future<Either<Failure, User>> call(User user) {
    return authRepository.login(user);
  }
}
