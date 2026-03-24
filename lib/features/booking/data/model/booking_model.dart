import 'package:car_fix_app/features/booking/domain/entities/booking_entity.dart';

import '../../../auth/data/model/user_model.dart';
import '../../../services/data/model/service_model.dart';
import '../../../vehicle/data/model/vehicle_model.dart';
import '../model/booking_local_model.dart';
import 'mapper/service_mapper.dart';
import 'mapper/user_mapper.dart';
import 'mapper/vehicle_mapper.dart';

class BookingModel extends Booking {
  BookingModel({
    super.id,
    super.customer,
    super.engineer,
    super.location,
    super.status,
    super.createdAt,
    super.scheduleTime,
    super.services,
    super.vehicles,
    super.technicians,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'],
      status: json['status'],
      location: json['location'] ?? json['locatoin'],
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
      scheduleTime: json['schedule_time'] != null
          ? DateTime.tryParse(json['schedule_time'])
          : null,
      services: (json['services'] as List?)
          ?.map((item) {
            final serviceData = item['service'];
            return serviceData != null
                ? ServiceModel.fromJson(serviceData)
                : null;
          })
          .whereType<ServiceModel>()
          .toList(),
      vehicles: (json['vehicles'] as List?)
          ?.map((item) {
            final vehicleData = item['vehicle'];
            if (vehicleData != null) {
              return VehicleModel(
                brand: vehicleData['brand'],
                model: vehicleData['model'],
                vin: vehicleData['VIN'] ?? vehicleData['vin'],
                year: vehicleData['year'],
                registrationNumber:
                    vehicleData['registration_number'] ??
                    vehicleData['registrationNumber'],
              );
            }
            return null;
          })
          .whereType<VehicleModel>()
          .toList(),
      engineer: json['enginner'] != null
          ? UserModel.fromJson(json['enginner'])
          : null,
      customer: json['customer'] != null
          ? UserModel.fromJson(json['customer'])
          : null,
      technicians: (json['technicians'] as List?)
          ?.map((item) {
            final techData = item['technician'];
            return techData != null ? UserModel.fromJson(techData) : null;
          })
          .whereType<UserModel>()
          .toList(),
    );
  }

  // --- التحويل من Model إلى Isar Local (للحفظ) ---
  BookingLocal toLocal() {
    return BookingLocal()
      ..remoteId = id
      ..location = location
      ..status = status
      ..createdAt = createdAt
      ..scheduleTime = scheduleTime
      ..customer = (customer is UserModel)
          ? (customer as UserModel).toEmbedded()
          : null
      ..engineer = (engineer is UserModel)
          ? (engineer as UserModel).toEmbedded()
          : null
      ..services = services
          ?.map((s) => s is ServiceModel ? s.toEmbedded() : null)
          .whereType<ServiceEmbedded>()
          .toList()
      ..vehicles = vehicles
          ?.map((v) => v is VehicleModel ? v.toEmbedded() : null)
          .whereType<VehicleEmbedded>()
          .toList()
      ..technicians = technicians
          ?.map((t) => t is UserModel ? t.toEmbedded() : null)
          .whereType<UserEmbedded>()
          .toList();
  }

  // --- التحويل من Isar Local إلى Model (للقراءة) ---
  factory BookingModel.fromLocal(BookingLocal local) {
    return BookingModel(
      id: local.remoteId,
      location: local.location,
      status: local.status,
      createdAt: local.createdAt,
      scheduleTime: local.scheduleTime,
      customer: local.customer != null
          ? UserIsarMapper.fromEmbedded(local.customer!)
          : null,
      engineer: local.engineer != null
          ? UserIsarMapper.fromEmbedded(local.engineer!)
          : null,
      services: local.services
          ?.map((s) => ServiceIsarMapper.fromEmbedded(s))
          .toList(),
      vehicles: local.vehicles
          ?.map((v) => VehicleIsarMapper.fromEmbedded(v))
          .toList(),
      technicians: local.technicians
          ?.map((t) => UserIsarMapper.fromEmbedded(t))
          .toList(),
    );
  }
}
