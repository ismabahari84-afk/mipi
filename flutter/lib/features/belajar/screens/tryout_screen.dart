import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class _TryoutData {
  final String nama;
  final int jumlahSoal;
  final int durasiMenit;
  final String? tanggalMulai;
  const _TryoutData({
    required this.nama,
    required this.jumlahSoal,
    required this.durasiMenit,
    this.tanggalMulai,
  });
}

class TryoutScreen extends StatefulWidget {
  const TryoutScreen({super.key});
  @override
  State<TryoutScreen> createState() => _TryoutScreenState();
}

class _TryoutScreenState extends State<TryoutScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  static const _berlangsung = [
    _TryoutData(nama: 'UTBK Saintek Paket 1', jumlahSoal: 60, durasiMenit: 90),
    _TryoutData(nama: 'PAS Semester Ganjil', jumlahSoal: 40, durasiMenit: 60),
    _TryoutData(nama: 'Simulasi SNBT 2024', jumlahSoal: 80, durasiMenit: 120),
  ];

  static const _akanDatang = [
    _TryoutData(
      nama: 'UTBK Saintek Paket 2',
      jumlahSoal: 60,
      durasiMenit: 90,
      tanggalMulai: '25 Jan 2025',
    ),
    _TryoutData(
      nama: 'Try Out Nasional MIPI',
      jumlahSoal: 100,
      durasiMenit: 150,
      tanggalMulai: '1 Feb 2025',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _konfirmasiMulai(_TryoutData tryout) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Mulai Tryout?', style: AppTextStyles.heading2),
        content: Text(
          'Kamu akan mengerjakan "${tryout.nama}" dengan ${tryout.jumlahSoal} soal dalam ${tryout.durasiMenit} menit.',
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
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TryoutSoalScreen(tryout: tryout),
                ),
              );
            },
            child: const Text('Mulai', style: TextStyle(color: Colors.white)),
          ),
        ],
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
        title: const Text('Tryout', style: AppTextStyles.heading2),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primary,
          labelStyle: AppTextStyles.sectionTitle,
          tabs: const [
            Tab(text: 'Berlangsung'),
            Tab(text: 'Akan Datang'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: _berlangsung.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final t = _berlangsung[index];
              return _TryoutCard(
                tryout: t,
                isActive: true,
                onMulai: () => _konfirmasiMulai(t),
              );
            },
          ),
          ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: _akanDatang.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) =>
                _TryoutCard(tryout: _akanDatang[index], isActive: false),
          ),
        ],
      ),
    );
  }
}

class _TryoutCard extends StatelessWidget {
  final _TryoutData tryout;
  final bool isActive;
  final VoidCallback? onMulai;
  const _TryoutCard({
    required this.tryout,
    required this.isActive,
    this.onMulai,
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
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isActive
                  ? AppColors.green.withValues(alpha: 0.1)
                  : AppColors.gold.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              isActive ? 'Berlangsung' : 'Akan Datang',
              style: AppTextStyles.labelSmall.copyWith(
                color: isActive ? AppColors.green : AppColors.gold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(tryout.nama, style: AppTextStyles.sectionTitle),
          const SizedBox(height: 8),
          Row(
            children: [
              _InfoChip(
                icon: Icons.quiz_outlined,
                label: '${tryout.jumlahSoal} Soal',
              ),
              const SizedBox(width: 12),
              _InfoChip(
                icon: Icons.timer_outlined,
                label: '${tryout.durasiMenit} Menit',
              ),
              if (tryout.tanggalMulai != null) ...[
                const SizedBox(width: 12),
                _InfoChip(
                  icon: Icons.calendar_today_outlined,
                  label: tryout.tanggalMulai!,
                ),
              ],
            ],
          ),
          if (isActive) ...[
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: onMulai,
                child: const Text(
                  'Mulai',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.textSecondary),
        const SizedBox(width: 4),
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

class TryoutSoalScreen extends StatefulWidget {
  final _TryoutData tryout;
  const TryoutSoalScreen({super.key, required this.tryout});
  @override
  State<TryoutSoalScreen> createState() => _TryoutSoalScreenState();
}

class _TryoutSoalScreenState extends State<TryoutSoalScreen> {
  int _currentIndex = 0;
  final Map<int, String> _jawaban = {};
  late int _sisaDetik;
  Timer? _timer;

  static const _soalList = [
    _SoalTryout(
      pertanyaan:
          'Benda bermassa 5 kg dilempar vertikal ke atas dengan kecepatan awal 20 m/s. Tinggi maksimum yang dicapai adalah... (g = 10 m/s²)',
      pilihan: ['A. 10 m', 'B. 20 m', 'C. 30 m', 'D. 40 m'],
      kunciJawaban: 'B. 20 m',
    ),
    _SoalTryout(
      pertanyaan:
          'Reaksi antara asam klorida (HCl) dengan natrium hidroksida (NaOH) menghasilkan...',
      pilihan: [
        'A. NaCl + H₂',
        'B. NaCl + H₂O',
        'C. Na + HCl',
        'D. NaOH + Cl₂',
      ],
      kunciJawaban: 'B. NaCl + H₂O',
    ),
    _SoalTryout(
      pertanyaan: 'Mitosis adalah proses pembelahan sel yang menghasilkan...',
      pilihan: [
        'A. 4 sel anak dengan kromosom haploid',
        'B. 2 sel anak dengan kromosom diploid',
        'C. 4 sel anak dengan kromosom diploid',
        'D. 2 sel anak dengan kromosom haploid',
      ],
      kunciJawaban: 'B. 2 sel anak dengan kromosom diploid',
    ),
    _SoalTryout(
      pertanyaan: 'Jika f(x) = 3x² - 2x + 1, maka f\'(x) adalah...',
      pilihan: ['A. 6x - 2', 'B. 3x - 2', 'C. 6x + 2', 'D. 3x + 1'],
      kunciJawaban: 'A. 6x - 2',
    ),
    _SoalTryout(
      pertanyaan: 'Peristiwa Rengasdengklok terjadi pada tanggal...',
      pilihan: [
        'A. 15 Agustus 1945',
        'B. 16 Agustus 1945',
        'C. 17 Agustus 1945',
        'D. 18 Agustus 1945',
      ],
      kunciJawaban: 'B. 16 Agustus 1945',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _sisaDetik = widget.tryout.durasiMenit * 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_sisaDetik <= 0) {
        t.cancel();
        _submitTryout();
      } else {
        setState(() => _sisaDetik--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _timerText {
    final m = _sisaDetik ~/ 60;
    final s = _sisaDetik % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  void _submitTryout() {
    _timer?.cancel();
    int benar = 0;
    for (int i = 0; i < _soalList.length; i++) {
      if (_jawaban[i] == _soalList[i].kunciJawaban) benar++;
    }
    final skor = (benar / _soalList.length * 100).round();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Hasil Tryout', style: AppTextStyles.heading2),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: const BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                '$skor',
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Kamu menjawab $benar dari ${_soalList.length} soal dengan benar.',
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text(
                'Selesai',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final soal = _soalList[_currentIndex];
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: const BackButton(color: AppColors.textPrimary),
        title: Text(
          'Soal ${_currentIndex + 1}/${_soalList.length}',
          style: AppTextStyles.heading2,
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _sisaDetik < 60
                  ? AppColors.pink.withValues(alpha: 0.1)
                  : AppColors.background,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.timer_outlined,
                  size: 16,
                  color: _sisaDetik < 60 ? AppColors.pink : AppColors.primary,
                ),
                const SizedBox(width: 4),
                Text(
                  _timerText,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: _sisaDetik < 60 ? AppColors.pink : AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: (_currentIndex + 1) / _soalList.length,
            backgroundColor: AppColors.background,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            minHeight: 4,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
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
              child: Text(
                soal.pertanyaan,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 20),
            ...soal.pilihan.map((p) {
              final isSelected = _jawaban[_currentIndex] == p;
              return GestureDetector(
                onTap: () => setState(() => _jawaban[_currentIndex] = p),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textHint,
                    ),
                  ),
                  child: Text(
                    p,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: isSelected ? Colors.white : AppColors.textPrimary,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ),
              );
            }),
            const Spacer(),
            Row(
              children: [
                if (_currentIndex > 0) ...[
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () => setState(() => _currentIndex--),
                      child: const Text(
                        'Sebelumnya',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      if (_currentIndex < _soalList.length - 1)
                        setState(() => _currentIndex++);
                      else
                        _submitTryout();
                    },
                    child: Text(
                      _currentIndex < _soalList.length - 1
                          ? 'Berikutnya'
                          : 'Submit',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SoalTryout {
  final String pertanyaan;
  final List<String> pilihan;
  final String kunciJawaban;
  const _SoalTryout({
    required this.pertanyaan,
    required this.pilihan,
    required this.kunciJawaban,
  });
}
