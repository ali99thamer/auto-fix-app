import 'package:car_fix_app/features/auth/data/model/user_model.dart';
import 'package:car_fix_app/features/booking/data/model/booking_local_model.dart';
import 'package:car_fix_app/features/booking/data/model/mapper/user_mapper.dart';
import 'package:car_fix_app/features/vehicle/data/model/vehicle_model.dart';

extension VehicleIsarMapper on VehicleModel {
  VehicleEmbedded toEmbedded() {
    return VehicleEmbedded()
      ..brand = brand
      ..model = model
      ..year = year
      ..registrationNumber = registrationNumber
      ..owner = owner != null ? UserModel.fromEntity(owner!).toEmbedded() : null;
  }

  static VehicleModel fromEmbedded(VehicleEmbedded embedded) {
    return VehicleModel(
      brand: embedded.brand,
      model: embedded.model,
      year: embedded.year,
      registrationNumber: embedded.registrationNumber,
      owner: embedded.owner != null ? UserIsarMapper.fromEmbedded(embedded.owner!) : null,
    );
  }
}
