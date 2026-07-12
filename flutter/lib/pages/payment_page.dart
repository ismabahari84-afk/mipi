// lib/pages/payment_page.dart
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../core/auth/auth_provider.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../services/auth_service.dart';

/// Halaman pembayaran dengan konfirmasi via upload/scan bukti QR.
/// Alur: Tampilkan QR → User transfer → Upload bukti → Akses terbuka
class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  Uint8List? _buktiBytes; // digunakan untuk preview di web & mobile
  bool _isUploading = false;
  bool _isConfirmed = false;
  final ImagePicker _picker = ImagePicker();

  // ── Ambil gambar dari galeri ──────────────────────────────
  Future<void> _pickFromGallery() async {
    final XFile? picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (picked != null) {
      final bytes = await picked.readAsBytes();
      setState(() {
        _buktiBytes = bytes;
      });
    }
  }

  // ── Ambil gambar dari kamera (scan QR) ────────────────────
  Future<void> _pickFromCamera() async {
    final XFile? picked = await _picker.pickImage(
      source: kIsWeb ? ImageSource.gallery : ImageSource.camera,
      imageQuality: 80,
    );
    if (picked != null) {
      final bytes = await picked.readAsBytes();
      setState(() {
        _buktiBytes = bytes;
      });
    }
  }

  // ── Konfirmasi pembayaran ─────────────────────────────────
  Future<void> _confirmPayment(String menuName) async {
    if (_buktiBytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('⚠️ Upload bukti pembayaran terlebih dahulu'),
          backgroundColor: Colors.orange.shade600,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      return;
    }

    setState(() => _isUploading = true);

    // Simulasi proses verifikasi (di produksi: kirim ke server)
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Simpan akses premium untuk menu ini, dikaitkan dengan email akun
    final String email = AuthScope.of(context).email;
    await AuthService.savePremiumAccess(email, menuName);

    setState(() {
      _isUploading = false;
      _isConfirmed = true;
    });

    // Tampilkan SnackBar sukses
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('🎉 Pembayaran dikonfirmasi! Akses $menuName terbuka.'),
        backgroundColor: AppColors.green,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

    // Kembali ke halaman sebelumnya setelah 1.5 detik
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) Navigator.pop(context, true); // return true = berhasil bayar
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final String menuName = args != null ? args.toString() : 'Menu Premium';

    return Scaffold(
      backgroundColor: AppColors.bg(context),
      appBar: AppBar(
        backgroundColor: AppColors.surf(context),
        elevation: 0,
        leading: BackButton(color: AppColors.txtPrimary(context)),
        title: Text(
          'Pembayaran',
          style: AppTextStyles.heading2.copyWith(
            color: AppColors.txtPrimary(context),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.divider(context)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Info menu ──────────────────────────────────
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
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '🔓 Akses Premium',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          menuName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Rp 25.000 • Akses selamanya',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Rp 25.000',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ── Langkah pembayaran ─────────────────────────
            Text(
              'Cara Pembayaran',
              style: AppTextStyles.sectionTitle.copyWith(
                color: AppColors.txtPrimary(context),
              ),
            ),
            const SizedBox(height: 12),
            _StepItem(
              step: '1',
              text:
                  'Scan QR Code di bawah atau transfer ke rekening BCA 1234567890',
            ),
            _StepItem(
              step: '2',
              text: 'Transfer tepat Rp 25.000 a.n. MIPI English Learning',
            ),
            _StepItem(
              step: '3',
              text: 'Screenshot/foto bukti transfer atau QR yang sudah di-scan',
            ),
            _StepItem(
              step: '4',
              text: 'Upload bukti di bawah lalu klik "Konfirmasi Pembayaran"',
            ),
            const SizedBox(height: 24),

            // ── QR Code ────────────────────────────────────
            Text(
              'QR Code Pembayaran',
              style: AppTextStyles.sectionTitle.copyWith(
                color: AppColors.txtPrimary(context),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surf(context),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.shadowOf(context),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // QR placeholder (di produksi: Image.asset('assets/qr_payment.png'))
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.qr_code_2_rounded,
                            size: 120,
                            color: Color(0xFF1A1D3B),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'QR QRIS',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.txtSecondary(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'BCA • 1234567890',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.txtPrimary(context),
                      ),
                    ),
                    Text(
                      'a.n. MIPI English Learning',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.txtSecondary(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),

            // ── Upload bukti pembayaran ─────────────────────
            Text(
              'Upload Bukti Pembayaran',
              style: AppTextStyles.sectionTitle.copyWith(
                color: AppColors.txtPrimary(context),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Screenshot transfer atau foto QR yang sudah di-scan',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.txtSecondary(context),
              ),
            ),
            const SizedBox(height: 12),

            // Preview gambar yang dipilih
            if (_buktiBytes != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.memory(
                  _buktiBytes!,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 10),
              // Tombol ganti
              Center(
                child: TextButton.icon(
                  onPressed: _pickFromGallery,
                  icon: const Icon(Icons.refresh_rounded, size: 16),
                  label: const Text('Ganti Gambar'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                  ),
                ),
              ),
            ] else ...[
              // Area upload
              GestureDetector(
                onTap: _pickFromGallery,
                child: Container(
                  width: double.infinity,
                  height: 140,
                  decoration: BoxDecoration(
                    color: AppColors.surf(context),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      width: 1.5,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.cloud_upload_outlined,
                        size: 40,
                        color: AppColors.primary.withValues(alpha: 0.6),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap untuk upload dari galeri',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.txtSecondary(context),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'atau gunakan kamera di bawah',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.txtSecondary(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 12),

            // Tombol pilih sumber gambar
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickFromGallery,
                    icon: const Icon(Icons.photo_library_rounded, size: 18),
                    label: const Text('Galeri'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: BorderSide(
                        color: AppColors.primary.withValues(alpha: 0.5),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickFromCamera,
                    icon: Icon(
                      kIsWeb
                          ? Icons.photo_library_rounded
                          : Icons.camera_alt_rounded,
                      size: 18,
                    ),
                    label: Text(kIsWeb ? 'Upload Lain' : 'Kamera'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: BorderSide(
                        color: AppColors.primary.withValues(alpha: 0.5),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),

            // ── Tombol konfirmasi ──────────────────────────
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: (_isUploading || _isConfirmed)
                    ? null
                    : () => _confirmPayment(menuName),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isConfirmed
                      ? AppColors.green
                      : AppColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  disabledBackgroundColor: _isConfirmed
                      ? AppColors.green.withValues(alpha: 0.7)
                      : AppColors.primary.withValues(alpha: 0.5),
                ),
                child: _isUploading
                    ? const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          ),
                          SizedBox(width: 12),
                          Text(
                            'Memverifikasi...',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      )
                    : Text(
                        _isConfirmed
                            ? '✅ Pembayaran Dikonfirmasi'
                            : '✅  Konfirmasi Pembayaran',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 16),

            // ── Catatan ────────────────────────────────────
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3CD),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('💡', style: TextStyle(fontSize: 16)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Akses akan aktif setelah bukti pembayaran diverifikasi. Proses verifikasi berlangsung otomatis.',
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
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// ─── Step item widget ─────────────────────────────────────────────────────────

class _StepItem extends StatelessWidget {
  final String step;
  final String text;
  const _StepItem({required this.step, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                step,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                color: AppColors.txtPrimary(context),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
