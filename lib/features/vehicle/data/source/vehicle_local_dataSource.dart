import 'dart:convert';

import 'package:car_fix_app/core/errors/exception.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/vehicle_model.dart';

abstract class VehicleLocalDatasource {
  List<VehicleModel> getMyVehicle();
  void savedVehicles({
    List<VehicleModel>? vehicles,
    VehicleModel? singleVehicle,
  });
  void updateSavedVehicles(VehicleModel vehicle);
}

class VehicleLocalDatasourceImp implements VehicleLocalDatasource {
  final SharedPreferences sharedPreferences;
  const VehicleLocalDatasourceImp({required this.sharedPreferences});
  @override
  List<VehicleModel> getMyVehicle() {
    try {
      // 1 - get vehicle from SharedPreferences as List<String?>
      final vehicles = sharedPreferences.getStringList('vehicles');
      // 2 - check if vehicle is empty throw exception
      if (vehicles == null) {
        throw EmptyCacheException();
      }
      // 3 - convert List<String?> to List<VehicleModel> and returned it
      return vehicles
          .map((vehicle) => VehicleModel.fromJson(jsonDecode(vehicle)))
          .toList();
    } on EmptyCacheException {
      rethrow;
    } catch (e) {
      throw const UnexpectedException(
        message: "Unexpected Error in  get vehicle from cached",
      );
    }
  }

  @override
  void savedVehicles({
    List<VehicleModel>? vehicles,
    VehicleModel? singleVehicle,
  }) {
    try {
      List<String> toSave = [];

      if (vehicles != null) {
        // saved list of vehicles
        toSave = vehicles.map((v) => jsonEncode(v.toJson())).toList();
      } else if (singleVehicle != null) {
        // saved single vehicle
        toSave = sharedPreferences.getStringList('vehicles') ?? [];
        toSave.add(jsonEncode(singleVehicle.toJson()));
      }

      sharedPreferences.setStringList('vehicles', toSave);
    } catch (e) {
      throw const UnexpectedException(message: "Vehicle Cashed Error");
    }
  }

  @override
  void updateSavedVehicles(VehicleModel vehicle) {
    try {
      // 1 - get vehicle from SharedPreferences
      final savedVehiclesString = sharedPreferences.getStringList('vehicles');
      // 2 - check if vehicle is empty throw exception
      if (savedVehiclesString == null || savedVehiclesString.isEmpty) {
        throw EmptyCacheException();
      }

      // 2 - convert saved String to List<VehicleModel>
      final List<VehicleModel> vehicles = savedVehiclesString
          .map((v) => VehicleModel.fromJson(jsonDecode(v)))
          .toList();

      // 3 - find the index of the vehicle to update
      final index = vehicles.indexWhere(
        (element) => element.vin == vehicle.vin,
      );

      if (index != -1) {
        vehicles[index] = vehicle;
      }

      // 4 - convert the updated List<VehicleModel> to List<String>
      final List<String> updatedVehiclesString = vehicles
          .map((v) => jsonEncode(v.toJson()))
          .toList();

      // 5 - saved the updated List<String> to SharedPreferences
      sharedPreferences.setStringList("vehicles", updatedVehiclesString);
    } on EmptyCacheException {
      rethrow;
    } catch (e) {
      throw const UnexpectedException(
        message: "Unexpected Error in update vehicle in cached",
      );
    }
  }
}
