// lib/pages/payment_info_page.dart
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import '../core/auth/auth_provider.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../services/payment_service.dart';
import 'payment_status_page.dart';

/// Halaman instruksi pembayaran + upload bukti.
/// Support file: JPG, PNG, PDF — menggunakan file_picker.
/// Setelah upload sukses → pushReplacement ke PaymentStatusPage.
class PaymentInfoPage extends StatefulWidget {
  final Map<String, dynamic> paymentData;

  /// Token dipass eksplisit untuk menghindari race condition AuthScope
  final String initialToken;

  const PaymentInfoPage({
    super.key,
    required this.paymentData,
    this.initialToken = '',
  });

  @override
  State<PaymentInfoPage> createState() => _PaymentInfoPageState();
}

class _PaymentInfoPageState extends State<PaymentInfoPage> {
  Uint8List? _fileBytes;
  String? _fileName;
  bool _isPdf = false;
  bool _isUploading = false;

  /// Token: gunakan AuthScope jika tersedia, fallback ke initialToken
  String get _token {
    if (!mounted) return widget.initialToken;
    final t = AuthScope.of(context).token;
    return t.isNotEmpty ? t : widget.initialToken;
  }

  // ── Getters dari paymentData ──────────────────────────────
  int get _paymentId => widget.paymentData['payment_id'] as int? ?? 0;
  String get _method => widget.paymentData['method']?.toString() ?? '';
  String get _menuName => widget.paymentData['menu_name']?.toString() ?? '';
  String? get _bankInfo => widget.paymentData['bank_account_info']?.toString();
  String? get _qrUrl => widget.paymentData['qr_code_url']?.toString();

  String get _formattedAmount {
    final a =
        double.tryParse(widget.paymentData['amount']?.toString() ?? '0') ?? 0;
    if (a == 0) return 'Gratis';
    return 'Rp ${a.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}';
  }

  bool get _isBankTransfer => _method == 'bank_transfer';

  // ── Pilih file ────────────────────────────────────────────
  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
      withData: true,
    );
    if (result == null || result.files.isEmpty) return;

    final file = result.files.first;
    if (file.bytes == null) {
      _showSnack('Gagal membaca file. Coba lagi.', isError: true);
      return;
    }
    setState(() {
      _fileBytes = file.bytes;
      _fileName = file.name;
      _isPdf = (file.extension ?? '').toLowerCase() == 'pdf';
    });
  }

  // ── Upload bukti ──────────────────────────────────────────
  Future<void> _uploadProof() async {
    if (_fileBytes == null || _fileName == null) {
      _showSnack('⚠️ Pilih bukti pembayaran terlebih dahulu', isError: true);
      return;
    }
    if (_paymentId == 0) {
      _showSnack('ID pembayaran tidak valid', isError: true);
      return;
    }

    final token = _token;
    if (token.isEmpty) {
      _showSnack('Sesi login habis. Silakan login ulang.', isError: true);
      return;
    }

    setState(() => _isUploading = true);

    final result = await PaymentService.uploadProof(
      _paymentId,
      fileBytes: _fileBytes!,
      fileName: _fileName!,
      token: token,
    );

    if (!mounted) return;
    setState(() => _isUploading = false);

    if (result['success'] == true) {
      _showSnack('✅ Bukti berhasil dikirim! Menunggu verifikasi admin.');
      await Future.delayed(const Duration(milliseconds: 600));
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              PaymentStatusPage(paymentId: _paymentId, initialToken: token),
        ),
      );
    } else {
      _showSnack(
        result['message']?.toString() ?? 'Gagal upload bukti',
        isError: true,
      );
    }
  }

  void _showSnack(String msg, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? Colors.red.shade400 : AppColors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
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
          'Instruksi Pembayaran',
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
            _buildHeaderBanner(),
            const SizedBox(height: 24),

            _buildSectionTitle(
              'Cara Pembayaran',
              Icons.format_list_numbered_rounded,
            ),
            const SizedBox(height: 12),
            ..._buildSteps(),
            const SizedBox(height: 24),

            if (_isBankTransfer && _bankInfo != null) ...[
              _buildSectionTitle(
                'Rekening Tujuan',
                Icons.account_balance_rounded,
              ),
              const SizedBox(height: 10),
              _InfoCard(content: _bankInfo!),
              const SizedBox(height: 24),
            ],

            if (!_isBankTransfer) ...[
              _buildSectionTitle('QR Code Pembayaran', Icons.qr_code_2_rounded),
              const SizedBox(height: 10),
              _QrSection(qrUrl: _qrUrl),
              const SizedBox(height: 24),
            ],

            _buildSectionTitle(
              'Upload Bukti Pembayaran',
              Icons.upload_file_rounded,
            ),
            const SizedBox(height: 4),
            Text(
              'Pilih file bukti transfer / QR (JPG, PNG, atau PDF)',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.txtSecondary(context),
              ),
            ),
            const SizedBox(height: 14),

            _buildFilePreview(),
            const SizedBox(height: 14),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _isUploading ? null : _pickFile,
                icon: const Icon(Icons.attach_file_rounded, size: 18),
                label: Text(_fileBytes == null ? 'Pilih File' : 'Ganti File'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: BorderSide(
                    color: AppColors.primary.withValues(alpha: 0.5),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _isUploading ? null : _uploadProof,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  disabledBackgroundColor: AppColors.primary.withValues(
                    alpha: 0.5,
                  ),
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
                            'Mengirim bukti...',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      )
                    : const Text(
                        '✅  Kirim Bukti Pembayaran',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 16),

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
                      'Akses akan aktif setelah bukti pembayaran diverifikasi oleh admin. Proses biasanya 1×24 jam.',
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
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderBanner() {
    return Container(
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
            _menuName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              _InfoChip(label: _formattedAmount, icon: Icons.sell_rounded),
              _InfoChip(
                label: _isBankTransfer ? 'Transfer Bank' : 'QRIS',
                icon: _isBankTransfer
                    ? Icons.account_balance_rounded
                    : Icons.qr_code_2_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 8),
        Text(
          title,
          style: AppTextStyles.sectionTitle.copyWith(
            color: AppColors.txtPrimary(context),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildSteps() {
    final steps = _isBankTransfer
        ? [
            'Salin nomor rekening di bawah',
            'Transfer sebesar $_formattedAmount',
            'Ambil screenshot/foto bukti transfer',
            'Pilih file lalu tekan "Kirim Bukti Pembayaran"',
          ]
        : [
            'Scan QR Code di bawah menggunakan aplikasi e-wallet/bank',
            'Bayar sebesar $_formattedAmount',
            'Ambil screenshot bukti pembayaran',
            'Pilih file lalu tekan "Kirim Bukti Pembayaran"',
          ];

    return steps.asMap().entries.map((e) {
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
                  '${e.key + 1}',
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
                e.value,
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
    }).toList();
  }

  Widget _buildFilePreview() {
    if (_fileBytes == null) {
      return GestureDetector(
        onTap: _isUploading ? null : _pickFile,
        child: Container(
          width: double.infinity,
          height: 120,
          decoration: BoxDecoration(
            color: AppColors.surf(context),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.cloud_upload_outlined,
                size: 36,
                color: AppColors.primary.withValues(alpha: 0.6),
              ),
              const SizedBox(height: 8),
              Text(
                'Tap untuk pilih file',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.txtSecondary(context),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'JPG, PNG, atau PDF',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.txtSecondary(context),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surf(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.green.withValues(alpha: 0.4),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowOf(context),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          if (!_isPdf)
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.memory(
                _fileBytes!,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            )
          else
            Container(
              height: 80,
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.picture_as_pdf_rounded,
                    color: Colors.red,
                    size: 36,
                  ),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Text(
                      _fileName ?? 'dokumen.pdf',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(
                _isPdf ? Icons.picture_as_pdf_rounded : Icons.image_rounded,
                size: 16,
                color: AppColors.green,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  _fileName ?? '',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.txtPrimary(context),
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                '${(_fileBytes!.length / 1024).toStringAsFixed(1)} KB',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.txtSecondary(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Sub-widgets ─────────────────────────────────────────────────────────────

class _InfoCard extends StatelessWidget {
  final String content;
  const _InfoCard({required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surf(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowOf(context),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        content,
        style: TextStyle(
          fontSize: 14,
          color: AppColors.txtPrimary(context),
          height: 1.6,
        ),
      ),
    );
  }
}

class _QrSection extends StatelessWidget {
  final String? qrUrl;
  const _QrSection({this.qrUrl});

  @override
  Widget build(BuildContext context) {
    return Center(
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
        child: qrUrl != null && qrUrl!.isNotEmpty
            ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  qrUrl!,
                  width: 200,
                  height: 200,
                  fit: BoxFit.contain,
                  loadingBuilder: (_, child, progress) =>
                      progress == null ? child : const _QrLoadingPlaceholder(),
                  errorBuilder: (_, e, st) => const _QrPlaceholder(),
                ),
              )
            : const _QrPlaceholder(),
      ),
    );
  }
}

class _QrLoadingPlaceholder extends StatelessWidget {
  const _QrLoadingPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 200,
      height: 200,
      child: Center(child: CircularProgressIndicator(color: AppColors.primary)),
    );
  }
}

class _QrPlaceholder extends StatelessWidget {
  const _QrPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 200,
      height: 200,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.qr_code_2_rounded, size: 120, color: Color(0xFF1A1D3B)),
          SizedBox(height: 8),
          Text(
            'QR QRIS',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.textHint,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final IconData icon;
  const _InfoChip({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 12),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
