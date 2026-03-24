import 'package:car_fix_app/core/enums/service_type.dart';
import 'package:isar_community/isar.dart';

part 'service_local_model.g.dart';

@collection
class ServiceLocalModel {
  Id id = Isar.autoIncrement;
  String? name;
  double? price;
  @enumerated
  ServiceType type = ServiceType.MAINTENANCE;
  String? description;
  int? duration;
  String? image;
}
