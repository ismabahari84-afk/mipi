import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class TryoutPahamifyScreen extends StatefulWidget {
  const TryoutPahamifyScreen({super.key});
  @override
  State<TryoutPahamifyScreen> createState() => _TryoutPahamifyScreenState();
}

class _TryoutPahamifyScreenState extends State<TryoutPahamifyScreen> {
  String _selectedFilter = 'UTBK';
  static const _filters = ['UTBK', 'PAS', 'Ujian Mandiri'];

  static const _tryoutList = [
    _TryoutPahamifyData(
      id: '1',
      nama: 'UTBK Saintek Intensif 2024',
      kategori: 'UTBK',
      jumlahPeserta: 12450,
      rating: 4.8,
      jumlahSoal: 80,
      durasiMenit: 120,
      isFree: false,
    ),
    _TryoutPahamifyData(
      id: '2',
      nama: 'UTBK Soshum Paket Lengkap',
      kategori: 'UTBK',
      jumlahPeserta: 9870,
      rating: 4.7,
      jumlahSoal: 80,
      durasiMenit: 120,
      isFree: false,
    ),
    _TryoutPahamifyData(
      id: '3',
      nama: 'PAS Semester Ganjil IPA',
      kategori: 'PAS',
      jumlahPeserta: 5320,
      rating: 4.6,
      jumlahSoal: 50,
      durasiMenit: 90,
      isFree: true,
    ),
    _TryoutPahamifyData(
      id: '4',
      nama: 'Ujian Mandiri UI 2024',
      kategori: 'Ujian Mandiri',
      jumlahPeserta: 7890,
      rating: 4.9,
      jumlahSoal: 60,
      durasiMenit: 100,
      isFree: false,
    ),
    _TryoutPahamifyData(
      id: '5',
      nama: 'PAS Semester Genap IPS',
      kategori: 'PAS',
      jumlahPeserta: 4100,
      rating: 4.5,
      jumlahSoal: 50,
      durasiMenit: 90,
      isFree: true,
    ),
    _TryoutPahamifyData(
      id: '6',
      nama: 'Ujian Mandiri ITB Saintek',
      kategori: 'Ujian Mandiri',
      jumlahPeserta: 6540,
      rating: 4.8,
      jumlahSoal: 70,
      durasiMenit: 110,
      isFree: false,
    ),
  ];

  List<_TryoutPahamifyData> get _filtered =>
      _tryoutList.where((t) => t.kategori == _selectedFilter).toList();

  void _ikutTryout(_TryoutPahamifyData tryout) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Mendaftar: ${tryout.nama}'),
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
        title: const Text('Tryout Pahamify', style: AppTextStyles.heading2),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.shadow),
        ),
      ),
      body: ListView(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryLight],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '🏆 Tryout Terpercaya',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Uji Kemampuanmu\nSekarang!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Latihan soal berkualitas tinggi untuk persiapan UTBK, PAS, dan Ujian Mandiri.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 52,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final f = _filters[index];
                final isSelected = _selectedFilter == f;
                return GestureDetector(
                  onTap: () => setState(() => _selectedFilter = f),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textHint,
                      ),
                    ),
                    child: Text(
                      f,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: isSelected
                            ? Colors.white
                            : AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          ..._filtered.map(
            (t) => _TryoutPahamifyCard(tryout: t, onIkut: () => _ikutTryout(t)),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _TryoutPahamifyCard extends StatelessWidget {
  final _TryoutPahamifyData tryout;
  final VoidCallback onIkut;
  const _TryoutPahamifyCard({required this.tryout, required this.onIkut});

  String _formatPeserta(int n) =>
      n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}k peserta' : '$n peserta';

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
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
              Expanded(
                child: Text(tryout.nama, style: AppTextStyles.sectionTitle),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: tryout.isFree
                      ? AppColors.green.withValues(alpha: 0.1)
                      : AppColors.gold.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  tryout.isFree ? 'Gratis' : 'Premium',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: tryout.isFree ? AppColors.green : AppColors.gold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _StatChip(
                icon: Icons.quiz_outlined,
                label: '${tryout.jumlahSoal} Soal',
              ),
              const SizedBox(width: 12),
              _StatChip(
                icon: Icons.timer_outlined,
                label: '${tryout.durasiMenit} Menit',
              ),
              const SizedBox(width: 12),
              _StatChip(
                icon: Icons.people_outline_rounded,
                label: _formatPeserta(tryout.jumlahPeserta),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              ...List.generate(5, (i) {
                final filled = i < tryout.rating.floor();
                final half = !filled && i < tryout.rating;
                return Icon(
                  half ? Icons.star_half_rounded : Icons.star_rounded,
                  size: 16,
                  color: filled || half ? AppColors.gold : AppColors.textHint,
                );
              }),
              const SizedBox(width: 4),
              Text(
                tryout.rating.toStringAsFixed(1),
                style: AppTextStyles.labelSmall.copyWith(color: AppColors.gold),
              ),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: onIkut,
                child: const Text(
                  'Ikut',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _StatChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.textSecondary),
        const SizedBox(width: 3),
        Text(
          label,
          style: AppTextStyles.labelSmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _TryoutPahamifyData {
  final String id, nama, kategori;
  final int jumlahPeserta, jumlahSoal, durasiMenit;
  final double rating;
  final bool isFree;
  const _TryoutPahamifyData({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.jumlahPeserta,
    required this.rating,
    required this.jumlahSoal,
    required this.durasiMenit,
    required this.isFree,
  });
}
