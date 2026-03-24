import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:equatable/equatable.dart';

import '../../../services/domain/entity/service.dart';
import '../../../vehicle/domain/entities/vehicle.dart';

class Booking extends Equatable {
  int? id;
  String? location;
  String? status;
  DateTime? createdAt;
  DateTime? scheduleTime;
  List<Service>? services;
  List<Vehicle>? vehicles;
  User? engineer;
  User? customer;
  List<User>? technicians;

  Booking({
    this.id,
    this.location,
    this.status,
    this.createdAt,
    this.scheduleTime,
    this.services,
    this.vehicles,
    this.engineer,
    this.customer,
    this.technicians,
  });

  @override
  List<Object?> get props => [
    id,
    location,
    status,
    createdAt,
    scheduleTime,
    services,
    vehicles,
    engineer,
    customer,
    technicians,
  ];
}
