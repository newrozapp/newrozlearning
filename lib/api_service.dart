import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.0.2.2:3000"; // Android Emulator default
  // static const String baseUrl = "http://localhost:3000"; // iOS Simulator or Flutter Web

  static Future<String?> getHello() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/"));
      if (response.statusCode == 200) {
        return utf8.decode(response.bodyBytes);
      } else {
        return "Error: ${response.statusCode}";
      }
    } catch (e) {
      return "Exception: $e";
    }
  }

  static Future<String?> createUser(String name) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/users"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"name": name}),
      );
      if (response.statusCode == 201) {
        return utf8.decode(response.bodyBytes);
      } else {
        return "Error: ${response.statusCode}";
      }
    } catch (e) {
      return "Exception: $e";
    }
  }
}
