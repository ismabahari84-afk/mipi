// lib/services/auth_service.dart
import 'package:shared_preferences/shared_preferences.dart';

/// AuthService — mengelola status login dan akses premium per akun.
class AuthService {
  static bool isLogin = false;

  static const _keyToken = 'auth_token';

  // Key premium menyertakan email agar tiap akun punya data sendiri
  // Format: premium_{email_encoded}_{menu_name}
  static String _premiumKey(String email, String menuName) {
    final safeEmail = email.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '_');
    final safeMenu = menuName.toLowerCase().replaceAll(' ', '_');
    return 'premium_${safeEmail}_$safeMenu';
  }

  // ── Simpan Token ──────────────────────────────────────────
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyToken, token);
    isLogin = true;
  }

  // ── Ambil Token ───────────────────────────────────────────
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyToken);
  }

  // ── Cek Login ─────────────────────────────────────────────
  static Future<bool> checkLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_keyToken);
    isLogin = token != null && token.isNotEmpty;
    return isLogin;
  }

  // ── Logout ────────────────────────────────────────────────
  // TIDAK menghapus data premium — data tetap tersimpan per akun
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyToken);
    isLogin = false;
  }

  // ── Simpan status premium untuk menu tertentu (per akun) ──
  static Future<void> savePremiumAccess(String email, String menuName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_premiumKey(email, menuName), true);
  }

  // ── Cek apakah menu sudah dibayar (per akun) ──────────────
  static Future<bool> hasPremiumAccess(String email, String menuName) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_premiumKey(email, menuName)) ?? false;
  }

  // ── Hapus akses premium satu menu (untuk testing) ─────────
  static Future<void> revokePremiumAccess(String email, String menuName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_premiumKey(email, menuName));
  }

  // ── Hapus SEMUA akses premium satu akun ───────────────────
  static Future<void> clearAllPremiumAccessForAccount(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final safeEmail = email.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '_');
    final prefix = 'premium_${safeEmail}_';
    final keys = prefs.getKeys().where((k) => k.startsWith(prefix)).toList();
    for (final key in keys) {
      await prefs.remove(key);
    }
  }
}
