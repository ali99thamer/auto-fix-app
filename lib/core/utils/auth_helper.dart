import 'package:shared_preferences/shared_preferences.dart';

class AuthHelper {
  static Future<Map<String, String>> getAuthHeaders() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    return {if (token != null) 'Authorization': 'Bearer $token'};
  }
}
