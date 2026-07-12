// lib/utils/app_config.dart
import 'package:flutter/foundation.dart' show kIsWeb;

class AppConfig {
  AppConfig._();

  // ── IP LAN PC (hasil ipconfig → Wi-Fi IPv4) ───────────────
  // Ganti nilai ini setiap kali pindah jaringan WiFi
  static const String _lanIp = '192.168.223.13';

  // ── Base URL otomatis per platform ────────────────────────
  //
  //  Flutter WEB (browser)   → localhost:8000
  //  Emulator Android (AVD)  → 10.0.2.2:8000
  //  HP fisik via WiFi       → IP LAN PC:8000
  //
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:8000/api';
    }
    // Emulator AVD → uncomment baris di bawah:
    // return 'http://10.0.2.2:8000/api';
    return 'http://$_lanIp:8000/api';
  }
}
