import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class ResetPasswordUseCase {
  final AuthRepository authRepository;
  const ResetPasswordUseCase({required this.authRepository});

  Future<Either<Failure, Unit>> call({
    required String email,
    required String password,
  }) {
    return authRepository.resetPassword(email: email, password: password);
  }
}
