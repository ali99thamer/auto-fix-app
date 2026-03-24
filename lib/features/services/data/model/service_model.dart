import 'package:car_fix_app/core/enums/service_type.dart';
import 'package:car_fix_app/features/services/domain/entity/service.dart';

import '../../../booking/data/model/booking_local_model.dart';

class ServiceModel extends Service {
  ServiceModel({
    required super.name,
    required super.price,
    required super.type,
    required super.description,
    required super.duration,
    required super.image,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      name: json['name'] ?? '',
      price: (json['price'] as num?)?.toInt() ?? 0,
      type: ServiceTypeExtension.fromString(json['type'] ?? 'MAINTENANCE'),
      description: json['description'] ?? '',
      duration: (json['duration'] as num?)?.toInt() ?? 0,
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'price': price,
      'type': type.toBackendString(),
      'description': description,
      'duration': duration,
      'image': image,
    };
  }

  ServiceEmbedded toEmbedded() {
    return ServiceEmbedded()
      ..name = name
      ..price = price.toDouble()
      ..type = type
      ..description = description
      ..duration = duration
      ..image = image;
  }
}
