import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';

abstract class AuthRepository {
  Future<Either<Failure, Unit>> register(User user);
  Future<Either<Failure, User>> login(User user);
  Future<Either<Failure, Unit>> logout();
  Future<Either<Failure, Unit>> requestOTP({required String email});
  Future<Either<Failure, Unit>> verifyOTP({
    required String email,
    required String code,
  });
  Future<Either<Failure, Unit>> resetPassword({
    required String email,
    required String password,
  });
  Future<Either<Failure, Unit>> changePassword({
    required String email,
    required String currentPassword,
    required String newPassword,
  });
  Future<Either<Failure, Unit>> changePasswordFirstTime({
    required String email,
    required String currentPassword,
    required String newPassword,
  });
}
