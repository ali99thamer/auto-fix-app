import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/inventory/domain/entities/item_entity.dart';
import 'package:car_fix_app/features/inventory/domain/entities/serviceinventory_entity.dart';
import 'package:dartz/dartz.dart';

abstract class ItemRepository {
  Future<Either<Failure, List<ItemEntity>>> getAllItems({
    required int page,
    required int limit,
  });

  Future<Either<Failure, ItemEntity>> createItem(ItemEntity item);

  Future<Either<Failure, ItemEntity>> updateItem(ItemEntity item);

  Future<Either<Failure, Unit>> deleteItem(String id);

  Future<Either<Failure, Unit>> assignToService(
    ServiceInventoryEntity serviceInventoryEntity,
  );
}
