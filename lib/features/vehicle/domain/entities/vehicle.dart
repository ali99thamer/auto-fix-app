import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';
import 'package:equatable/equatable.dart';

class Vehicle extends Equatable {
  String? vin;
  String? brand;
  String? model;
  int? year;
  String? registrationNumber;
  User? owner;

  Vehicle({
    this.vin,
    this.brand,
    this.model,
    this.year,
    this.registrationNumber,
    this.owner,
  });

  @override
  List<Object?> get props => [
    vin,
    brand,
    model,
    year,
    registrationNumber,
    owner,
  ];
}
