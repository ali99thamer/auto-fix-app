import 'package:car_fix_app/core/connection/network.dart';
import 'package:car_fix_app/core/errors/exception.dart';
import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/users/domain/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../auth/data/model/user_model.dart';
import '../../../auth/domain/entity/user_info.dart';
import '../source/user_local_datasource.dart';
import '../source/user_remote_datasource.dart';

class UserRepositoryImp implements UserRepository {
  final NetworkInfo networkInfo;
  final UserRemoteDataSource remote;
  final UserLocalDataSource local;

  const UserRepositoryImp({
    required this.networkInfo,
    required this.remote,
    required this.local,
  });

  /// دالة التنفيذ المركزية المحدثة
  Future<Either<Failure, T>> _execute<T>(
    Future<T> Function() remoteCall, {
    Future<T> Function()? localCall,
    Future<void> Function(T result)? cache,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteCall();
        if (cache != null) {
          await cache(result);
        }
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } on UnauthorizedException {
        return const Left(UnauthorizedFailure());
      } on UnexpectedException catch (e) {
        return Left(UnExpectedFailure(message: e.message));
      } on ServerDownException {
        // إذا سقط السيرفر، نحاول جلب البيانات المحلية إن وجدت
        if (localCall != null) {
          return await _tryGetLocal(localCall);
        }
        return const Left(ServerDownFailure());
      } catch (e) {
        return Left(UnExpectedFailure(message: e.toString()));
      }
    } else {
      // في حالة عدم وجود اتصال بالإنترنت
      if (localCall != null) {
        return await _tryGetLocal(localCall);
      }
      return const Left(OfflineFailure());
    }
  }

  /// دالة داخلية لمحاولة جلب البيانات المحلية والتعامل مع EmptyCacheException
  Future<Either<Failure, T>> _tryGetLocal<T>(
    Future<T> Function() localCall,
  ) async {
    try {
      final result = await localCall();
      return Right(result);
    } on EmptyCacheException {
      return const Left(EmptyCacheFailure());
    } catch (e) {
      return Left(UnExpectedFailure(message: e.toString()));
    }
  }

  // =================== USERS (WITH CACHE) ===================

  @override
  Future<Either<Failure, List<User>>> getAllUsers({
    required int page,
    required int limit,
  }) {
    return _execute<List<User>>(
      () => remote.getAllUsers(page: page, limit: limit),
      localCall: () => local.getAllUsers(page: page, limit: limit),
      cache: (users) async {
        final models = users.map((e) => UserModel.fromEntity(e)).toList();
        await local.cacheAllUsers(models);
      },
    );
  }

  @override
  Future<Either<Failure, List<User>>> getAllCustomers() {
    return _execute<List<User>>(
      remote.getAllCustomers,
      localCall: local.getCustomers,
      cache: (users) async {
        final models = users.map((e) => UserModel.fromEntity(e)).toList();
        await local.cacheCustomers(models);
      },
    );
  }

  @override
  Future<Either<Failure, List<User>>> getAllEngineers() {
    return _execute<List<User>>(
      remote.getAllEngineers,
      localCall: local.getEngineers,
      cache: (users) async {
        final models = users.map((e) => UserModel.fromEntity(e)).toList();
        await local.cacheEngineers(models);
      },
    );
  }

  @override
  Future<Either<Failure, List<User>>> getAllTechnicians() {
    return _execute<List<User>>(
      remote.getAllTechnician,
      localCall: local.getTechnicians,
      cache: (users) async {
        final models = users.map((e) => UserModel.fromEntity(e)).toList();
        await local.cacheTechnicians(models);
      },
    );
  }

  // =================== SINGLE USER (PROFILE) ===================

  @override
  Future<Either<Failure, User>> getMyInfo() {
    return _execute<User>(
      () => remote.getMyInfo(),
      localCall: () async {
        final model = await local.getMe();
        return User.fromModel(model);
      },
      cache: (user) async {
        final model = UserModel.fromEntity(user);
        await local.cacheMe(model);
      },
    );
  }

  @override
  Future<Either<Failure, User>> getUserByEmail({required String email}) {
    // جلب مستخدم معين لا يحتاج كاش غالباً
    return _execute<User>(() async {
      final model = await remote.getUserByEmail(email: email);
      return User.fromModel(model);
    });
  }

  // =================== UPDATES ===================

  @override
  Future<Either<Failure, User>> updateUser({required User user}) {
    return _execute<User>(() async {
      final model = UserModel.fromEntity(user);
      await remote.updateUser(model);
      return user;
    });
  }

  @override
  Future<Either<Failure, User>> updateMyInfo({required User user}) {
    return _execute<User>(() async {
      final model = UserModel.fromEntity(user);
      await remote.updateUser(model);
      await local.cacheMe(model);
      return user;
    });
  }

  @override
  Future<Either<Failure, User>> updateMyPhoto({required String imagePath}) {
    return _execute<User>(() async {
      final model = await remote.updateMyPhoto(imagePath: imagePath);
      await local.cacheMe(model);
      return User.fromModel(model);
    });
  }

  // =================== STATUS ===================

  @override
  Future<Either<Failure, Unit>> deActiveUser({required String email}) {
    return _execute<Unit>(() async {
      await remote.deActiveUser(email: email);
      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> reactiveUser({required String email}) {
    return _execute<Unit>(() async {
      await remote.reactiveUser(email: email);
      return unit;
    });
  }
}
