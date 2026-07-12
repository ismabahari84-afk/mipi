// lib/pages/payment_method_page.dart
import 'package:flutter/material.dart';
import '../core/auth/auth_provider.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../services/payment_service.dart';
import 'payment_info_page.dart';
import 'payment_status_page.dart';

/// Halaman pilih metode pembayaran: Bank Transfer atau QRIS.
/// Params:
///   [menuName]     — nama akses yang dibeli
///   [packageId]    — opsional, id package dari API
///   [initialToken] — token dari LoginScreen, dipakai jika AuthScope belum update
class PaymentMethodPage extends StatefulWidget {
  final String menuName;
  final int? packageId;
  final String initialToken; // fallback jika AuthScope belum tersedia

  const PaymentMethodPage({
    super.key,
    required this.menuName,
    this.packageId,
    this.initialToken = '',
  });

  @override
  State<PaymentMethodPage> createState() => _PaymentMethodPageState();
}

class _PaymentMethodPageState extends State<PaymentMethodPage> {
  bool _isLoading = false;
  bool _hasPending = false;
  Map<String, dynamic>? _pendingData;

  // Token disimpan di state — diambil sekali dari initialToken atau AuthScope
  late String _token;

  @override
  void initState() {
    super.initState();
    // Ambil token dari initialToken terlebih dahulu (paling reliable saat baru push)
    _token = widget.initialToken;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      // Override dengan AuthScope jika lebih baru / tidak kosong
      final scopeToken = AuthScope.of(context).token;
      if (scopeToken.isNotEmpty) _token = scopeToken;
      _checkExistingPayment();
    });
  }

  /// Cek apakah sudah ada pembayaran pending untuk menu ini.
  /// Hanya jalan jika user sudah login (token tidak kosong).
  Future<void> _checkExistingPayment() async {
    if (!mounted) return;
    if (_token.isEmpty) return; // belum login, skip

    final payments = await PaymentService.getMyPayments(token: _token);
    if (!mounted) return;

    final pending = payments
        .where((p) => p.menuName == widget.menuName && p.isPending)
        .toList();

    if (pending.isEmpty) return;

    final payment = pending.first;

    // Jika bukti sudah diupload → langsung ke halaman status
    if (payment.hasProof) {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => PaymentStatusPage(paymentId: payment.id),
        ),
      );
      return;
    }

    // Belum upload bukti → tampilkan banner lanjutkan
    setState(() {
      _hasPending = true;
      _pendingData = {
        'payment_id': payment.id,
        'amount': payment.amount,
        'method': payment.method,
        'menu_name': payment.menuName,
        'bank_account_info': payment.bankAccountInfo,
        'qr_code_url': payment.qrCodeUrl,
      };
    });
  }

  /// Lanjut ke halaman upload bukti dari pembayaran pending
  void _continuePending() {
    if (_pendingData == null) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            PaymentInfoPage(paymentData: _pendingData!, initialToken: _token),
      ),
    );
  }

  /// Buat pembayaran baru dengan metode yang dipilih
  Future<void> _selectMethod(String method) async {
    // Refresh token dari AuthScope jika sudah tersedia
    if (mounted) {
      final scopeToken = AuthScope.of(context).token;
      if (scopeToken.isNotEmpty) _token = scopeToken;
    }

    if (_token.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Sesi login habis. Silakan login ulang.'),
          backgroundColor: Colors.red.shade400,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    final result = await PaymentService.createPayment(
      widget.menuName,
      method,
      packageId: widget.packageId,
      token: _token,
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (result['success'] == true) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => PaymentInfoPage(
            paymentData: result['data'] as Map<String, dynamic>,
            initialToken: _token, // pass token ke halaman berikutnya
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result['message']?.toString() ?? 'Gagal membuat pembayaran',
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

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColors.bg(context),
          appBar: AppBar(
            backgroundColor: AppColors.surf(context),
            elevation: 0,
            leading: BackButton(color: AppColors.txtPrimary(context)),
            title: Text(
              'Pilih Metode Pembayaran',
              style: AppTextStyles.heading2.copyWith(
                color: AppColors.txtPrimary(context),
              ),
            ),
            centerTitle: true,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(height: 1, color: AppColors.divider(context)),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Banner pending ─────────────────────────
                  if (_hasPending) ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.amber.shade50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.amber.shade200),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.info_rounded,
                                color: Colors.amber,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Pembayaran Pending',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.txtPrimary(context),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Anda sudah memilih metode sebelumnya. Silakan upload bukti pembayaran.',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.txtSecondary(context),
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _continuePending,
                              icon: const Icon(
                                Icons.upload_file_rounded,
                                size: 18,
                              ),
                              label: const Text('Lanjutkan Upload Bukti'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                textStyle: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // ── Info pembelian ─────────────────────────
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF4F7CFF), Color(0xFF6AA8FF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.shopping_cart_rounded,
                          color: Colors.white,
                          size: 32,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Pembelian Akses',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.menuName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  Text(
                    'Pilih metode pembayaran:',
                    style: AppTextStyles.sectionTitle.copyWith(
                      color: AppColors.txtPrimary(context),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Transfer Bank ──────────────────────────
                  _MethodCard(
                    icon: Icons.account_balance_rounded,
                    title: 'Transfer Bank',
                    subtitle: 'Transfer ke rekening bank kami',
                    isLoading: _isLoading,
                    onTap: () => _selectMethod('bank_transfer'),
                  ),

                  const SizedBox(height: 14),

                  // ── QRIS ──────────────────────────────────
                  _MethodCard(
                    icon: Icons.qr_code_2_rounded,
                    title: 'QRIS',
                    subtitle: 'Scan QR untuk pembayaran instan',
                    isLoading: _isLoading,
                    onTap: () => _selectMethod('qr_code'),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),

        // ── Loading overlay ──────────────────────────────────
        if (_isLoading)
          Container(
            color: Colors.black.withValues(alpha: 0.25),
            child: const Center(
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 40,
                        height: 40,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(height: 14),
                      Text(
                        'Memproses...',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// ─── Method Card ──────────────────────────────────────────────────────────────

class _MethodCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isLoading;
  final VoidCallback onTap;

  const _MethodCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isLoading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: AnimatedOpacity(
        opacity: isLoading ? 0.5 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surf(context),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowOf(context),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.15),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              // Icon
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: AppColors.primary, size: 28),
              ),
              const SizedBox(width: 16),

              // Label
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.txtPrimary(context),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.txtSecondary(context),
                      ),
                    ),
                  ],
                ),
              ),

              // Arrow
              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: AppColors.primary,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
