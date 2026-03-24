import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;

import 'package:car_fix_app/core/enums/service_type.dart';
import 'package:car_fix_app/core/errors/exception.dart';
import 'package:car_fix_app/core/texts/urls.dart';
import 'package:car_fix_app/features/auth/data/model/response_model.dart';
import 'package:car_fix_app/features/services/data/model/service_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

abstract class ServiceRemoteDataSource {
  Future<List<ServiceModel>> getAllServices({int page = 1, int limit = 10});
  Future<List<ServiceModel>> getDeactivatedServices({
    int page = 1,
    int limit = 10,
  });
  Future<void> reactivateService(String serviceName);
  Future<ServiceModel> getServiceByName(String name);
  Future<ServiceModel> createService(ServiceModel service, {String? imagePath});
  Future<ServiceModel> updateService(
    ServiceModel service, {
    String? imagePath,
    required String oldName,
  });
  Future<void> deleteService(String id);
  Future<void> patchServiceImage(String id, String image);
}

class ServiceRemoteDataSourceImpl implements ServiceRemoteDataSource {
  final http.Client client;
  final SharedPreferences sharedPreferences;

  ServiceRemoteDataSourceImpl({
    required this.client,
    required this.sharedPreferences,
  });

  // --- دالات مساعدة (Helpers) ---

  Map<String, String> _getHeaders() {
    final token = sharedPreferences.getString("token");
    return {
      "Content-Type": "application/json",
      if (token != null) "Authorization": "Bearer $token",
    };
  }

  // دالة موحدة لمعالجة الردود (JSON)
  Future<dynamic> _processResponse(
    http.Response response, {
    bool isList = false,
  }) async {
    try {
      if (response.statusCode == 200 || response.statusCode == 201) {
        if (isList) {
          return await compute(_parseServiceList, response.body);
        }
        return ServiceModel.fromJson(jsonDecode(response.body)['service']);
      } else if (response.statusCode == 401) {
        throw UnauthorizedException();
      } else if (response.statusCode >= 500) {
        throw ServerDownException();
      } else {
        final msg = ResponseModel.fromJson(jsonDecode(response.body)).message;
        throw ServerException(message: msg);
      }
    } catch (e) {
      if (e is ServerException ||
          e is UnauthorizedException ||
          e is ServerDownException) {
        rethrow;
      }
      throw const ServerException(
        message: "حدث خطأ في معالجة البيانات من السيرفر",
      );
    }
  }

  // دالة موحدة لمعالجة الأخطاء الشائعة (Connection/Timeout)
  Exception _handleGeneralException(dynamic e) {
    if (e is io.SocketException) {
      return ServerDownException();
    }
    if (e is TimeoutException) {
      return const ServerException(
        message: "انتهت مهلة الاتصال، يرجى المحاولة مرة أخرى",
      );
    }
    if (e is ServerException ||
        e is UnauthorizedException ||
        e is ServerDownException) {
      return e as Exception;
    }
    return ServerException(message: e.toString());
  }

  // --- دوال الـ Parsing (يجب أن تكون static أو global للـ compute) ---
  static List<ServiceModel> _parseServiceList(String body) {
    final List data = jsonDecode(body)['services'];
    return data.map((json) => ServiceModel.fromJson(json)).toList();
  }

  // --- التنفيذ الفعلي (Implementation) ---

  @override
  Future<List<ServiceModel>> getAllServices({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await client
          .get(
            Uri.parse('$BASE_URL/services').replace(
              queryParameters: {
                "page": page.toString(),
                "limit": limit.toString(),
              },
            ),
            headers: _getHeaders(),
          )
          .timeout(const Duration(seconds: 10));

      return await _processResponse(response, isList: true);
    } catch (e) {
      throw _handleGeneralException(e);
    }
  }

  @override
  Future<ServiceModel> createService(
    ServiceModel service, {
    String? imagePath,
  }) async {
    return _sendMultipartRequest(
      'POST',
      '$BASE_URL/services',
      service,
      imagePath,
    );
  }

  @override
  Future<ServiceModel> updateService(
    ServiceModel service, {
    String? imagePath,
    required String oldName,
  }) async {
    return _sendMultipartRequest(
      'PUT',
      '$BASE_URL/services/',
      service,
      imagePath,
      oldName: oldName,
    );
  }

  Future<ServiceModel> _sendMultipartRequest(
    String method,
    String url,
    ServiceModel service,
    String? imagePath, {
    String? oldName,
  }) async {
    try {
      final token = sharedPreferences.getString("token");
      var request = http.MultipartRequest(method, Uri.parse(url));
      if (token != null) request.headers["Authorization"] = "Bearer $token";

      request.fields.addAll({
        'oldName': oldName!,
        'name': service.name,
        'price': service.price.toString(),
        'type': service.type.toBackendString(),
        'description': service.description,
        'duration': service.duration.toString(),
      });

      if (imagePath != null && imagePath.isNotEmpty) {
        request.files.add(
          await http.MultipartFile.fromPath('image', imagePath),
        );
      }

      final streamedResponse = await request.send().timeout(
        const Duration(seconds: 20),
      );
      final response = await http.Response.fromStream(streamedResponse);

      return await _processResponse(response);
    } catch (e) {
      throw _handleGeneralException(e);
    }
  }

  @override
  Future<void> deleteService(String name) async {
    try {
      final response = await client
          .delete(Uri.parse('$BASE_URL/services/$name'), headers: _getHeaders())
          .timeout(const Duration(seconds: 10));

      await _processResponse(response);
    } catch (e) {
      throw _handleGeneralException(e);
    }
  }

  @override
  Future<ServiceModel> getServiceByName(String name) async {
    try {
      final response = await client
          .get(Uri.parse('$BASE_URL/services/$name'), headers: _getHeaders())
          .timeout(const Duration(seconds: 10));

      return await _processResponse(response);
    } catch (e) {
      throw _handleGeneralException(e);
    }
  }

  @override
  Future<List<ServiceModel>> getDeactivatedServices({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await client
          .get(
            Uri.parse('$BASE_URL/services/deactive').replace(
              queryParameters: {
                "page": page.toString(),
                "limit": limit.toString(),
              },
            ),
            headers: _getHeaders(),
          )
          .timeout(const Duration(seconds: 10));

      return await _processResponse(response, isList: true);
    } catch (e) {
      throw _handleGeneralException(e);
    }
  }

  @override
  Future<void> reactivateService(String serviceName) async {
    try {
      final response = await client
          .patch(
            Uri.parse('$BASE_URL/services/$serviceName/reactivate'),
            headers: _getHeaders(),
          )
          .timeout(const Duration(seconds: 10));

      await _processResponse(response);
    } catch (e) {
      throw _handleGeneralException(e);
    }
  }

  @override
  Future<void> patchServiceImage(String id, String image) async {
    try {
      var request = http.MultipartRequest(
        'PATCH',
        Uri.parse('$BASE_URL/services/$id/image'),
      );
      final token = sharedPreferences.getString("token");
      if (token != null) request.headers["Authorization"] = "Bearer $token";
      request.files.add(await http.MultipartFile.fromPath('image', image));

      final response = await http.Response.fromStream(await request.send());
      await _processResponse(response);
    } catch (e) {
      throw _handleGeneralException(e);
    }
  }
}
