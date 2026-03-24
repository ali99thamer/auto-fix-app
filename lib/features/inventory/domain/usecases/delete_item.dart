import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../repositories/item_repository.dart';

class DeleteItemUseCase {
  final ItemRepository itemRepository;
  DeleteItemUseCase({required this.itemRepository});
  Future<Either<Failure, Unit>> call(String id) async {
    return await itemRepository.deleteItem(id);
  }
}
