// lib/pages/payment_status_page.dart
import 'dart:async';
import 'package:flutter/material.dart';
import '../core/auth/auth_provider.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../models/payment_model.dart';
import '../routes/app_routes.dart';
import '../services/payment_service.dart';

/// Halaman status pembayaran — polling otomatis setiap 10 detik.
/// Mendukung token fallback (initialToken) untuk menghindari race condition.
class PaymentStatusPage extends StatefulWidget {
  final int paymentId;

  /// Token dipass eksplisit dari halaman sebelumnya
  final String initialToken;

  const PaymentStatusPage({
    super.key,
    required this.paymentId,
    this.initialToken = '',
  });

  @override
  State<PaymentStatusPage> createState() => _PaymentStatusPageState();
}

class _PaymentStatusPageState extends State<PaymentStatusPage> {
  PaymentModel? _payment;
  bool _isLoading = true;
  String? _error;
  Timer? _timer;

  /// Token: gunakan AuthScope jika tersedia, fallback ke initialToken
  String get _token {
    if (!mounted) return widget.initialToken;
    final t = AuthScope.of(context).token;
    return t.isNotEmpty ? t : widget.initialToken;
  }

  @override
  void initState() {
    super.initState();
    // postFrameCallback agar AuthScope sudah terpasang saat pertama fetch
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchStatus();
      _timer = Timer.periodic(
        const Duration(seconds: 10),
        (_) => _fetchStatus(),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _fetchStatus() async {
    if (!mounted) return;

    final token = _token;
    if (token.isEmpty) {
      setState(() {
        _isLoading = false;
        _error = 'Sesi login habis. Silakan login ulang.';
      });
      _timer?.cancel();
      return;
    }

    final result = await PaymentService.getPaymentStatus(
      widget.paymentId,
      token: token,
    );

    if (!mounted) return;

    if (result['success'] == true) {
      final data = result['data'];
      final payment = PaymentModel.fromJson(data as Map<String, dynamic>);
      setState(() {
        _payment = payment;
        _isLoading = false;
        _error = null;
      });
      // Hentikan polling jika sudah final
      if (payment.isApproved || payment.isRejected) {
        _timer?.cancel();
      }
    } else {
      setState(() {
        _isLoading = false;
        _error = result['message']?.toString() ?? 'Gagal memuat status';
      });
    }
  }

  void _backToHome() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.main,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg(context),
      appBar: AppBar(
        backgroundColor: AppColors.surf(context),
        elevation: 0,
        leading: BackButton(color: AppColors.txtPrimary(context)),
        title: Text(
          'Status Pembayaran',
          style: AppTextStyles.heading2.copyWith(
            color: AppColors.txtPrimary(context),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.divider(context)),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _isLoading = true;
                _error = null;
              });
              _fetchStatus();
            },
            icon: const Icon(Icons.refresh_rounded, color: AppColors.primary),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            )
          : _error != null
          ? _buildError()
          : _buildContent(),
    );
  }

  Widget _buildError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              size: 60,
              color: AppColors.textHint,
            ),
            const SizedBox(height: 16),
            Text(
              _error ?? 'Gagal memuat status',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.txtSecondary(context)),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _isLoading = true;
                  _error = null;
                });
                _fetchStatus();
              },
              icon: const Icon(Icons.refresh_rounded, size: 18),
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

  Widget _buildContent() {
    final p = _payment!;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 20),

          _StatusIcon(status: p.status),
          const SizedBox(height: 20),

          Text(
            p.statusLabel,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: _statusColor(p.status),
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _statusDescription(p.status),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.txtSecondary(context),
              height: 1.5,
            ),
          ),

          const SizedBox(height: 28),

          // Detail card
          Container(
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
            ),
            child: Column(
              children: [
                _DetailRow(label: 'ID Pembayaran', value: '#${p.id}'),
                _DetailRow(label: 'Menu', value: p.menuName),
                _DetailRow(label: 'Metode', value: p.methodLabel),
                _DetailRow(label: 'Jumlah', value: p.formattedAmount),
                _DetailRow(
                  label: 'Status',
                  value: p.statusLabel,
                  valueColor: _statusColor(p.status),
                ),
                if (p.isRejected && p.rejectReason != null) ...[
                  const Divider(height: 24),
                  _DetailRow(
                    label: 'Alasan Ditolak',
                    value: p.rejectReason!,
                    valueColor: Colors.red.shade400,
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 28),

          // Pending — info polling
          if (p.isPending)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3CD),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.access_time_rounded,
                    color: Color(0xFFF57F17),
                    size: 18,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Halaman ini otomatis diperbarui setiap 10 detik. Verifikasi biasanya selesai dalam 1×24 jam.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF92400E),
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // Approved
          if (p.isApproved) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFD4F5EC),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    color: Color(0xFF00897B),
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Akses sudah aktif! Kamu bisa langsung belajar sekarang.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF00897B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _backToHome,
                icon: const Icon(Icons.home_rounded, size: 20),
                label: const Text(
                  'Kembali ke Home',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.green,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],

          // Rejected
          if (p.isRejected) ...[
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
                label: const Text(
                  'Coba Lagi',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'approved':
        return const Color(0xFF00897B);
      case 'rejected':
        return Colors.red.shade400;
      default:
        return const Color(0xFFF57F17);
    }
  }

  String _statusDescription(String status) {
    switch (status) {
      case 'approved':
        return 'Pembayaran Anda telah dikonfirmasi.\nAkses premium sudah aktif!';
      case 'rejected':
        return 'Pembayaran Anda ditolak.\nSilakan coba lagi dengan bukti yang valid.';
      default:
        return 'Bukti pembayaran Anda sedang\ndireview oleh admin.';
    }
  }
}

// ─── Sub-widgets ─────────────────────────────────────────────────────────────

class _StatusIcon extends StatelessWidget {
  final String status;
  const _StatusIcon({required this.status});

  @override
  Widget build(BuildContext context) {
    final (color, bg, icon) = switch (status) {
      'approved' => (
        const Color(0xFF00897B),
        const Color(0xFFD4F5EC),
        Icons.check_circle_rounded,
      ),
      'rejected' => (
        Colors.red.shade400,
        Colors.red.shade50,
        Icons.cancel_rounded,
      ),
      _ => (
        const Color(0xFFF57F17),
        const Color(0xFFFFF3CD),
        Icons.access_time_rounded,
      ),
    };

    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: Icon(icon, color: color, size: 48),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _DetailRow({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: AppColors.txtSecondary(context),
            ),
          ),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: valueColor ?? AppColors.txtPrimary(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
