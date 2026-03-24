import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class RequestOTPUseCase {
  final AuthRepository authRepository;
  const RequestOTPUseCase({required this.authRepository});

  Future<Either<Failure, Unit>> call({required String email}) {
    return authRepository.requestOTP(email: email);
  }
}

class VerifyOTPUseCase {
  final AuthRepository authRepository;
  const VerifyOTPUseCase({required this.authRepository});
  Future<Either<Failure, Unit>> call({
    required String email,
    required String code,
  }) {
    return authRepository.verifyOTP(email: email, code: code);
  }
}
