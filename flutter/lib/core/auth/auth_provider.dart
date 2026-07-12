import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Menyimpan state login pengguna ke memory DAN storage permanen.
class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _nama = '';
  String _email = '';
  String _token = '';

  bool get isLoggedIn => _isLoggedIn;
  String get nama => _nama;
  String get email => _email;
  String get token => _token;

  // Key untuk SharedPreferences
  static const _keyLoggedIn = 'is_logged_in';
  static const _keyNama = 'user_nama';
  static const _keyEmail = 'user_email';
  static const _keyToken = 'user_token';

  /// Muat data login dari storage saat app dibuka.
  /// Dipanggil dari SplashPage.
  Future<void> loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool(_keyLoggedIn) ?? false;
    _nama = prefs.getString(_keyNama) ?? '';
    _email = prefs.getString(_keyEmail) ?? '';
    _token = prefs.getString(_keyToken) ?? '';
    notifyListeners();
  }

  /// Login — simpan ke memory dan storage.
  Future<void> login({
    required String email,
    required String nama,
    String token = '',
  }) async {
    _isLoggedIn = true;
    _email = email;
    _nama = nama.isNotEmpty ? nama : email.split('@').first;
    _token = token;

    // Simpan ke storage permanen
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyLoggedIn, true);
    await prefs.setString(_keyNama, _nama);
    await prefs.setString(_keyEmail, _email);
    await prefs.setString(_keyToken, _token);

    notifyListeners();
  }

  /// Logout — hapus sesi dari memory dan storage.
  /// Data premium TIDAK dihapus — tetap tersimpan per akun berdasarkan email.
  Future<void> logout() async {
    _isLoggedIn = false;
    _nama = '';
    _email = '';
    _token = '';

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyLoggedIn);
    await prefs.remove(_keyNama);
    await prefs.remove(_keyEmail);
    await prefs.remove(_keyToken);

    notifyListeners();
  }
}

/// InheritedNotifier — menyebarkan AuthProvider ke seluruh widget tree.
class AuthScope extends InheritedNotifier<AuthProvider> {
  const AuthScope({
    super.key,
    required AuthProvider provider,
    required super.child,
  }) : super(notifier: provider);

  static AuthProvider of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AuthScope>();
    assert(scope != null, 'AuthScope tidak ditemukan di widget tree');
    return scope!.notifier!;
  }
}
