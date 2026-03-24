import 'package:car_fix_app/core/enums/user_role.dart';
import 'package:equatable/equatable.dart';

import '../../data/model/user_model.dart';

/*
{
    "firstName": "Rassol",
    "lastName": "Mohammed",
    "role": "ENGINEER",
    "email" : "rassol@autoFix.com",
    "password": "Rassol@2000"
}
*/
class User extends Equatable {
  final String? firstName;
  final String? lastName;
  final UserRole? role;
  final String email;
  final String? password;
  final String? token;
  final bool isFirstTimeLogin;
  final bool? isActive;
  final String? image;
  final String? phone;
  final int? jobsTodayCount;
  final double? rating;

  const User({
    this.firstName,
    this.lastName,
    this.role,
    required this.email,
    this.password,
    this.token,
    this.isFirstTimeLogin = false,
    this.isActive,
    this.image,
    this.phone,
    this.jobsTodayCount,
    this.rating,
  });
  User copyWith({
    String? firstName,
    String? lastName,
    bool? isActive,
    String? phone,
    UserRole? role,
    String? password,
    String? token,
    String? image,
    int? jobsTodayCount,
    double? rating,
    bool? isFirstTimeLogin,
  }) {
    return User(
      email: email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      password: password ?? this.password,
      token: token ?? this.token,
      isFirstTimeLogin: isFirstTimeLogin ?? this.isFirstTimeLogin,
      role: role ?? this.role,
      image: image ?? this.image,
      isActive: isActive ?? this.isActive,
      phone: phone ?? this.phone,
      jobsTodayCount: jobsTodayCount ?? this.jobsTodayCount,
      rating: rating ?? this.rating,
    );
  }

  factory User.fromModel(UserModel model) {
    return User(
      firstName: model.firstName,
      lastName: model.lastName,
      email: model.email,
      role: model.role,
      password: model.password,
      token: model.token,
      isFirstTimeLogin: model.isFirstTimeLogin,
      isActive: model.isActive,
      image: model.image,
      phone: model.phone,
      jobsTodayCount: model.jobsTodayCount,
      rating: model.rating,
    );
  }
  @override
  List<Object?> get props => [
    firstName,
    lastName,
    role,
    email,
    password,
    token,
    isFirstTimeLogin,
    isActive,
    image,
    phone,
    jobsTodayCount,
    rating,
  ];
}
