import 'package:car_fix_app/features/auth/data/model/user_model.dart';

class ResponseModel {
  final String message;
  final String? token;
  final UserModel? user;

  ResponseModel({required this.message, this.token, this.user});

  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    return ResponseModel(
      message: json['message'] as String? ?? '',
      token: json['token'] as String?,
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
    );
  }
}
