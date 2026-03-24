import '../../../../services/data/model/service_model.dart';
import '../booking_local_model.dart';

extension ServiceIsarMapper on ServiceModel {
  // تحويل من Model إلى Isar Embedded (للحفظ)
  ServiceEmbedded toEmbedded() {
    return ServiceEmbedded()
      ..name = name
      ..price = price.toDouble()
      ..type = type
      ..description = description
      ..duration = duration
      ..image = image;
  }

  // تحويل من Isar Embedded إلى Model (للقراءة)
  static ServiceModel fromEmbedded(ServiceEmbedded embedded) {
    return ServiceModel(
      name: embedded.name ?? '',
      price: embedded.price?.toInt() ?? 0,
      type: embedded.type,
      description: embedded.description ?? '',
      duration: embedded.duration ?? 0,
      image: embedded.image ?? '',
    );
  }
}
