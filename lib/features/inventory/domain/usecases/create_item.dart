import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/item_entity.dart';
import '../repositories/item_repository.dart';

class CreateItemUseCase {
  final ItemRepository itemRepository;
  CreateItemUseCase({required this.itemRepository});
  Future<Either<Failure, ItemEntity>> call(ItemEntity item) async {
    return await itemRepository.createItem(item);
  }
}
