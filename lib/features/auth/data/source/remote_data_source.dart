import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;

import 'package:car_fix_app/core/errors/exception.dart';
import 'package:car_fix_app/core/texts/urls.dart';
import 'package:car_fix_app/features/auth/data/model/response_model.dart';
import 'package:car_fix_app/features/auth/data/model/user_model.dart';
import 'package:flutter/foundation.dart'; // ضروري لاستخدام compute
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(UserModel userModel);
  Future<void> logout();
  Future<void> register(UserModel userModel);
  Future<void> requestOTP({required String email});
  Future<void> verifyOTP({required String email, required String code});
  Future<void> resetPassword({required String email, required String password});
  Future<void> changePassword({
    required String email,
    required String currentPassword,
    required String newPassword,
  });
  Future<void> changePasswordFirstTime({
    required String email,
    required String currentPassword,
    required String newPassword,
  });
}

class AuthRemoteDataSourceImp implements AuthRemoteDataSource {
  final http.Client client;
  final SharedPreferences sharedPreferences;

  AuthRemoteDataSourceImp({
    required this.client,
    required this.sharedPreferences,
  });

  /// --- الدالة التي يتم تشغيلها داخل الـ Isolate ---
  /// يجب أن تكون static لتعمل مع compute
  static ResponseModel _parseResponse(String body) {
    final Map<String, dynamic> decoded = json.decode(body);
    return ResponseModel.fromJson(decoded);
  }

  /// --- معالجة الردود باستخدام compute ---
  Future<ResponseModel> _processResponse(http.Response response) async {
    try {
      // استخدام compute لتحليل البيانات بعيداً عن الـ Main Thread
      final responseModel = await compute(_parseResponse, response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return responseModel;
      } else if (response.statusCode == 401) {
        throw UnauthorizedException();
      } else if (response.statusCode >= 500) {
        throw ServerDownException();
      } else {
        throw ServerException(message: responseModel.message);
      }
    } catch (e) {
      if (e is ServerException ||
          e is UnauthorizedException ||
          e is ServerDownException) {
        rethrow;
      }
      throw const ServerException(
        message: "Format Error: Invalid server response",
      );
    }
  }

  Exception _handleError(dynamic e) {
    if (e is io.SocketException) return ServerDownException();
    if (e is TimeoutException) {
      return const ServerException(message: "Connection timeout");
    }
    if (e is ServerException ||
        e is UnauthorizedException ||
        e is ServerDownException) {
      return e as Exception;
    }
    return ServerException(message: e.toString());
  }

  @override
  Future<UserModel> login(UserModel userModel) async {
    try {
      final response = await client
          .post(
            Uri.parse('$BASE_URL/auth/login'),
            body: json.encode(userModel.toJson()),
            headers: {"Content-Type": "application/json"},
          )
          .timeout(const Duration(seconds: 10));
      final responseModel = await _processResponse(response);

      if (responseModel.token != null) {
        final token = responseModel.token!;
        await sharedPreferences.setString("token", token);
        await sharedPreferences.setString(
          'me',
          jsonEncode(responseModel.user!.toJson()),
        );
        return responseModel.user!;
      } else {
        throw const ServerException(message: "No token received");
      }
    } catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> register(UserModel userModel) async {
    try {
      final response = await client
          .post(
            Uri.parse("$BASE_URL/auth/register"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode(userModel.toJson()),
          )
          .timeout(const Duration(seconds: 10));

      await _processResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> verifyOTP({required String email, required String code}) async {
    try {
      final response = await client
          .post(
            Uri.parse('$BASE_URL/auth/verify-otp'),
            body: json.encode({"email": email, "otp": code}),
            headers: {"Content-Type": "application/json"},
          )
          .timeout(const Duration(seconds: 10));

      await _processResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> logout() async {
    await sharedPreferences.remove("token");
    await sharedPreferences.remove("me");
  }

  @override
  Future<void> requestOTP({required String email}) async {
    try {
      final response = await client
          .post(
            Uri.parse('$BASE_URL/auth/request-otp'),
            body: json.encode({"email": email}),
            headers: {"Content-Type": "application/json"},
          )
          .timeout(const Duration(seconds: 10));
      await _processResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await client
          .post(
            Uri.parse('$BASE_URL/auth/reset-password'),
            body: json.encode({"email": email, "password": password}),
            headers: {"Content-Type": "application/json"},
          )
          .timeout(const Duration(seconds: 10));
      await _processResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> changePassword({
    required String email,
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final response = await client
          .post(
            Uri.parse('$BASE_URL/auth/change-password'),
            body: json.encode({
              "email": email,
              "oldPassword": currentPassword,
              "newPassword": newPassword,
            }),
            headers: {"Content-Type": "application/json"},
          )
          .timeout(const Duration(seconds: 10));
      await _processResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> changePasswordFirstTime({
    required String email,
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final response = await client
          .post(
            Uri.parse('$BASE_URL/auth/change-password-first-time'),
            body: json.encode({
              "email": email,
              "currentPassword": currentPassword,
              "newPassword": newPassword,
            }),
            headers: {"Content-Type": "application/json"},
          )
          .timeout(const Duration(seconds: 10));
      final responseModel = await _processResponse(response);

      // Update cached user data to mark first login as false
      final meJson = sharedPreferences.getString('me');
      if (meJson != null) {
        final userData = jsonDecode(meJson);
        userData['isFirstTimeLogin'] = false;
        print(userData);
        await sharedPreferences.setString('me', jsonEncode(userData));
      }
    } catch (e) {
      throw _handleError(e);
    }
  }
}
