import 'package:car_fix_app/core/connection/network.dart';
import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/inventory/domain/entities/item_entity.dart';
import 'package:car_fix_app/features/inventory/domain/entities/serviceinventory_entity.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/exception.dart';
import '../../domain/repositories/item_repository.dart';
import '../models/item_model.dart';
import '../models/serviceInventory_model.dart';
import '../source/item_remote_dataSource.dart';

typedef RemoteAction<T> = Future<T> Function();

class ItemRepositoryImp implements ItemRepository {
  final NetworkInfo networkInfo;
  final ItemRemoteDatasource itemRemoteDatasource;

  const ItemRepositoryImp({
    required this.networkInfo,
    required this.itemRemoteDatasource,
  });

  Future<Either<Failure, T>> _basicRepositoryAction<T>(
    RemoteAction<T> action,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await action();
        return Right(result);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      } on ServerDownException {
        return const Left(ServerDownFailure());
      } on UnexpectedException catch (e) {
        return Left(UnExpectedFailure(message: e.message));
      } catch (e) {
        return Left(UnExpectedFailure(message: e.toString()));
      }
    } else {
      return const Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> assignToService(
    ServiceInventoryEntity serviceInventoryEntity,
  ) {
    return _basicRepositoryAction(() async {
      await itemRemoteDatasource.assignToService(
        ServiceInventoryModel.fromEntity(serviceInventoryEntity),
      );
      return unit;
    });
  }

  @override
  Future<Either<Failure, ItemEntity>> createItem(ItemEntity item) {
    return _basicRepositoryAction(() async {
      final model = await itemRemoteDatasource.createItem(
        ItemModel.fromEntity(item),
      );
      return model.toEntity();
    });
  }

  @override
  Future<Either<Failure, List<ItemEntity>>> getAllItems({
    required int page,
    required int limit,
  }) {
    return _basicRepositoryAction(() async {
      final models = await itemRemoteDatasource.getAllItems(
        page: page,
        limit: limit,
      );
      return models.map((m) => m.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, Unit>> deleteItem(String id) {
    return _basicRepositoryAction(() async {
      await itemRemoteDatasource.deleteItem(id);
      return unit;
    });
  }

  @override
  Future<Either<Failure, ItemEntity>> updateItem(ItemEntity item) {
    return _basicRepositoryAction(() async {
      final model = await itemRemoteDatasource.updateItem(
        ItemModel.fromEntity(item),
      );
      return model.toEntity();
    });
  }
}
