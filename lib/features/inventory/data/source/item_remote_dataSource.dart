import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;

import 'package:car_fix_app/core/errors/exception.dart';
import 'package:car_fix_app/core/texts/urls.dart';
import 'package:car_fix_app/features/inventory/data/models/serviceInventory_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/item_model.dart';

abstract class ItemRemoteDatasource {
  Future<List<ItemModel>> getAllItems({required int page, required int limit});
  Future<ItemModel> createItem(ItemModel item);
  Future<ItemModel> updateItem(ItemModel item);
  Future<void> deleteItem(String id);
  Future<void> assignToService(ServiceInventoryModel serviceInventoryModel);
}

class ItemRemoteDatasourceImp implements ItemRemoteDatasource {
  final http.Client client;
  final SharedPreferences sharedPreferences;

  const ItemRemoteDatasourceImp({
    required this.client,
    required this.sharedPreferences,
  });

  // --- دوال المساعدة (Helper Methods) لتقليل التكرار ---

  String _getToken() {
    final token = sharedPreferences.getString("token");
    if (token == null) {
      throw const UnexpectedException(
        message: "Token is null. Please login again.",
      );
    }
    return token;
  }

  Map<String, String> _getHeaders(String token) => {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer $token',
  };

  Future<dynamic> _performRequest(
    Future<http.Response> Function() request,
  ) async {
    try {
      final response = await request().timeout(const Duration(seconds: 10));
      final decodedBody = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return decodedBody;
      } else if (response.statusCode == 401) {
        throw const ServerException(
          message: 'Session expired. Please login again',
        );
      } else {
        throw ServerException(
          message: decodedBody['message'] ?? "Server Error",
        );
      }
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

  // --- تنفيذ الدوال الأساسية ---

  @override
  Future<List<ItemModel>> getAllItems({
    required int page,
    required int limit,
  }) async {
    final token = _getToken();
    final data = await _performRequest(
      () => client.get(
        Uri.parse("$BASE_URL/inventory").replace(
          queryParameters: {'page': page.toString(), 'limit': limit.toString()},
        ),
        headers: _getHeaders(token),
      ),
    );
    final items = (data['inventory'] as List)
        .map((item) => ItemModel.fromJson(item))
        .toList();

    return items;
  }

  @override
  Future<ItemModel> createItem(ItemModel item) async {
    final token = _getToken();
    final data = await _performRequest(
      () => client.post(
        Uri.parse("$BASE_URL/inventory"),
        headers: _getHeaders(token),
        body: jsonEncode(item.toJson()),
      ),
    );
    return ItemModel.fromJson(data['inventory']);
  }

  @override
  Future<ItemModel> updateItem(ItemModel item) async {
    final token = _getToken();
    await _performRequest(
      () => client.put(
        Uri.parse("$BASE_URL/inventory/${item.id}"),
        headers: _getHeaders(token),
        body: jsonEncode({
          'name': item.name,
          'price': item.price,
          'quantity': item.quantity,
        }),
      ),
    );
    return item;
  }

  @override
  Future<void> deleteItem(String id) async {
    final token = _getToken();
    await _performRequest(
      () => client.delete(
        Uri.parse("$BASE_URL/inventory/$id"),
        headers: _getHeaders(token),
      ),
    );
  }

  @override
  Future<void> assignToService(
    ServiceInventoryModel serviceInventoryModel,
  ) async {
    final token = _getToken();
    await _performRequest(
      () => client.post(
        Uri.parse("$BASE_URL/inventory/join-service"),
        headers: _getHeaders(token),
        body: jsonEncode(serviceInventoryModel.toJson()),
      ),
    );
  }
}
