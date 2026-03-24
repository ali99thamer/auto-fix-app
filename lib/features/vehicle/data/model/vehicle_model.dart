import 'package:car_fix_app/features/vehicle/domain/entities/vehicle.dart';

import '../../../auth/data/model/user_model.dart';

class VehicleModel extends Vehicle {
  VehicleModel({
    super.brand,
    super.model,
    super.vin,
    super.year,
    super.registrationNumber,
    super.owner,
  });

  factory VehicleModel.fromJson(Map<String, dynamic> json) {
    return VehicleModel(
      brand: json['brand'],
      model: json['model'],
      vin: json['vin'],
      year: json['year'],
      registrationNumber: json['registrationNumber'],
      owner: UserModel.fromJson(json['user']),
    );
  }
  factory VehicleModel.fromEntity(Vehicle vehicle) {
    return VehicleModel(
      vin: vehicle.vin,
      brand: vehicle.brand,
      model: vehicle.model,
      year: vehicle.year,
      registrationNumber: vehicle.registrationNumber,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'brand': brand,
      'model': model,
      'vin': vin,
      'year': year,
      'registrationNumber': registrationNumber,
    };
  }
}
