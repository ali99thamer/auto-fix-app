import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;

import 'package:car_fix_app/core/errors/exception.dart';
import 'package:car_fix_app/core/texts/urls.dart';
import 'package:flutter/foundation.dart'; // ضروري لـ compute
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../auth/data/model/user_model.dart';

abstract class UserRemoteDataSource {
  Future<List<UserModel>> getAllUsers({required int page, required int limit});
  Future<List<UserModel>> getAllCustomers();
  Future<List<UserModel>> getAllEngineers();
  Future<List<UserModel>> getAllTechnician();
  Future<UserModel> getMyInfo();
  Future<UserModel> getUserByEmail({required String email});
  Future<void> updateUser(UserModel user);
  Future<void> updateMyInfo({required UserModel user});
  Future<UserModel> updateMyPhoto({required String imagePath});
  Future<void> deActiveUser({required String email});
  Future<void> reactiveUser({required String email});
}

class UserRemoteDataSourceImp implements UserRemoteDataSource {
  final http.Client client;
  final SharedPreferences sharedPreferences;

  const UserRemoteDataSourceImp({
    required this.client,
    required this.sharedPreferences,
  });

  // ================= COMMON =================

  Map<String, String> get _headers => {
    "Content-Type": "application/json",
    "Authorization": "Bearer ${sharedPreferences.getString("token")}",
  };

  // دالة مركزية لمعالجة الاستجابة باستخدام compute للتحليل
  Future<dynamic> _handleRequest(
    Future<http.Response> request, {
    String? listKey,
  }) async {
    try {
      final response = await request.timeout(const Duration(seconds: 15));

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        if (response.body.isEmpty) return null;

        // استخدام compute لتحليل الـ JSON بعيداً عن الـ Main Thread
        if (listKey != null) {
          return await compute(_parseUserList, {
            'body': response.body,
            'key': listKey,
          });
        }

        return await compute(_parseSingleUser, response.body);
      }

      final body = json.decode(response.body);
      if (response.statusCode == 401) throw UnauthorizedException();

      throw ServerException(
        message: body?['message'] ?? "Something went wrong",
      );
    } on io.SocketException {
      throw ServerDownException();
    } on TimeoutException {
      throw const ServerException(message: "Connection timeout");
    } on ServerException {
      rethrow;
    } catch (e) {
      throw UnexpectedException(message: e.toString());
    }
  }

  // ================= PARSING FUNCTIONS (STATIC) =================
  // يجب أن تكون static لتعمل مع compute

  static List<UserModel> _parseUserList(Map<String, dynamic> data) {
    final body = json.decode(data['body']);
    final key = data['key'];
    return (body[key] as List).map((e) => UserModel.fromJson(e)).toList();
  }

  static UserModel _parseSingleUser(String body) {
    final user = json.decode(body)['user'];
    return UserModel.fromJson(user);
  }

  // ================= USERS =================

  @override
  Future<List<UserModel>> getAllUsers({
    required int page,
    required int limit,
  }) async {
    return await _handleRequest(
      client.get(
        Uri.parse("$BASE_URL/users").replace(
          queryParameters: {"page": page.toString(), "limit": limit.toString()},
        ),
        headers: _headers,
      ),
      listKey: 'users',
    );
  }

  @override
  Future<List<UserModel>> getAllCustomers() async {
    return await _handleRequest(
      client.get(Uri.parse("$BASE_URL/users/customers"), headers: _headers),
      listKey: 'customers',
    );
  }

  @override
  Future<List<UserModel>> getAllEngineers() async {
    return await _handleRequest(
      client.get(Uri.parse("$BASE_URL/users/engineers"), headers: _headers),
      listKey: 'engineers',
    );
  }

  @override
  Future<List<UserModel>> getAllTechnician() async {
    return await _handleRequest(
      client.get(Uri.parse("$BASE_URL/users/technicians"), headers: _headers),
      listKey: 'technicians',
    );
  }

  // ================= SINGLE USER =================

  @override
  Future<UserModel> getMyInfo() async {
    return await _handleRequest(
      client.get(Uri.parse("$BASE_URL/users/me"), headers: _headers),
    );
  }

  @override
  Future<UserModel> getUserByEmail({required String email}) async {
    return await _handleRequest(
      client.get(Uri.parse("$BASE_URL/users/$email"), headers: _headers),
    );
  }

  // ================= UPDATE =================

  @override
  Future<void> updateUser(UserModel user) async {
    await _handleRequest(
      client.put(
        Uri.parse("$BASE_URL/users/me"),
        headers: _headers,
        body: jsonEncode(user.toJson()),
      ),
    );
  }

  @override
  Future<void> updateMyInfo({required UserModel user}) => updateUser(user);

  // ================= PHOTO (MULTIPART) =================

  @override
  Future<UserModel> updateMyPhoto({required String imagePath}) async {
    try {
      final request = http.MultipartRequest(
        "PATCH",
        Uri.parse("$BASE_URL/users/me/photo"),
      );
      request.headers.addAll({
        "Authorization": "Bearer ${sharedPreferences.getString("token")}",
      });
      request.files.add(await http.MultipartFile.fromPath("image", imagePath));

      final streamed = await request.send().timeout(
        const Duration(seconds: 20),
      );
      final response = await http.Response.fromStream(streamed);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final body = json.decode(response.body);
        return await compute(_parseSingleUser, json.encode(body));
      }

      final body = json.decode(response.body);
      throw ServerException(message: body['message'] ?? "Upload failed");
    } on io.SocketException {
      throw OfflineException();
    } on TimeoutException {
      throw const ServerException(message: "Connection timeout");
    } catch (e) {
      throw UnexpectedException(message: e.toString());
    }
  }

  // ================= STATUS =================

  @override
  Future<void> deActiveUser({required String email}) async {
    await _handleRequest(
      client.delete(Uri.parse("$BASE_URL/users/$email"), headers: _headers),
    );
  }

  @override
  Future<void> reactiveUser({required String email}) async {
    await _handleRequest(
      client.patch(
        Uri.parse("$BASE_URL/users/$email/reactivate"),
        headers: _headers,
      ),
    );
  }
}
