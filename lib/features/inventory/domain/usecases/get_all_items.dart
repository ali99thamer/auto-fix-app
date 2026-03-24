import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/item_entity.dart';
import '../repositories/item_repository.dart';

class GetAllItemsUseCase {
  final ItemRepository itemRepository;
  GetAllItemsUseCase({required this.itemRepository});
  Future<Either<Failure, List<ItemEntity>>> call({
    required int page,
    required int limit,
  }) async {
    return await itemRepository.getAllItems(page: page, limit: limit);
  }
}
