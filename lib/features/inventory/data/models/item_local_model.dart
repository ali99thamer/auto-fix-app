import 'package:car_fix_app/features/inventory/data/models/item_model.dart';
import 'package:isar_community/isar.dart';

part 'item_local_model.g.dart';

@collection
class ItemLocalModel {
  Id id = Isar.autoIncrement;
  String? name;
  int? quantity;
  double? price;
  DateTime? createdAt;
  ItemLocalModel();
  factory ItemLocalModel.fromModel(ItemLocalModel model) {
    return ItemLocalModel()
      ..name = model.name
      ..quantity = model.quantity
      ..price = model.price
      ..createdAt = model.createdAt;
  }

  ItemModel toModel() {
    return ItemModel(
      name: name,
      quantity: quantity,
      price: price,
      createdAt: createdAt,
    );
  }
}
