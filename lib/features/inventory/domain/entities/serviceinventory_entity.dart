import 'package:equatable/equatable.dart';

class ServiceInventoryEntity extends Equatable {
  final String? inventoryId;
  final String? serviceName;
  final int? quantity;
  const ServiceInventoryEntity({
    this.inventoryId,
    this.serviceName,
    this.quantity,
  });
  ServiceInventoryEntity copyWith({
    String? inventoryId,
    String? serviceName,
    int? quantity,
  }) {
    return ServiceInventoryEntity(
      inventoryId: inventoryId ?? this.inventoryId,
      serviceName: serviceName ?? this.serviceName,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [inventoryId, serviceName, quantity];
}
