import 'package:car_fix_app/core/connection/network.dart';
import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/booking/data/source/booking_remote_data_source.dart';
import 'package:car_fix_app/features/booking/domain/entities/booking_entity.dart';
import 'package:car_fix_app/features/booking/domain/entities/dashboard_entity.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/exception.dart';
import '../../domain/repositories/booking_repository.dart';
import '../model/booking_model.dart';
import '../model/dashboard_model.dart';
import '../source/booking_local_data_source.dart';

class BookingRepositoryImp implements BookingRepository {
  final NetworkInfo networkInfo;
  final BookingRemoteDataSource bookingRemoteDataSource;
  final BookingLocalDatasource bookingLocalDatasource;

  BookingRepositoryImp({
    required this.networkInfo,
    required this.bookingRemoteDataSource,
    required this.bookingLocalDatasource,
  });

  Future<Either<Failure, T>> _handleRequest<T>(
    Future<T> Function() request, {
    Future<void> Function(T)? cacheAction, // للحفظ في الكاش بعد النجاح
    Future<T> Function()? getFromCache, // للجلب من الكاش عند الفشل أو الأوفلاين
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await request();
        if (cacheAction != null) {
          await cacheAction(result);
        }
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } catch (e) {
        return Left(UnExpectedFailure(message: e.toString()));
      }
    } else {
      // هنا المنطق الصحيح: إذا كنت أوفلاين، حاول الجلب من الكاش
      if (getFromCache != null) {
        try {
          final localData = await getFromCache();
          return Right(localData);
        } catch (e) {
          return const Left(EmptyCacheFailure()); // فشل الجلب من الكاش أيضاً
        }
      }
      return const Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, List<Booking>>> getAllBooking({
    required int page,
    required int limit,
  }) async {
    final result = await _handleRequest<List<BookingModel>>(
      () => bookingRemoteDataSource.getAllBooking(page: page, limit: limit),
      cacheAction: (bookings) =>
          bookingLocalDatasource.saveAllBookings(bookings),
    );

    return result.fold((failure) => Left(failure), (data) => Right(data));
  }

  @override
  Future<Either<Failure, DashboardEntity>> getDashboardData() async {
    final result = await _handleRequest<DashboardModel>(
      () => bookingRemoteDataSource.getDashboardInfo(),
      cacheAction: (dashboard) =>
          bookingLocalDatasource.saveDashboardData(dashboard),
    );

    return result.fold((failure) async {
      if (failure is OfflineFailure) {
        try {
          final localData = await bookingLocalDatasource.getDashboardData();
          return Right(localData);
        } catch (e) {
          return Left(failure);
        }
      }
      return Left(failure);
    }, (data) async => Right(data));
  }

  @override
  Future<Either<Failure, String>> assignStaff({
    required int bookingId,
    required String engineerEmail,
    required List<String> technicianEmails,
    required String scheduleTime,
  }) async {
    return await _handleRequest(
      () => bookingRemoteDataSource.assignStaff(
        bookingId: bookingId,
        engineerEmail: engineerEmail,
        technicianEmails: technicianEmails,
        scheduleTime: scheduleTime,
      ),
    );
  }

  @override
  Future<Either<Failure, String>> cancelBooking({
    required int bookingId,
  }) async {
    return await _handleRequest(
      () => bookingRemoteDataSource.cancelBooking(bookingId: bookingId),
    );
  }

  @override
  Future<Either<Failure, List<Booking>>> getBookingsByDate(String date) async {
    final result = await _handleRequest<List<BookingModel>>(
      () => bookingRemoteDataSource.getBookingsByDate(date),
    );
    return result.fold((failure) => Left(failure), (data) => Right(data));
  }

  @override
  Future<Either<Failure, List<Booking>>> getMyBookings() async {
    final result = await _handleRequest<List<BookingModel>>(
      () => bookingRemoteDataSource.getMyBookings(),
      cacheAction: (bookings) =>
          bookingLocalDatasource.saveAllBookings(bookings),
      getFromCache: () => bookingLocalDatasource.getBookings(),
    );
    return result.fold((failure) => Left(failure), (data) {
      return Right(data);
    });
  }
}
