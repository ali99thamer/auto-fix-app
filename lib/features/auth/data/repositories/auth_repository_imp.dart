import 'package:car_fix_app/core/connection/network.dart';
import 'package:car_fix_app/core/errors/exception.dart';
import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/auth/data/model/user_model.dart';
import 'package:car_fix_app/features/auth/data/source/remote_data_source.dart';
import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:car_fix_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepositoryImp implements AuthRepository {
  final NetworkInfo networkInfo;
  final AuthRemoteDataSource authRemoteDataSource;
  final SharedPreferences sharedPreferences;

  AuthRepositoryImp({
    required this.networkInfo,
    required this.authRemoteDataSource,
    required this.sharedPreferences,
  });

  /// دالة معالجة الطلبات المركزية (تم تحديثها لتشمل كل أنواع الـ Exceptions)
  Future<Either<Failure, T>> _handleRequest<T>(
    Future<T> Function() request,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await request();
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } on UnauthorizedException {
        return const Left(UnauthorizedFailure());
      } on ServerDownException {
        return const Left(ServerDownFailure());
      } on EmptyCacheException {
        return const Left(
          EmptyCacheFailure(),
        ); // أو تمرير الرسالة e.message إذا أردت
      } catch (e) {
        // أي خطأ غير متوقع يتم تحويله لـ UnExpectedFailure بدلاً من انهيار التطبيق
        return Left(UnExpectedFailure(message: e.toString()));
      }
    } else {
      return const Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, User>> login(User user) async {
    return await _handleRequest<User>(() async {
      final userModel = await authRemoteDataSource.login(
        UserModel(email: user.email, password: user.password),
      );
      return userModel; // سيتم تحويله تلقائياً لـ User لأن UserModel يرث منه
    });
  }

  @override
  Future<Either<Failure, Unit>> register(User user) async {
    return await _handleRequest<Unit>(() async {
      await authRemoteDataSource.register(
        UserModel(
          email: user.email,
          password: user.password,
          firstName: user.firstName,
          lastName: user.lastName,
          role: user.role,
        ),
      );
      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> requestOTP({required String email}) async {
    return await _handleRequest<Unit>(() async {
      await authRemoteDataSource.requestOTP(email: email);
      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> resetPassword({
    required String email,
    required String password,
  }) async {
    return await _handleRequest<Unit>(() async {
      await authRemoteDataSource.resetPassword(
        email: email,
        password: password,
      );
      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> verifyOTP({
    required String email,
    required String code,
  }) async {
    return await _handleRequest<Unit>(() async {
      await authRemoteDataSource.verifyOTP(email: email, code: code);
      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> changePassword({
    required String email,
    required String currentPassword,
    required String newPassword,
  }) async {
    return await _handleRequest<Unit>(() async {
      await authRemoteDataSource.changePassword(
        email: email,
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> changePasswordFirstTime({
    required String email,
    required String currentPassword,
    required String newPassword,
  }) async {
    return await _handleRequest<Unit>(() async {
      await authRemoteDataSource.changePasswordFirstTime(
        email: email,
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    // الـ Logout غالباً لا يحتاج فحص الإنترنت لأنه مسح بيانات محلي
    try {
      await authRemoteDataSource.logout();
      return const Right(unit);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }
}
