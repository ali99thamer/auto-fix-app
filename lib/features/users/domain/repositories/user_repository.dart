import 'package:dartz/dartz.dart';

import '../../../../../core/errors/failure.dart';
import '../../../auth/domain/entity/user_info.dart';

abstract class UserRepository {
  Future<Either<Failure, List<User>>> getAllUsers({
    required int page,
    required int limit,
  });

  Future<Either<Failure, List<User>>> getAllCustomers();

  Future<Either<Failure, List<User>>> getAllEngineers();

  Future<Either<Failure, List<User>>> getAllTechnicians();

  Future<Either<Failure, User>> getMyInfo();

  Future<Either<Failure, User>> getUserByEmail({required String email});

  Future<Either<Failure, User>> updateUser({required User user});

  Future<Either<Failure, User>> updateMyInfo({required User user});

  Future<Either<Failure, User>> updateMyPhoto({required String imagePath});

  Future<Either<Failure, Unit>> deActiveUser({required String email});

  Future<Either<Failure, Unit>> reactiveUser({required String email});
}
