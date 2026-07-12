// lib/utils/access_guard.dart
import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'app_config.dart';

/// Hasil cek akses dari backend.
/// - granted          → user boleh langsung masuk
/// - login_required   → user belum login, arahkan ke LoginPage
/// - payment_required → user sudah login tapi belum bayar, arahkan ke PaymentMethodPage
/// - error            → gagal cek (koneksi, dsb.)
enum AccessStatus { granted, loginRequired, paymentRequired, error }

/// AccessGuard — wrapper untuk endpoint GET /api/check-access?menu_name=...
/// Semua keputusan akses berdasarkan response database asli, bukan local storage.
class AccessGuard {
  AccessGuard._();

  // ── Cek akses ke menu/package tertentu ───────────────────
  /// [menuName] — display_name package atau nama menu
  /// [token]    — Bearer token user yang sudah login (kosong jika belum login)
  ///
  /// Response JSON yang diharapkan dari Laravel:
  /// { "access": "granted" | "login_required" | "payment_required" }
  static Future<AccessStatus> checkAccess(
    String menuName, {
    String token = '',
  }) async {
    try {
      final uri = Uri.parse(
        '${AppConfig.baseUrl}/check-access?menu_name=${Uri.encodeQueryComponent(menuName)}',
      );

      final headers = <String, String>{
        'Accept': 'application/json',
        if (token.isNotEmpty) 'Authorization': 'Bearer $token',
        if (kIsWeb) 'X-Requested-With': 'XMLHttpRequest',
      };

      final response = await http
          .get(uri, headers: headers)
          .timeout(const Duration(seconds: 10));

      debugPrint(
        'AccessGuard [$menuName] ${response.statusCode}: ${response.body}',
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body) as Map<String, dynamic>;

        // Support dua format response:
        // 1. { "access": "granted" }
        // 2. { "success": true, "data": { "access": "granted" } }
        final raw =
            body['access']?.toString() ??
            (body['data'] is Map
                ? (body['data'] as Map)['access']?.toString()
                : null) ??
            '';

        switch (raw) {
          case 'granted':
            return AccessStatus.granted;
          case 'login_required':
            return AccessStatus.loginRequired;
          case 'payment_required':
            return AccessStatus.paymentRequired;
          default:
            debugPrint('AccessGuard: unknown access value "$raw"');
            return AccessStatus.error;
        }
      }

      // 401 → token expired / belum login
      if (response.statusCode == 401) {
        return AccessStatus.loginRequired;
      }

      // 403 → sudah login tapi belum bayar
      if (response.statusCode == 403) {
        return AccessStatus.paymentRequired;
      }

      return AccessStatus.error;
    } catch (e) {
      debugPrint('AccessGuard.checkAccess error: $e');
      return AccessStatus.error;
    }
  }
}
