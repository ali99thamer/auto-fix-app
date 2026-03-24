import 'package:car_fix_app/features/inventory/domain/entities/serviceinventory_entity.dart';

class ServiceInventoryModel extends ServiceInventoryEntity {
  const ServiceInventoryModel({
    super.inventoryId,
    super.serviceName,
    super.quantity,
  });

  factory ServiceInventoryModel.fromEntity(
    ServiceInventoryEntity serviceInventory,
  ) {
    return ServiceInventoryModel(
      inventoryId: serviceInventory.inventoryId,
      serviceName: serviceInventory.serviceName,
      quantity: serviceInventory.quantity,
    );
  }
  factory ServiceInventoryModel.fromJson(Map<String, dynamic> json) {
    return ServiceInventoryModel(
      inventoryId: json['inventoryId'],
      serviceName: json['serviceName'],
      quantity: json['quantity'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'inventoryId': inventoryId,
      'serviceName': serviceName,
      'quantity': quantity,
    };
  }
}
