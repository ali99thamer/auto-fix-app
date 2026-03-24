import 'package:car_fix_app/core/enums/service_type.dart';
import 'package:equatable/equatable.dart';

class Service extends Equatable {
  final String name;
  final int price;
  final ServiceType type;
  final String description;
  final int duration;
  final String image;

  const Service({
    required this.name,
    required this.price,
    required this.type,
    required this.description,
    required this.duration,
    required this.image,
  });

  @override
  List<Object?> get props => [name, price, type, description, duration, image];
}
