import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class BankSoalScreen extends StatefulWidget {
  const BankSoalScreen({super.key});
  @override
  State<BankSoalScreen> createState() => _BankSoalScreenState();
}

class _BankSoalScreenState extends State<BankSoalScreen> {
  String _selectedFilter = 'Semua';
  static const _filters = [
    'Semua',
    'Fisika',
    'Kimia',
    'Biologi',
    'Matematika',
    'Sejarah',
  ];

  static const _soalList = [
    _SoalData(
      id: 1,
      mapel: 'Fisika',
      pertanyaan:
          'Sebuah benda bermassa 2 kg bergerak dengan kecepatan 10 m/s. Berapakah energi kinetik benda tersebut?',
      jawaban: 'A. 100 J',
      pembahasan: 'Energi kinetik = ½mv² = ½ × 2 × 10² = 100 J.',
      pilihan: ['A. 100 J', 'B. 200 J', 'C. 50 J', 'D. 20 J'],
    ),
    _SoalData(
      id: 2,
      mapel: 'Kimia',
      pertanyaan:
          'Berapa jumlah mol atom dalam 18 gram air (H₂O)? (Ar H=1, O=16)',
      jawaban: 'C. 3 mol',
      pembahasan:
          'Mr H₂O = 18. Mol H₂O = 1 mol. Dalam 1 mol H₂O terdapat 2 mol H + 1 mol O = 3 mol atom.',
      pilihan: ['A. 1 mol', 'B. 2 mol', 'C. 3 mol', 'D. 6 mol'],
    ),
    _SoalData(
      id: 3,
      mapel: 'Biologi',
      pertanyaan:
          'Organel sel yang berfungsi sebagai tempat sintesis protein adalah...',
      jawaban: 'B. Ribosom',
      pembahasan:
          'Ribosom adalah organel sel yang berperan dalam sintesis protein.',
      pilihan: ['A. Mitokondria', 'B. Ribosom', 'C. Lisosom', 'D. Vakuola'],
    ),
    _SoalData(
      id: 4,
      mapel: 'Matematika',
      pertanyaan: 'Nilai dari log₂ 64 adalah...',
      jawaban: 'C. 6',
      pembahasan: 'log₂ 64 = x berarti 2ˣ = 64 = 2⁶, sehingga x = 6.',
      pilihan: ['A. 4', 'B. 5', 'C. 6', 'D. 8'],
    ),
    _SoalData(
      id: 5,
      mapel: 'Sejarah',
      pertanyaan: 'Proklamasi kemerdekaan Indonesia dibacakan pada tanggal...',
      jawaban: 'A. 17 Agustus 1945',
      pembahasan:
          'Proklamasi kemerdekaan Indonesia dibacakan oleh Soekarno-Hatta pada 17 Agustus 1945.',
      pilihan: [
        'A. 17 Agustus 1945',
        'B. 18 Agustus 1945',
        'C. 16 Agustus 1945',
        'D. 20 Agustus 1945',
      ],
    ),
    _SoalData(
      id: 6,
      mapel: 'Fisika',
      pertanyaan:
          'Hukum Newton II menyatakan bahwa gaya yang bekerja pada benda sama dengan...',
      jawaban: 'B. Massa × percepatan',
      pembahasan: 'Hukum Newton II: F = m × a.',
      pilihan: [
        'A. Massa × kecepatan',
        'B. Massa × percepatan',
        'C. Massa × jarak',
        'D. Massa × waktu',
      ],
    ),
    _SoalData(
      id: 7,
      mapel: 'Kimia',
      pertanyaan: 'Unsur dengan nomor atom 11 dalam tabel periodik adalah...',
      jawaban: 'C. Natrium (Na)',
      pembahasan:
          'Unsur dengan nomor atom 11 adalah Natrium (Na), golongan IA, periode 3.',
      pilihan: [
        'A. Magnesium (Mg)',
        'B. Neon (Ne)',
        'C. Natrium (Na)',
        'D. Nitrogen (N)',
      ],
    ),
    _SoalData(
      id: 8,
      mapel: 'Biologi',
      pertanyaan: 'Proses fotosintesis pada tumbuhan menghasilkan...',
      jawaban: 'A. Glukosa dan oksigen',
      pembahasan: 'Fotosintesis: 6CO₂ + 6H₂O + cahaya → C₆H₁₂O₆ + 6O₂.',
      pilihan: [
        'A. Glukosa dan oksigen',
        'B. CO₂ dan air',
        'C. Protein dan lemak',
        'D. ATP dan NADPH',
      ],
    ),
  ];

  List<_SoalData> get _filteredSoal => _selectedFilter == 'Semua'
      ? _soalList
      : _soalList.where((s) => s.mapel == _selectedFilter).toList();

  void _showJawaban(_SoalData soal) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _JawabanSheet(soal: soal),
    );
  }

  Color _mapelColor(String mapel) {
    switch (mapel) {
      case 'Fisika':
        return AppColors.cardPink;
      case 'Kimia':
        return AppColors.cardOrange;
      case 'Biologi':
        return AppColors.cardGreen;
      case 'Matematika':
        return AppColors.cardBlue;
      case 'Sejarah':
        return AppColors.cardBrown;
      default:
        return AppColors.cardPurple;
    }
  }

  Color _mapelTextColor(String mapel) {
    switch (mapel) {
      case 'Fisika':
        return AppColors.pink;
      case 'Kimia':
        return AppColors.gold;
      case 'Biologi':
        return AppColors.green;
      case 'Matematika':
        return AppColors.primary;
      case 'Sejarah':
        return const Color(0xFF8B5E3C);
      default:
        return AppColors.primaryLight;
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredSoal;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: const BackButton(color: AppColors.textPrimary),
        title: const Text('Bank Soal', style: AppTextStyles.heading2),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.shadow),
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 56,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: _filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final filter = _filters[index];
                final isSelected = _selectedFilter == filter;
                return GestureDetector(
                  onTap: () => setState(() => _selectedFilter = filter),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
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
                      filter,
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
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text(
                      'Tidak ada soal untuk mata pelajaran ini',
                      style: AppTextStyles.bodyMedium,
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final soal = filtered[index];
                      return _SoalCard(
                        soal: soal,
                        mapelColor: _mapelColor(soal.mapel),
                        mapelTextColor: _mapelTextColor(soal.mapel),
                        onLihatJawaban: () => _showJawaban(soal),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _SoalCard extends StatelessWidget {
  final _SoalData soal;
  final Color mapelColor;
  final Color mapelTextColor;
  final VoidCallback onLihatJawaban;
  const _SoalCard({
    required this.soal,
    required this.mapelColor,
    required this.mapelTextColor,
    required this.onLihatJawaban,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
              Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  color: AppColors.background,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  '${soal.id}',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: mapelColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  soal.mapel,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: mapelTextColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            soal.pertanyaan,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: onLihatJawaban,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Lihat Jawaban',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _JawabanSheet extends StatelessWidget {
  final _SoalData soal;
  const _JawabanSheet({required this.soal});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      expand: false,
      builder: (_, scrollController) => Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: ListView(
          controller: scrollController,
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textHint,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Jawaban & Pembahasan', style: AppTextStyles.heading2),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                soal.pertanyaan,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 16),
            ...soal.pilihan.map((p) {
              final isCorrect = p == soal.jawaban;
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isCorrect
                      ? AppColors.green.withValues(alpha: 0.1)
                      : AppColors.background,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isCorrect ? AppColors.green : Colors.transparent,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        p,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: isCorrect
                              ? AppColors.green
                              : AppColors.textPrimary,
                          fontWeight: isCorrect
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                    if (isCorrect)
                      const Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.green,
                        size: 18,
                      ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 16),
            const Text('Pembahasan', style: AppTextStyles.sectionTitle),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.cardBlue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                soal.pembahasan,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _SoalData {
  final int id;
  final String mapel;
  final String pertanyaan;
  final String jawaban;
  final String pembahasan;
  final List<String> pilihan;
  const _SoalData({
    required this.id,
    required this.mapel,
    required this.pertanyaan,
    required this.jawaban,
    required this.pembahasan,
    required this.pilihan,
  });
}
