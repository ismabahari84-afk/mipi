import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import '../utils/app_config.dart';

/// Service generik untuk semua request ke Laravel API.
/// Mendukung Flutter Web (browser) dan Mobile (Android/iOS).
class ApiService {
  ApiService._();

  static Map<String, String> _headers({String? token}) {
    final headers = <String, String>{
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    // Flutter Web: tambah header agar preflight dikenali
    if (kIsWeb) {
      headers['X-Requested-With'] = 'XMLHttpRequest';
    }
    return headers;
  }

  /// GET request
  static Future<dynamic> get(String endpoint, {String? token}) async {
    final uri = Uri.parse('${AppConfig.baseUrl}$endpoint');
    final response = await http
        .get(uri, headers: _headers(token: token))
        .timeout(const Duration(seconds: 15));
    return _handleResponse(response);
  }

  /// POST request
  static Future<dynamic> post(
    String endpoint,
    Map<String, dynamic> body, {
    String? token,
  }) async {
    final uri = Uri.parse('${AppConfig.baseUrl}$endpoint');
    final response = await http
        .post(
          uri,
          headers: _headers(token: token),
          body: jsonEncode(body),
        )
        .timeout(const Duration(seconds: 15));
    return _handleResponse(response);
  }

  /// PUT request
  static Future<dynamic> put(
    String endpoint,
    Map<String, dynamic> body, {
    String? token,
  }) async {
    final uri = Uri.parse('${AppConfig.baseUrl}$endpoint');
    final response = await http
        .put(
          uri,
          headers: _headers(token: token),
          body: jsonEncode(body),
        )
        .timeout(const Duration(seconds: 15));
    return _handleResponse(response);
  }

  /// DELETE request
  static Future<dynamic> delete(String endpoint, {String? token}) async {
    final uri = Uri.parse('${AppConfig.baseUrl}$endpoint');
    final response = await http
        .delete(uri, headers: _headers(token: token))
        .timeout(const Duration(seconds: 15));
    return _handleResponse(response);
  }

  static dynamic _handleResponse(http.Response response) {
    final decoded = jsonDecode(response.body);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    }
    final message = decoded is Map
        ? (decoded['message'] ?? 'Terjadi kesalahan')
        : 'Terjadi kesalahan';
    throw ApiException(statusCode: response.statusCode, message: message);
  }
}

class ApiException implements Exception {
  final int statusCode;
  final String message;
  ApiException({required this.statusCode, required this.message});

  @override
  String toString() => 'ApiException($statusCode): $message';
}
