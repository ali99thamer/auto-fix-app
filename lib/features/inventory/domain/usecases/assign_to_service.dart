import 'package:car_fix_app/core/errors/failure.dart';
import 'package:car_fix_app/features/inventory/domain/repositories/item_repository.dart';
import 'package:dartz/dartz.dart';

import '../entities/serviceinventory_entity.dart';

class AssignToServiceUseCase {
  final ItemRepository itemRepository;
  const AssignToServiceUseCase({required this.itemRepository});
  Future<Either<Failure, Unit>> call(
    ServiceInventoryEntity serviceInventoryEntity,
  ) {
    return itemRepository.assignToService(serviceInventoryEntity);
  }
}
