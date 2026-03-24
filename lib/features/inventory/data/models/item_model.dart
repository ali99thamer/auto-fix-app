import 'package:car_fix_app/features/inventory/domain/entities/item_entity.dart';

class ItemModel extends ItemEntity {
  const ItemModel({
    super.id,
    super.name,
    super.quantity,
    super.price,
    super.createdAt,
  });

  factory ItemModel.fromEntity(ItemEntity entity) {
    return ItemModel(
      id: entity.id,
      name: entity.name,
      quantity: entity.quantity,
      price: entity.price,
    );
  }

  factory ItemModel.fromJson(Map<String, dynamic> json) {
    return ItemModel(
      id: json['id'],
      name: json['name'],
      quantity: json['quantity'] as int?,
      price: (json['price'] as num?)?.toDouble(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
    );
  }
  ItemEntity toEntity() {
    return ItemEntity(
      id: id,
      name: name,
      quantity: quantity,
      price: price,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'price': price,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}
