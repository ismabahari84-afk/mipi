import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class DownloadManagerScreen extends StatefulWidget {
  const DownloadManagerScreen({super.key});
  @override
  State<DownloadManagerScreen> createState() => _DownloadManagerScreenState();
}

class _DownloadManagerScreenState extends State<DownloadManagerScreen> {
  final List<_DownloadItem> _sedangDiunduh = [
    _DownloadItem(
      id: 'd1',
      nama: 'Materi Fisika - Gelombang dan Optik',
      ukuran: '12.4 MB',
      tanggal: '',
      progress: 0.65,
      sedangDiunduh: true,
    ),
  ];

  final List<_DownloadItem> _sudahDiunduh = [
    _DownloadItem(
      id: 's1',
      nama: 'Materi Kimia - Ikatan Kimia Lengkap',
      ukuran: '8.2 MB',
      tanggal: '10 Jan 2025',
      progress: 1.0,
      sedangDiunduh: false,
    ),
    _DownloadItem(
      id: 's2',
      nama: 'Bank Soal UTBK Saintek 2024',
      ukuran: '15.7 MB',
      tanggal: '8 Jan 2025',
      progress: 1.0,
      sedangDiunduh: false,
    ),
    _DownloadItem(
      id: 's3',
      nama: 'Video Pembelajaran Biologi - Sel',
      ukuran: '45.3 MB',
      tanggal: '5 Jan 2025',
      progress: 1.0,
      sedangDiunduh: false,
    ),
  ];

  void _hapusFile(_DownloadItem item) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Hapus File?', style: AppTextStyles.heading2),
        content: Text(
          'File "${item.nama}" akan dihapus dari perangkat kamu.',
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Batal',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.pink,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
              setState(() => _sudahDiunduh.removeWhere((f) => f.id == item.id));
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _bukaFile(_DownloadItem item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Membuka: ${item.nama}'),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: const BackButton(color: AppColors.textPrimary),
        title: const Text('Download Manager', style: AppTextStyles.heading2),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.shadow),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_sedangDiunduh.isNotEmpty) ...[
            _SectionHeader(
              title: 'Sedang Diunduh',
              count: _sedangDiunduh.length,
              color: AppColors.gold,
            ),
            const SizedBox(height: 10),
            ..._sedangDiunduh.map(
              (item) => _DownloadCard(item: item, onHapus: null, onBuka: null),
            ),
            const SizedBox(height: 20),
          ],
          _SectionHeader(
            title: 'Sudah Diunduh',
            count: _sudahDiunduh.length,
            color: AppColors.green,
          ),
          const SizedBox(height: 10),
          if (_sudahDiunduh.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text(
                  'Belum ada file yang diunduh',
                  style: AppTextStyles.bodyMedium,
                ),
              ),
            )
          else
            ..._sudahDiunduh.map(
              (item) => _DownloadCard(
                item: item,
                onHapus: () => _hapusFile(item),
                onBuka: () => _bukaFile(item),
              ),
            ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final int count;
  final Color color;
  const _SectionHeader({
    required this.title,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: AppTextStyles.sectionTitle),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '$count',
            style: AppTextStyles.labelSmall.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}

class _DownloadCard extends StatelessWidget {
  final _DownloadItem item;
  final VoidCallback? onHapus;
  final VoidCallback? onBuka;
  const _DownloadCard({
    required this.item,
    required this.onHapus,
    required this.onBuka,
  });

  IconData _fileIcon(String nama) {
    if (nama.toLowerCase().contains('video'))
      return Icons.play_circle_outline_rounded;
    if (nama.toLowerCase().contains('soal') ||
        nama.toLowerCase().contains('bank'))
      return Icons.quiz_outlined;
    return Icons.description_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: item.sedangDiunduh
                      ? AppColors.gold.withValues(alpha: 0.1)
                      : AppColors.cardBlue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  item.sedangDiunduh
                      ? Icons.downloading_rounded
                      : _fileIcon(item.nama),
                  color: item.sedangDiunduh
                      ? AppColors.gold
                      : AppColors.primary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.nama,
                      style: AppTextStyles.sectionTitle.copyWith(fontSize: 13),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          item.ukuran,
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        if (!item.sedangDiunduh && item.tanggal.isNotEmpty) ...[
                          const Text(' · ', style: AppTextStyles.bodyMedium),
                          Text(
                            item.tanggal,
                            style: AppTextStyles.labelSmall.copyWith(
                              color: AppColors.textHint,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              if (!item.sedangDiunduh) ...[
                if (onBuka != null)
                  GestureDetector(
                    onTap: onBuka,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.open_in_new_rounded,
                        size: 18,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                const SizedBox(width: 8),
                if (onHapus != null)
                  GestureDetector(
                    onTap: onHapus,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.pink.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.delete_outline_rounded,
                        size: 18,
                        color: AppColors.pink,
                      ),
                    ),
                  ),
              ],
            ],
          ),
          if (item.sedangDiunduh) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: item.progress,
                      backgroundColor: AppColors.background,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.gold,
                      ),
                      minHeight: 6,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '${(item.progress * 100).round()}%',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.gold,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _DownloadItem {
  final String id, nama, ukuran, tanggal;
  final double progress;
  final bool sedangDiunduh;
  const _DownloadItem({
    required this.id,
    required this.nama,
    required this.ukuran,
    required this.tanggal,
    required this.progress,
    required this.sedangDiunduh,
  });
}
