import 'package:equatable/equatable.dart';

class ItemEntity extends Equatable {
  final String? id;
  final String? name;
  final int? quantity;
  final double? price;
  final DateTime? createdAt;
  const ItemEntity({
    this.id,
    this.name,
    this.quantity,
    this.price,
    this.createdAt,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [id, name, quantity, price, createdAt];

  ItemEntity copyWith({
    String? id,
    String? name,
    int? quantity,
    double? price,
    DateTime? createdAt,
  }) {
    return ItemEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
