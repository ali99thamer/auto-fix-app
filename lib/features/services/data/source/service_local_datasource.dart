import 'package:car_fix_app/core/errors/exception.dart'; // تأكد من استيراد الـ Exceptions
import 'package:car_fix_app/features/services/data/model/service_model.dart';
import 'package:flutter/foundation.dart';
import 'package:isar_community/isar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/service_local_model.dart';

abstract class ServiceLocalDataSource {
  Future<List<ServiceModel>> getAllServices();
  Future<void> saveAllServices(List<ServiceModel> services);
}

class ServiceLocalDataSourceImpl implements ServiceLocalDataSource {
  final SharedPreferences sharedPreferences;
  final Isar isar;

  ServiceLocalDataSourceImpl({
    required this.sharedPreferences,
    required this.isar,
  });

  @override
  Future<List<ServiceModel>> getAllServices() async {
    // جلب البيانات من Isar
    final localServices = await isar.serviceLocalModels.where().findAll();

    if (localServices.isEmpty) {
      throw const EmptyCacheException(message: "No Local Services Found");
    }

    // استخدام compute لتحويل القائمة الضخمة بعيداً عن الـ UI thread
    return await compute(_mapLocalListToModels, localServices);
  }

  @override
  Future<void> saveAllServices(List<ServiceModel> services) async {
    await isar.writeTxn(() async {
      final List<ServiceLocalModel> modelsToPut = [];

      for (var service in services) {
        // البحث عن خدمة موجودة مسبقاً بنفس الاسم
        final existing = await isar.serviceLocalModels
            .filter()
            .nameEqualTo(service.name)
            .findFirst();

        final localModel = ServiceLocalModel()
          ..id = existing?.id ?? Isar.autoIncrement
          ..name = service.name
          ..price = service.price.toDouble()
          ..type = service.type
          ..description = service.description
          ..duration = service.duration
          ..image = service.image;

        modelsToPut.add(localModel);
      }

      // حفظ الكل مرة واحدة أسرع بكثير من put داخل الـ loop
      await isar.serviceLocalModels.putAll(modelsToPut);
    });
  }

  // --- دوال التحويل (Static للعمل مع Compute) ---

  static List<ServiceModel> _mapLocalListToModels(
    List<ServiceLocalModel> locals,
  ) {
    return locals
        .map(
          (local) => ServiceModel(
            name: local.name ?? "",
            price: local.price?.toInt() ?? 0,
            type: local.type,
            description: local.description ?? "",
            duration: local.duration ?? 0,
            image: local.image ?? "",
          ),
        )
        .toList();
  }
}
