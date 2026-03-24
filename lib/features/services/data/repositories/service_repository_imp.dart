import 'package:car_fix_app/core/connection/network.dart';
import 'package:car_fix_app/core/errors/exception.dart';
import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/services/data/model/service_model.dart';
import 'package:car_fix_app/features/services/data/source/service_local_datasource.dart';
import 'package:car_fix_app/features/services/data/source/service_remote_datasource.dart';
import 'package:car_fix_app/features/services/domain/entity/service.dart';
import 'package:car_fix_app/features/services/domain/repositories/service_repository.dart';
import 'package:dartz/dartz.dart';

class ServiceRepositoryImp implements ServiceRepository {
  final NetworkInfo networkInfo;
  final ServiceRemoteDataSource serviceRemoteDataSource;
  final ServiceLocalDataSource serviceLocalDataSource;

  ServiceRepositoryImp({
    required this.networkInfo,
    required this.serviceRemoteDataSource,
    required this.serviceLocalDataSource,
  });

  /// دالة مركزية لمعالجة الطلبات التي لا تحتاج كاش (مثل الحذف والإضافة)
  Future<Either<Failure, T>> _handleRequest<T>(
    Future<T> Function() request,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await request();
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } on ServerDownException {
        return const Left(ServerDownFailure());
      } on UnauthorizedException {
        return const Left(UnauthorizedFailure());
      } catch (e) {
        return Left(UnExpectedFailure(message: e.toString()));
      }
    } else {
      return const Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, List<Service>>> getAllServices({
    int page = 1,
    int limit = 10,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        // جلب من الإنترنت وتحديث الكاش

        final remoteServices = await serviceRemoteDataSource.getAllServices(
          page: page,
          limit: limit,
        );
        await serviceLocalDataSource.saveAllServices(remoteServices);
        return Right(remoteServices);
      } on ServerDownException {
        // في حالة خطأ السيرفر، نحاول جلب المتاح محلياً بدلاً من إظهار خطأ
        return await _getLocalServices();
      } on ServerFailure {
        return await _getLocalServices();
      } on UnauthorizedException {
        return const Left(UnauthorizedFailure());
      } catch (e) {
        return Left(UnExpectedFailure(message: e.toString()));
      }
    } else {
      // إذا كان الأوفلاين، نسحب من Isar مباشرة
      return await _getLocalServices();
    }
  }

  /// دالة مساعدة لجلب البيانات المحلية ومعالجة خطأ الكاش الفارغ
  Future<Either<Failure, List<Service>>> _getLocalServices() async {
    try {
      final localServices = await serviceLocalDataSource.getAllServices();
      return Right(localServices);
    } on EmptyCacheException {
      return const Left(EmptyCacheFailure());
    } catch (e) {
      return Left(UnExpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Service>> getServiceByName(String name) async {
    return _handleRequest(() => serviceRemoteDataSource.getServiceByName(name));
  }

  @override
  Future<Either<Failure, Service>> createService(
    Service service, {
    String? imagePath,
  }) async {
    return _handleRequest(
      () => serviceRemoteDataSource.createService(
        _mapToModel(service),
        imagePath: imagePath,
      ),
    );
  }

  @override
  Future<Either<Failure, Service>> updateService(
    Service service, {
    required String oldName,
    String? imagePath,
  }) async {
    return _handleRequest(
      () => serviceRemoteDataSource.updateService(
        _mapToModel(service),
        imagePath: imagePath,
        oldName: oldName,
      ),
    );
  }

  @override
  Future<Either<Failure, Unit>> deleteService(String name) async {
    return _handleRequest(() async {
      await serviceRemoteDataSource.deleteService(name);
      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> patchServiceImage(
    String id,
    String image,
  ) async {
    return _handleRequest(() async {
      await serviceRemoteDataSource.patchServiceImage(id, image);
      return unit;
    });
  }

  @override
  Future<Either<Failure, List<Service>>> getDeactivatedServices({
    int page = 1,
    int limit = 10,
  }) async {
    return _handleRequest(
      () => serviceRemoteDataSource.getDeactivatedServices(
        page: page,
        limit: limit,
      ),
    );
  }

  @override
  Future<Either<Failure, Unit>> reactivateService(String serviceName) async {
    return _handleRequest(() async {
      await serviceRemoteDataSource.reactivateService(serviceName);
      return unit;
    });
  }

  ServiceModel _mapToModel(Service service) => ServiceModel(
    name: service.name,
    price: service.price,
    type: service.type,
    description: service.description,
    duration: service.duration,
    image: service.image,
  );
}
