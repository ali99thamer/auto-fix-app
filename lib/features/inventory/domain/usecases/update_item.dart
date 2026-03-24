import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/item_entity.dart';
import '../repositories/item_repository.dart';

class UpdateItemUseCase {
  final ItemRepository itemRepository;
  UpdateItemUseCase({required this.itemRepository});
  Future<Either<Failure, ItemEntity>> call(ItemEntity item) async {
    return await itemRepository.updateItem(item);
  }
}
