import 'package:car_fix_app/core/enums/user_role.dart';
import 'package:car_fix_app/features/auth/domain/entity/user_info.dart';

class UserModel extends User {
  const UserModel({
    super.firstName,
    super.lastName,
    required super.email,
    super.password,
    super.role,
    super.isFirstTimeLogin = false,
    super.isActive,
    super.image,
    super.phone,
    super.jobsTodayCount,
    super.rating,
  });

  // Convert JSON (Map) to UserModel
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      firstName: json['first_name'] as String?,
      lastName: json["last_name"] as String?,
      email: json['email'] as String,
      password: json['password'] as String?,
      role: json['role'] != null
          ? UserRole.fromString(json['role'] as String)
          : null,
      isFirstTimeLogin: json['isFirstTimeLogin'] as bool? ?? false,
      isActive: json['isActive'],
      image: json['profile_photo'],
      phone: json['phone_number'],
      jobsTodayCount: json['jobs_today_count'] as int?,
      rating: (json['rating'] as num?)?.toDouble(),
    );
  }

  factory UserModel.fromEntity(User user) {
    return UserModel(
      firstName: user.firstName,
      lastName: user.lastName,
      email: user.email,
      password: user.password,
      role: user.role,
      isFirstTimeLogin: user.isFirstTimeLogin,
      isActive: user.isActive,
      image: user.image,
      phone: user.phone,
      jobsTodayCount: user.jobsTodayCount,
      rating: user.rating,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'password': password,
      'role': role?.value,
      'isFirstTimeLogin': isFirstTimeLogin,
      'isActive': isActive,
      'profile_photo': image,
      'phone_number': phone,
      'jobs_today_count': jobsTodayCount,
      'rating': rating,
    };
  }
}
