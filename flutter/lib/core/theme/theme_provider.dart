import 'package:flutter/material.dart';

/// Menyimpan state ThemeMode dan notify listeners saat berubah.
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;

  void toggle() {
    _themeMode = _themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    notifyListeners();
  }
}

/// InheritedNotifier — menyebarkan ThemeProvider ke seluruh widget tree.
/// Widget yang memanggil ThemeScope.of(context) akan rebuild otomatis
/// setiap kali ThemeProvider.notifyListeners() dipanggil.
class ThemeScope extends InheritedNotifier<ThemeProvider> {
  const ThemeScope({
    super.key,
    required ThemeProvider provider,
    required super.child,
  }) : super(notifier: provider);

  /// Ambil ThemeProvider dan daftarkan widget sebagai dependent
  /// sehingga rebuild otomatis saat tema berubah.
  static ThemeProvider of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ThemeScope>();
    assert(scope != null, 'ThemeScope tidak ditemukan di widget tree');
    return scope!.notifier!;
  }
}
