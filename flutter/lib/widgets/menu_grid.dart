// lib/widgets/menu_grid.dart
import 'package:flutter/material.dart';
import '../core/auth/auth_provider.dart';
import '../core/theme/app_colors.dart';
import '../models/package_model.dart';
import '../pages/package_detail_page.dart';
import '../pages/payment_method_page.dart';
import '../routes/app_routes.dart';
import '../services/package_service.dart';
import '../utils/access_guard.dart';
import '../utils/app_config.dart';

/// MenuGrid — menampilkan daftar package dari API sebagai kartu grid.
///
/// Alur:
/// 1. Load semua packages dari API
/// 2. Untuk setiap package premium, cek access status ke backend
/// 3. Tampilkan gembok hanya jika status bukan 'granted'
/// 4. Saat card ditekan, navigasi sesuai status akses
class MenuGrid extends StatefulWidget {
  const MenuGrid({super.key});

  @override
  State<MenuGrid> createState() => _MenuGridState();
}

class _MenuGridState extends State<MenuGrid> {
  List<PackageModel> _packages = [];
  bool _loadingPackages = true;
  String? _packagesError;

  /// Set id package yang sudah granted (gratis atau sudah bayar & disetujui)
  final Set<int> _grantedIds = {};
  bool _loadingAccess = false;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  /// Dipanggil saat widget kembali ke layar (misalnya setelah pop dari payment)
  /// Ini men-trigger re-check akses agar gembok update otomatis
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Hanya re-check akses (bukan reload packages) jika packages sudah loaded
    if (!_loadingPackages && _packages.isNotEmpty) {
      _checkAllAccess(_packages);
    }
  }

  /// Load packages lalu cek access untuk semua package premium
  Future<void> _loadAll() async {
    setState(() {
      _loadingPackages = true;
      _packagesError = null;
      _grantedIds.clear();
    });

    try {
      final packages = await PackageService.getAll();
      if (!mounted) return;

      setState(() {
        _packages = packages;
        _loadingPackages = false;
        // Tandai semua gratis sebagai granted langsung
        for (final p in packages) {
          if (p.isGratis) _grantedIds.add(p.id);
        }
      });

      // Cek access untuk package premium secara paralel
      await _checkAllAccess(packages);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _packagesError = e.toString();
        _loadingPackages = false;
      });
    }
  }

  /// Cek akses semua package premium sekaligus (paralel)
  Future<void> _checkAllAccess(List<PackageModel> packages) async {
    if (!mounted) return;
    final token = AuthScope.of(context).token;

    // Hanya cek package premium
    final premiums = packages.where((p) => !p.isGratis).toList();
    if (premiums.isEmpty) return;

    setState(() => _loadingAccess = true);

    // Paralel: cek semua sekaligus
    final results = await Future.wait(
      premiums.map(
        (p) => AccessGuard.checkAccess(p.displayName, token: token)
            .then((status) => MapEntry(p.id, status)),
      ),
    );

    if (!mounted) return;

    setState(() {
      _loadingAccess = false;
      for (final entry in results) {
        if (entry.value == AccessStatus.granted) {
          _grantedIds.add(entry.key);
        } else {
          _grantedIds.remove(entry.key);
        }
      }
    });
  }

  /// Refresh penuh: reload packages + re-check access
  Future<void> _refresh() async {
    await _loadAll();
  }

  // ── Navigasi saat card ditekan ────────────────────────────
  Future<void> _handleTap(BuildContext context, PackageModel pkg) async {
    // Gratis atau sudah granted → langsung buka
    if (_grantedIds.contains(pkg.id)) {
      _openDetail(context, pkg);
      return;
    }

    final token = AuthScope.of(context).token;
    final status = await AccessGuard.checkAccess(
      pkg.displayName,
      token: token,
    );
    if (!context.mounted) return;

    switch (status) {
      case AccessStatus.granted:
        // Update local state agar gembok hilang
        setState(() => _grantedIds.add(pkg.id));
        _openDetail(context, pkg);

      case AccessStatus.loginRequired:
        await Navigator.pushNamed(
          context,
          AppRoutes.login,
          arguments: {'menu_name': pkg.displayName, 'package_id': pkg.id},
        );
        if (context.mounted) await _loadAll();

      case AccessStatus.paymentRequired:
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PaymentMethodPage(
              menuName: pkg.displayName,
              packageId: pkg.id,
              initialToken: token,
            ),
          ),
        );
        // Setelah kembali dari payment, re-check access agar gembok update
        if (context.mounted) await _loadAll();

      case AccessStatus.error:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'Gagal memeriksa akses. Periksa koneksi internet.',
            ),
            backgroundColor: Colors.red.shade400,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
    }
  }

  void _openDetail(BuildContext context, PackageModel pkg) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PackageDetailPage(packageId: pkg.id),
      ),
    );
  }

  // ── Pesan error ramah per platform ───────────────────────
  String _friendlyError(String msg) {
    if (msg.contains('SocketException') ||
        msg.contains('Connection refused') ||
        msg.contains('Network is unreachable') ||
        msg.contains('OS Error')) {
      return 'Tidak dapat terhubung ke server.\n\n'
          'Pastikan:\n'
          '• Laravel: php artisan serve --host=0.0.0.0 --port=8000\n'
          '• HP & PC terhubung WiFi yang sama\n'
          '• IP di AppConfig sudah benar\n\n'
          'URL: ${AppConfig.baseUrl}';
    }
    if (msg.contains('TimeoutException') || msg.contains('timed out')) {
      return 'Server tidak merespons (timeout).\n\n'
          'URL: ${AppConfig.baseUrl}';
    }
    if (msg.contains('Failed to fetch') || msg.contains('XMLHttpRequest')) {
      return 'Browser memblokir request (CORS).\n'
          'flutter run -d chrome --web-browser-flag "--disable-web-security"';
    }
    return 'Error: $msg\n\nURL: ${AppConfig.baseUrl}';
  }

  @override
  Widget build(BuildContext context) {
    // Loading packages
    if (_loadingPackages) {
      return const SizedBox(
        height: 180,
        child: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    // Error load packages
    if (_packagesError != null) {
      return _ErrorView(
        message: _friendlyError(_packagesError!),
        onRetry: _refresh,
      );
    }

    // Empty
    if (_packages.isEmpty) return const _EmptyView();

    return Column(
      children: [
        // Indikator loading cek akses (tipis di atas grid)
        if (_loadingAccess)
          const LinearProgressIndicator(
            color: AppColors.primary,
            backgroundColor: AppColors.cardBlue,
            minHeight: 2,
          ),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _packages.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 1.05,
          ),
          itemBuilder: (context, index) {
            final pkg = _packages[index];
            final isGranted = _grantedIds.contains(pkg.id);
            return _PackageCard(
              package: pkg,
              isGranted: isGranted,
              onTap: () => _handleTap(context, pkg),
            );
          },
        ),
      ],
    );
  }
}

// ─── Package Card ─────────────────────────────────────────────────────────────

class _PackageCard extends StatelessWidget {
  final PackageModel package;

  /// true = gratis ATAU sudah bayar & disetujui admin → tanpa gembok
  final bool isGranted;
  final VoidCallback onTap;

  const _PackageCard({
    required this.package,
    required this.isGranted,
    required this.onTap,
  });

  static _CategoryStyle _styleFor(String? kategori) {
    switch ((kategori ?? '').toLowerCase()) {
      case 'speaking':
        return _CategoryStyle(
          icon: Icons.record_voice_over_rounded,
          color: const Color(0xFFE91E8C),
          bgColor: const Color(0xFFFFE0EC),
        );
      case 'listening':
        return _CategoryStyle(
          icon: Icons.headphones_rounded,
          color: const Color(0xFF1565C0),
          bgColor: const Color(0xFFDCEEFF),
        );
      case 'reading':
        return _CategoryStyle(
          icon: Icons.menu_book_rounded,
          color: const Color(0xFF00838F),
          bgColor: const Color(0xFFD0F4F0),
        );
      case 'vocabulary':
        return _CategoryStyle(
          icon: Icons.abc_rounded,
          color: const Color(0xFF7C4DFF),
          bgColor: const Color(0xFFEDE0FF),
        );
      case 'grammar':
        return _CategoryStyle(
          icon: Icons.spellcheck_rounded,
          color: const Color(0xFF00897B),
          bgColor: const Color(0xFFD4F5EC),
        );
      case 'quiz':
        return _CategoryStyle(
          icon: Icons.quiz_rounded,
          color: const Color(0xFFE65100),
          bgColor: const Color(0xFFFFEDD5),
        );
      case 'daily practice':
        return _CategoryStyle(
          icon: Icons.calendar_today_rounded,
          color: const Color(0xFFC62828),
          bgColor: const Color(0xFFFFE0EC),
        );
      default:
        return _CategoryStyle(
          icon: Icons.school_rounded,
          color: AppColors.primary,
          bgColor: AppColors.cardBlue,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = _styleFor(package.kategori);
    final isFree = package.isGratis;

    // Badge & warna berdasarkan status akses
    final String badgeText;
    final Color badgeBg;
    final Color badgeFg;

    if (isFree) {
      badgeText = 'FREE';
      badgeBg = const Color(0xFFD4F5EC);
      badgeFg = const Color(0xFF00897B);
    } else if (isGranted) {
      badgeText = '✓ UNLOCKED';
      badgeBg = const Color(0xFFD4F5EC);
      badgeFg = const Color(0xFF00897B);
    } else {
      badgeText = 'PREMIUM';
      badgeBg = style.bgColor;
      badgeFg = style.color;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surf(context),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowOf(context),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ── Icon + badge status ────────────────────────
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: style.bgColor,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(style.icon, color: style.color, size: 28),
                ),

                // Gembok: hanya muncul jika premium DAN belum granted
                if (!isFree && !isGranted)
                  Positioned(
                    right: -4,
                    bottom: -4,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.lock_rounded,
                        color: Colors.white,
                        size: 12,
                      ),
                    ),
                  ),

                // Centang hijau: muncul jika premium dan sudah granted
                if (!isFree && isGranted)
                  Positioned(
                    right: -4,
                    bottom: -4,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        color: Color(0xFF06D6A0),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 12,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),

            // ── Nama package ────────────────────────────────
            Text(
              package.displayName,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.txtPrimary(context),
                height: 1.3,
              ),
            ),
            const SizedBox(height: 6),

            // ── Badge FREE / UNLOCKED / PREMIUM ─────────────
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                badgeText,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                  color: badgeFg,
                ),
              ),
            ),

            if (package.materialsCount > 0) ...[
              const SizedBox(height: 4),
              Text(
                '${package.materialsCount} Materi',
                style: TextStyle(
                  fontSize: 10,
                  color: AppColors.txtSecondary(context),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CategoryStyle {
  final IconData icon;
  final Color color;
  final Color bgColor;
  const _CategoryStyle({
    required this.icon,
    required this.color,
    required this.bgColor,
  });
}

// ─── Error & Empty ────────────────────────────────────────────────────────────

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              size: 52,
              color: AppColors.textHint,
            ),
            const SizedBox(height: 14),
            const Text(
              'Gagal memuat paket',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3CD),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFFFD166)),
              ),
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF92400E),
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 16),
              label: const Text('Coba Lagi'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          children: [
            const Icon(
              Icons.inbox_rounded,
              size: 48,
              color: AppColors.textHint,
            ),
            const SizedBox(height: 12),
            Text(
              'Belum ada paket tersedia',
              style: TextStyle(color: AppColors.txtSecondary(context)),
            ),
          ],
        ),
      ),
    );
  }
}
