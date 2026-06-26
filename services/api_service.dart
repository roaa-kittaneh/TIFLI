import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/api_config.dart';

class ApiException implements Exception {
  final int? statusCode;
  final String message;

  const ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class ApiService {
  static Uri _uri(String path) => Uri.parse('$apiBaseUrl$path');

  static Map<String, dynamic> _decodeJson(http.Response res) {
    return jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
  }

  static Never _throwForStatus(http.Response res, String fallback) {
    var message = '$fallback (${res.statusCode})';
    try {
      final body = jsonDecode(utf8.decode(res.bodyBytes));
      if (body is Map) {
        final detail = body['detail'];
        if (detail is String && detail.isNotEmpty) message = detail;
      }
    } catch (_) {
      // Keep generic message.
    }
    throw ApiException(message, statusCode: res.statusCode);
  }

  static Future<bool> checkHealth() async {
    try {
      final res = await http.get(_uri('/health')).timeout(const Duration(seconds: 5));
      if (res.statusCode != 200) return false;
      final data = _decodeJson(res);
      return data['status'] == 'online';
    } catch (_) {
      return false;
    }
  }

  /// Returns health payload including `ai_enabled` when backend is reachable.
  static Future<Map<String, dynamic>?> getHealth() async {
    try {
      final res = await http.get(_uri('/health')).timeout(const Duration(seconds: 5));
      if (res.statusCode != 200) return null;
      return _decodeJson(res);
    } catch (_) {
      return null;
    }
  }

  static Future<Map<String, dynamic>> sendChat(
    String message, {
    int? ageMonths,
  }) async {
    final hasArabic = RegExp(r'[\u0600-\u06FF]').hasMatch(message);
    final res = await http
        .post(
          _uri('/chat'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'message': message,
            'language': hasArabic ? 'ar' : 'en',
            if (ageMonths != null) 'child_age_months': ageMonths,
          }),
        )
        .timeout(const Duration(seconds: 30));

    if (res.statusCode == 200) return _decodeJson(res);
    _throwForStatus(res, 'Chat request failed');
  }

  static Future<List<dynamic>> getSchedule() async {
    final res = await http.get(_uri('/schedule')).timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) _throwForStatus(res, 'Failed to load schedule');

    final decoded = jsonDecode(utf8.decode(res.bodyBytes));
    if (decoded is Map && decoded.containsKey('schedule')) {
      return decoded['schedule'] as List<dynamic>;
    }
    return decoded as List<dynamic>;
  }

  static Future<List<dynamic>> getClinics() async {
    final res = await http.get(_uri('/clinics')).timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) _throwForStatus(res, 'Failed to load clinics');
    return _decodeJson(res)['clinics'] as List<dynamic>;
  }

  static Future<Map<String, dynamic>> saveChild({
    required String name,
    required int ageMonths,
    double? weightKg,
    double? heightCm,
  }) async {
    final res = await http
        .post(
          _uri('/child'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'name': name,
            'age_months': ageMonths,
            if (weightKg != null) 'weight_kg': weightKg,
            if (heightCm != null) 'height_cm': heightCm,
          }),
        )
        .timeout(const Duration(seconds: 10));

    if (res.statusCode == 200) return _decodeJson(res);
    _throwForStatus(res, 'Failed to save child profile');
  }
}
