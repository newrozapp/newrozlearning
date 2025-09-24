// lib/api.dart
import 'dart:convert';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;

class Api {
  // اكتشف base URL تلقائياً
  static String get _base {
    if (kIsWeb) return 'http://localhost:3000';
    if (Platform.isAndroid) return 'http://10.0.2.2:3000';
    return 'http://localhost:3000';
    // على جهاز حقيقي غيّرها إلى IP الماك: 'http://<YOUR_MAC_IP>:3000'
  }

  // HEALTH
  static Future<bool> health() async {
    final r = await http.get(Uri.parse('$_base/health'));
    return r.statusCode == 200;
  }

  // MESSAGES
  static Future<List<Map<String, dynamic>>> getMessages() async {
    final r = await http.get(Uri.parse('$_base/messages'));
    if (r.statusCode != 200) return [];
    final list = jsonDecode(utf8.decode(r.bodyBytes)) as List;
    return list.cast<Map<String, dynamic>>();
  }

  static Future<Map<String, dynamic>?> addMessage(String text) async {
    final r = await http.post(
      Uri.parse('$_base/messages'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'text': text}),
    );
    if (r.statusCode == 200 || r.statusCode == 201) {
      return jsonDecode(utf8.decode(r.bodyBytes)) as Map<String, dynamic>;
    }
    return null;
  }
}
