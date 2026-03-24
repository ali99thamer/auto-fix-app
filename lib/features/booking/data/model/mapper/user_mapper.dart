import '../../../../../core/enums/user_role.dart';
import '../../../../auth/data/model/user_model.dart';
import '../booking_local_model.dart';

extension UserIsarMapper on UserModel {
  // تحويل من Model إلى Isar Embedded (للحفظ)
  UserEmbedded toEmbedded() {
    return UserEmbedded()
      ..firstName = firstName
      ..lastName = lastName
      ..email = email
      ..phoneNumber = phone
      ..role = role?.value
      ..profilePhoto = image
      ..isActive = isActive
      ..jobsTodayCount = jobsTodayCount
      ..rating = rating;
  }

  // تحويل من Isar Embedded إلى Model (للقراءة)
  static UserModel fromEmbedded(UserEmbedded embedded) {
    return UserModel(
      firstName: embedded.firstName,
      lastName: embedded.lastName,
      email: embedded.email ?? '',
      phone: embedded.phoneNumber,
      role: embedded.role != null ? UserRole.fromString(embedded.role!) : null,
      image: embedded.profilePhoto,
      isActive: embedded.isActive,
      jobsTodayCount: embedded.jobsTodayCount,
      rating: embedded.rating,
    );
  }
}
