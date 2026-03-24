import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../repositories/auth_repository.dart';

class LogOutUseCase {
  final AuthRepository authRepository;
  const LogOutUseCase({required this.authRepository});
  Future<Either<Failure, Unit>> call() {
    return authRepository.logout();
  }
}
