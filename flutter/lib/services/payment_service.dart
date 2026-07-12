// lib/services/payment_service.dart
import 'dart:convert';
import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:http/http.dart' as http;
import '../core/auth/auth_provider.dart';
import '../models/payment_model.dart';
import '../utils/app_config.dart';

/// Service untuk semua operasi pembayaran.
/// Menggunakan ApiService pattern yang sudah ada di project.
class PaymentService {
  PaymentService._();

  static Map<String, String> _headers(String token) => {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
    'Authorization': 'Bearer $token',
    if (kIsWeb) 'X-Requested-With': 'XMLHttpRequest',
  };

  // ── Buat payment baru ─────────────────────────────────────
  /// POST /api/payments
  /// Kembalikan Map {success, data, message}
  static Future<Map<String, dynamic>> createPayment(
    String menuName,
    String method, {
    int? packageId,
    required String token,
  }) async {
    try {
      final body = <String, dynamic>{'method': method};
      if (packageId != null) {
        body['package_id'] = packageId;
      } else {
        body['menu_name'] = menuName;
      }

      final uri = Uri.parse('${AppConfig.baseUrl}/payments');
      final response = await http
          .post(uri, headers: _headers(token), body: jsonEncode(body))
          .timeout(const Duration(seconds: 15));

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if ((response.statusCode == 200 || response.statusCode == 201) &&
          data['success'] == true) {
        return {
          'success': true,
          'data': data['data'],
          'message': data['message'] ?? 'Berhasil',
        };
      }
      return {
        'success': false,
        'message': data['message'] ?? 'Gagal membuat pembayaran',
      };
    } catch (e) {
      debugPrint('PaymentService.createPayment error: $e');
      return {'success': false, 'message': 'Tidak dapat terhubung ke server'};
    }
  }

  // ── Upload bukti pembayaran ───────────────────────────────
  /// POST /api/payments/{id}/upload-proof  (multipart/form-data)
  static Future<Map<String, dynamic>> uploadProof(
    int paymentId, {
    required List<int> fileBytes,
    required String fileName,
    required String token,
  }) async {
    try {
      final uri = Uri.parse(
        '${AppConfig.baseUrl}/payments/$paymentId/upload-proof',
      );

      final request = http.MultipartRequest('POST', uri)
        ..headers.addAll({
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
          if (kIsWeb) 'X-Requested-With': 'XMLHttpRequest',
        })
        ..files.add(
          http.MultipartFile.fromBytes('proof', fileBytes, filename: fileName),
        );

      final streamed = await request.send().timeout(
        const Duration(seconds: 30),
      );
      final body = await streamed.stream.bytesToString();
      final data = jsonDecode(body) as Map<String, dynamic>;

      debugPrint('uploadProof ${streamed.statusCode}: $body');

      if (streamed.statusCode == 200 && data['success'] == true) {
        return {'success': true, 'message': data['message'] ?? 'Berhasil'};
      }
      return {
        'success': false,
        'message': data['message'] ?? 'Gagal upload bukti',
      };
    } catch (e) {
      debugPrint('PaymentService.uploadProof error: $e');
      return {'success': false, 'message': 'Gagal upload: $e'};
    }
  }

  // ── Ambil status satu payment ─────────────────────────────
  /// GET /api/payments/{id}/status
  static Future<Map<String, dynamic>> getPaymentStatus(
    int paymentId, {
    required String token,
  }) async {
    try {
      final uri = Uri.parse('${AppConfig.baseUrl}/payments/$paymentId/status');
      final response = await http
          .get(uri, headers: _headers(token))
          .timeout(const Duration(seconds: 15));

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 && data['success'] == true) {
        return {'success': true, 'data': data['data']};
      }
      return {
        'success': false,
        'message': data['message'] ?? 'Gagal mengambil status',
      };
    } catch (e) {
      debugPrint('PaymentService.getPaymentStatus error: $e');
      return {'success': false, 'message': 'Tidak dapat terhubung ke server'};
    }
  }

  // ── Ambil semua payment milik user ────────────────────────
  /// GET /api/my-payments
  static Future<List<PaymentModel>> getMyPayments({
    required String token,
  }) async {
    try {
      final uri = Uri.parse('${AppConfig.baseUrl}/my-payments');
      final response = await http
          .get(uri, headers: _headers(token))
          .timeout(const Duration(seconds: 15));

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 && data['success'] == true) {
        final list = data['data'] as List? ?? [];
        return list
            .map((e) => PaymentModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      debugPrint('PaymentService.getMyPayments error: $e');
      return [];
    }
  }

  // ── Helper: ambil token dari context (via AuthProvider) ───
  /// Dipakai di widget — ambil token dari AuthScope.of(context).token
  static String tokenFrom(AuthProvider auth) => auth.token;
}
