import 'package:car_fix_app/features/auth/data/model/user_model.dart';
import 'package:isar_community/isar.dart';

import '../../../../core/enums/user_role.dart';

part 'user_local_model.g.dart';

@collection
class UserLocalModel {
  Id id = Isar.autoIncrement;

  String? firstName;
  String? lastName;

  @Index(unique: true)
  String? email;

  String? token;
  String? image;
  String? phone;

  @enumerated
  UserRole role = UserRole.admin;
  UserLocalModel();

  // 🔹 Convert from Remote Model
  factory UserLocalModel.fromModel(UserModel model) {
    return UserLocalModel()
      ..firstName = model.firstName
      ..lastName = model.lastName
      ..email = model.email
      ..token = model.token
      ..image = model.image
      ..phone = model.phone
      ..role = model.role!;
  }

  UserModel toModel() {
    return UserModel(
      firstName: firstName,
      lastName: lastName,
      email: email!,
      image: image,
      phone: phone,
      role: role,
    );
  }
}
