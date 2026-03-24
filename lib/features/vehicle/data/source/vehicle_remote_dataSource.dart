import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;

import 'package:car_fix_app/core/texts/urls.dart';
import 'package:car_fix_app/features/vehicle/data/source/vehicle_local_dataSource.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/errors/exception.dart';
import '../model/vehicle_model.dart';

abstract class VehicleRemoteDatasource {
  Future<List<VehicleModel>> getMyVehicle();
  Future<VehicleModel> createVehicle(VehicleModel vehicle);
  Future<VehicleModel> updateVehicle(VehicleModel vehicle);
}

class VehicleRemoteDatasourceImp implements VehicleRemoteDatasource {
  final http.Client client;
  final SharedPreferences sharedPreferences;
  final VehicleLocalDatasource vehicleLocalDatasource;
  const VehicleRemoteDatasourceImp({
    required this.client,
    required this.sharedPreferences,
    required this.vehicleLocalDatasource,
  });
  @override
  Future<VehicleModel> createVehicle(VehicleModel vehicle) async {
    try {
      // 1 - get token from SharedPreferences
      final token = sharedPreferences.getString("token");
      // 2 - check if token is null throw exception
      if (token == null) {
        throw const UnexpectedException(
          message: "Token is null Please logout and login again",
        );
      }
      // 3 - send request to server
      final response = await client.post(
        Uri.parse("${BASE_URL}/vehicles/"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      // 4 - decode response body
      final decodedResponseBody = jsonDecode(response.body);

      // 5 - check if response is success
      if (response.statusCode != 201) {
        throw ServerException(message: decodedResponseBody['message']);
      }
      final vehicle = VehicleModel.fromJson(decodedResponseBody);
      // 6 - saved return vehicle
      vehicleLocalDatasource.savedVehicles(singleVehicle: vehicle);
      return VehicleModel.fromJson(decodedResponseBody);
    } on io.SocketException {
      throw OfflineException();
    } on TimeoutException {
      throw const ServerException(
        message: "Connection timeout, please try again",
      );
    } on ServerException {
      rethrow;
    } catch (e) {
      throw const UnexpectedException(
        message: "Unexpected Error in create vehicle",
      );
    }
  }

  @override
  Future<List<VehicleModel>> getMyVehicle() async {
    try {
      // 1 - get token from SharedPreferences
      final token = sharedPreferences.getString("token");
      // 2 - check if token is null throw exception
      if (token == null) {
        throw const UnexpectedException(
          message: "Token is null Please logout and login again",
        );
      }
      // 3 - send request to server
      final response = await client.get(
        Uri.parse("${BASE_URL}/vehicles"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      // 4 - decode response body
      final decodedResponseBody = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final jsonVehicles = decodedResponseBody['vehicles'];
        final vehicles = jsonVehicles
            .map((vehicle) => VehicleModel.fromJson(vehicle))
            .toList();
        vehicleLocalDatasource.savedVehicles(vehicles: vehicles);
        return vehicles;
      } else if (response.statusCode == 401) {
        // 5 - if response is unauthorized throw exception
        throw const ServerException(
          message: "Token is null Please logout and login again",
        );
      } else {
        throw ServerException(message: decodedResponseBody['message']);
      }
    } on io.SocketException {
      throw OfflineException();
    } on TimeoutException {
      throw const ServerException(
        message: "Connection timeout, please try again",
      );
    } on ServerException {
      rethrow;
    } catch (e) {
      throw const UnexpectedException(
        message: "Unexpected Error in create vehicle",
      );
    }
  }

  @override
  Future<VehicleModel> updateVehicle(VehicleModel vehicle) async {
    try {
      // 1 - get token from SharedPreferences
      final token = sharedPreferences.getString("token");
      // 2 - check if token is null throw exception
      if (token == null) {
        throw const EmptyCacheException(
          message: "Token is null Please logout and login again",
        );
      }
      // 3 - send request to server
      final response = await client.put(
        Uri.parse("${BASE_URL}/vehicles/${vehicle.vin}"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          'brand': vehicle.brand,
          'model': vehicle.model,
          'year': vehicle.year,
        },
      );
      final decodedResponseBody = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final jsonVehicle = decodedResponseBody['vehicle'];
        final vehicle = VehicleModel.fromJson(jsonVehicle);
        vehicleLocalDatasource.updateSavedVehicles(vehicle);
        return vehicle;
      } else if (response.statusCode == 401) {
        // 5 - if response is unauthorized throw exception
        throw const ServerException(
          message: "Token is null Please logout and login again",
        );
      } else {
        throw ServerException(message: decodedResponseBody['message']);
      }
    } on io.SocketException {
      throw OfflineException();
    } on TimeoutException {
      throw const ServerException(
        message: "Connection timeout, please try again",
      );
    } on ServerException {
      rethrow;
    } on UnexpectedException {
      rethrow;
    } catch (e) {
      throw const UnexpectedException(
        message: "Unexpected Error in create vehicle",
      );
    }
  }
}
