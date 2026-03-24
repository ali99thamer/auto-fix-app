import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;

import 'package:car_fix_app/core/texts/urls.dart';
import 'package:car_fix_app/features/booking/data/model/booking_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/errors/exception.dart';
import '../../../auth/data/model/response_model.dart';
import '../model/dashboard_model.dart';

abstract class BookingRemoteDataSource {
  Future<List<BookingModel>> getAllBooking({
    required int page,
    required int limit,
  });
  Future<DashboardModel> getDashboardInfo();
  Future<String> assignStaff({
    required int bookingId,
    required String engineerEmail,
    required List<String> technicianEmails,
    required String scheduleTime,
  });
  Future<String> cancelBooking({required int bookingId});
  Future<List<BookingModel>> getBookingsByDate(String date);
  Future<List<BookingModel>> getMyBookings();
}

class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  final http.Client client;
  final SharedPreferences sharedPreferences;

  BookingRemoteDataSourceImpl({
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
    bool isDashboard = false,
    bool isList = false,
    bool isMessageOnly = false,
  }) async {
    try {
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(response.body);

        if (isMessageOnly) {
          return decoded['message'] ?? "Operation successful";
        }

        if (isDashboard) {
          final dashboard = DashboardModel.fromJson(decoded['data']);
          return dashboard;
        } else if (isList) {
          final List bookingsJson = decoded['bookings'] ?? [];
          return await compute(_parseBookingsList, bookingsJson);
        } else {
          // Single booking: might be under 'data' or the root
          final bookingData = decoded['data'] ?? decoded;
          return BookingModel.fromJson(bookingData);
        }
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
          e is UnexpectedException ||
          e is OfflineException ||
          e is ServerDownException) {
        rethrow;
      }
      throw ServerException(message: e.toString());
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

  @override
  Future<List<BookingModel>> getAllBooking({
    required int page,
    required int limit,
  }) async {
    try {
      final response = await client.get(
        Uri.parse(
          "$BASE_URL/bookings",
        ).replace(queryParameters: {"page": "$page", "limit": "$limit"}),
        headers: _getHeaders(),
      );
      return await _processResponse(response, isList: true);
    } catch (e) {
      throw _handleGeneralException(e);
    }
  }

  @override
  Future<DashboardModel> getDashboardInfo() async {
    try {
      final response = await client.get(
        Uri.parse("$BASE_URL/bookings/dashboard-stats"),
        headers: _getHeaders(),
      );
      return await _processResponse(response, isDashboard: true);
    } catch (e) {
      throw _handleGeneralException(e);
    }
  }

  @override
  Future<String> assignStaff({
    required int bookingId,
    required String engineerEmail,
    required List<String> technicianEmails,
    required String scheduleTime,
  }) async {
    try {
      final response = await client.patch(
        Uri.parse("$BASE_URL/bookings/$bookingId/assign"),
        headers: _getHeaders(),
        body: jsonEncode({
          "engineer_email": engineerEmail,
          "technician_emails": technicianEmails,
          "schedule_time": scheduleTime,
        }),
      );
      return await _processResponse(response, isMessageOnly: true);
    } catch (e) {
      throw _handleGeneralException(e);
    }
  }

  @override
  Future<String> cancelBooking({required int bookingId}) async {
    try {
      final response = await client.patch(
        Uri.parse("$BASE_URL/bookings/$bookingId/cancel"),
        headers: _getHeaders(),
      );
      return await _processResponse(response, isMessageOnly: true);
    } catch (e) {
      throw _handleGeneralException(e);
    }
  }

  @override
  Future<List<BookingModel>> getBookingsByDate(String date) async {
    try {
      final response = await client.get(
        Uri.parse("$BASE_URL/bookings/date/$date"),
        headers: _getHeaders(),
      );
      return await _processResponse(response, isList: true);
    } catch (e) {
      throw _handleGeneralException(e);
    }
  }

  @override
  Future<List<BookingModel>> getMyBookings() async {
    try {
      final response = await client.get(
        Uri.parse("$BASE_URL/bookings/my-bookings"),
        headers: _getHeaders(),
      );
      return await _processResponse(response, isList: true);
    } catch (e) {
      throw _handleGeneralException(e);
    }
  }
}

// Top-level function for compute
List<BookingModel> _parseBookingsList(List jsonList) {
  return jsonList.map((json) => BookingModel.fromJson(json)).toList();
}
