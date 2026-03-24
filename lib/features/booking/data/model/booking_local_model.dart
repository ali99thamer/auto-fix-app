import 'package:car_fix_app/core/enums/service_type.dart';
import 'package:isar_community/isar.dart';

part 'booking_local_model.g.dart';

@Collection()
class BookingLocal {
  Id id = Isar.autoIncrement; // معرف Isar الداخلي

  @Index(unique: true, replace: true) // يمنع التكرار بناءً على ID السيرفر
  int? remoteId;

  String? location;
  String? status;
  DateTime? createdAt;
  DateTime? scheduleTime;

  List<ServiceEmbedded>? services;
  List<VehicleEmbedded>? vehicles;
  UserEmbedded? engineer;
  UserEmbedded? customer;
  List<UserEmbedded>? technicians;
}

// وضع الكلاسات المدمجة هنا يحل مشكلة "Undefined Schema" فوراً
@Embedded()
class ServiceEmbedded {
  String? name;
  // استخدم double للأسعار لتجنب خطأ "double can't be assigned to int" من JSON Prisma
  double? price;
  @enumerated
  ServiceType type = ServiceType.MAINTENANCE;
  String? description;
  int? duration;
  String? image;
}

@Embedded()
class VehicleEmbedded {
  String? brand;
  String? model;
  String? vin;
  int? year;
  String? registrationNumber;
  UserEmbedded? owner; // إذا كان هناك مستخدم مرتبط بالمركبة
}

@Embedded()
class UserEmbedded {
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? role;
  String? profilePhoto;
  bool? isActive;
  int? jobsTodayCount;
  double? rating;
}
