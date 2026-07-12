import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class SikatSoalScreen extends StatefulWidget {
  const SikatSoalScreen({super.key});
  @override
  State<SikatSoalScreen> createState() => _SikatSoalScreenState();
}

class _SikatSoalScreenState extends State<SikatSoalScreen> {
  String? _selectedMapel;
  int _currentIndex = 0;
  String? _selectedJawaban;
  bool _answered = false;
  int _benar = 0;
  int _salah = 0;
  bool _selesai = false;

  static const _mapelList = [
    _MapelData(
      nama: 'Fisika',
      warna: AppColors.cardPink,
      textColor: AppColors.pink,
      icon: '⚡',
    ),
    _MapelData(
      nama: 'Kimia',
      warna: AppColors.cardOrange,
      textColor: AppColors.gold,
      icon: '🧪',
    ),
    _MapelData(
      nama: 'Biologi',
      warna: AppColors.cardGreen,
      textColor: AppColors.green,
      icon: '🌿',
    ),
    _MapelData(
      nama: 'Matematika',
      warna: AppColors.cardBlue,
      textColor: AppColors.primary,
      icon: '📐',
    ),
    _MapelData(
      nama: 'Sejarah',
      warna: AppColors.cardBrown,
      textColor: Color(0xFF8B5E3C),
      icon: '📜',
    ),
    _MapelData(
      nama: 'B. Inggris',
      warna: AppColors.cardPurple,
      textColor: AppColors.primaryLight,
      icon: '🌍',
    ),
  ];

  static const _soalPerMapel = <String, List<_SoalData>>{
    'Fisika': [
      _SoalData(
        pertanyaan: 'Satuan dari gaya dalam SI adalah...',
        pilihan: ['A. Joule', 'B. Newton', 'C. Watt', 'D. Pascal'],
        jawaban: 'B. Newton',
      ),
      _SoalData(
        pertanyaan: 'Kecepatan cahaya di ruang hampa adalah...',
        pilihan: [
          'A. 3×10⁶ m/s',
          'B. 3×10⁷ m/s',
          'C. 3×10⁸ m/s',
          'D. 3×10⁹ m/s',
        ],
        jawaban: 'C. 3×10⁸ m/s',
      ),
      _SoalData(
        pertanyaan: 'Hukum kekekalan energi menyatakan bahwa energi...',
        pilihan: [
          'A. Dapat diciptakan',
          'B. Dapat dimusnahkan',
          'C. Tidak dapat diciptakan maupun dimusnahkan',
          'D. Selalu bertambah',
        ],
        jawaban: 'C. Tidak dapat diciptakan maupun dimusnahkan',
      ),
    ],
    'Kimia': [
      _SoalData(
        pertanyaan: 'Rumus kimia air adalah...',
        pilihan: ['A. H₂O₂', 'B. HO', 'C. H₂O', 'D. H₃O'],
        jawaban: 'C. H₂O',
      ),
      _SoalData(
        pertanyaan: 'Nomor atom karbon (C) adalah...',
        pilihan: ['A. 4', 'B. 6', 'C. 8', 'D. 12'],
        jawaban: 'B. 6',
      ),
      _SoalData(
        pertanyaan: 'pH larutan netral adalah...',
        pilihan: ['A. 0', 'B. 7', 'C. 14', 'D. 1'],
        jawaban: 'B. 7',
      ),
    ],
    'Biologi': [
      _SoalData(
        pertanyaan: 'DNA terdapat di dalam...',
        pilihan: [
          'A. Sitoplasma',
          'B. Ribosom',
          'C. Nukleus',
          'D. Mitokondria',
        ],
        jawaban: 'C. Nukleus',
      ),
      _SoalData(
        pertanyaan: 'Proses respirasi aerob menghasilkan...',
        pilihan: ['A. O₂', 'B. CO₂ dan H₂O', 'C. Glukosa', 'D. Protein'],
        jawaban: 'B. CO₂ dan H₂O',
      ),
      _SoalData(
        pertanyaan:
            'Sel tumbuhan memiliki organel yang tidak dimiliki sel hewan, yaitu...',
        pilihan: ['A. Mitokondria', 'B. Ribosom', 'C. Kloroplas', 'D. Nukleus'],
        jawaban: 'C. Kloroplas',
      ),
    ],
    'Matematika': [
      _SoalData(
        pertanyaan: 'Nilai dari 2³ × 2² adalah...',
        pilihan: ['A. 16', 'B. 32', 'C. 64', 'D. 128'],
        jawaban: 'B. 32',
      ),
      _SoalData(
        pertanyaan: 'Luas lingkaran dengan jari-jari 7 cm adalah... (π = 22/7)',
        pilihan: ['A. 44 cm²', 'B. 154 cm²', 'C. 22 cm²', 'D. 77 cm²'],
        jawaban: 'B. 154 cm²',
      ),
      _SoalData(
        pertanyaan: 'Turunan dari f(x) = x³ adalah...',
        pilihan: ['A. x²', 'B. 2x²', 'C. 3x²', 'D. 3x'],
        jawaban: 'C. 3x²',
      ),
    ],
    'Sejarah': [
      _SoalData(
        pertanyaan:
            'Kerajaan Majapahit mencapai puncak kejayaannya pada masa pemerintahan...',
        pilihan: [
          'A. Raden Wijaya',
          'B. Hayam Wuruk',
          'C. Tribhuwana',
          'D. Jayanegara',
        ],
        jawaban: 'B. Hayam Wuruk',
      ),
      _SoalData(
        pertanyaan: 'Sumpah Pemuda diikrarkan pada tanggal...',
        pilihan: [
          'A. 17 Agustus 1928',
          'B. 28 Oktober 1928',
          'C. 20 Mei 1908',
          'D. 1 Juni 1945',
        ],
        jawaban: 'B. 28 Oktober 1928',
      ),
      _SoalData(
        pertanyaan: 'VOC didirikan oleh Belanda pada tahun...',
        pilihan: ['A. 1596', 'B. 1602', 'C. 1619', 'D. 1641'],
        jawaban: 'B. 1602',
      ),
    ],
    'B. Inggris': [
      _SoalData(
        pertanyaan: 'The synonym of "happy" is...',
        pilihan: ['A. Sad', 'B. Angry', 'C. Joyful', 'D. Tired'],
        jawaban: 'C. Joyful',
      ),
      _SoalData(
        pertanyaan: 'Choose the correct sentence:',
        pilihan: [
          'A. She go to school every day',
          'B. She goes to school every day',
          'C. She going to school every day',
          'D. She gone to school every day',
        ],
        jawaban: 'B. She goes to school every day',
      ),
      _SoalData(
        pertanyaan: 'The antonym of "ancient" is...',
        pilihan: ['A. Old', 'B. Modern', 'C. Historical', 'D. Traditional'],
        jawaban: 'B. Modern',
      ),
    ],
  };

  List<_SoalData> get _soalList => _soalPerMapel[_selectedMapel] ?? [];

  void _pilihJawaban(String jawaban) {
    if (_answered) return;
    setState(() {
      _selectedJawaban = jawaban;
      _answered = true;
      if (jawaban == _soalList[_currentIndex].jawaban)
        _benar++;
      else
        _salah++;
    });
  }

  void _soalBerikutnya() {
    if (_currentIndex < _soalList.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedJawaban = null;
        _answered = false;
      });
    } else {
      setState(() => _selesai = true);
    }
  }

  void _reset() {
    setState(() {
      _selectedMapel = null;
      _currentIndex = 0;
      _selectedJawaban = null;
      _answered = false;
      _benar = 0;
      _salah = 0;
      _selesai = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: BackButton(
          color: AppColors.textPrimary,
          onPressed: () {
            if (_selectedMapel != null)
              _reset();
            else
              Navigator.pop(context);
          },
        ),
        title: Text(
          _selectedMapel == null ? 'Sikat Soal' : _selectedMapel!,
          style: AppTextStyles.heading2,
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.shadow),
        ),
      ),
      body: _selectedMapel == null
          ? _MapelPicker(
              mapelList: _mapelList,
              onPilih: (m) => setState(() => _selectedMapel = m),
            )
          : _selesai
          ? _HasilScreen(
              benar: _benar,
              salah: _salah,
              total: _soalList.length,
              onUlang: _reset,
            )
          : _SoalView(
              soal: _soalList[_currentIndex],
              currentIndex: _currentIndex,
              total: _soalList.length,
              selectedJawaban: _selectedJawaban,
              answered: _answered,
              onPilih: _pilihJawaban,
              onBerikutnya: _soalBerikutnya,
            ),
    );
  }
}

class _MapelPicker extends StatelessWidget {
  final List<_MapelData> mapelList;
  final ValueChanged<String> onPilih;
  const _MapelPicker({required this.mapelList, required this.onPilih});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Pilih Mata Pelajaran', style: AppTextStyles.sectionTitle),
          const SizedBox(height: 4),
          const Text(
            'Pilih mapel untuk mulai latihan soal cepat',
            style: AppTextStyles.bodyMedium,
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.4,
              ),
              itemCount: mapelList.length,
              itemBuilder: (context, index) {
                final m = mapelList[index];
                return GestureDetector(
                  onTap: () => onPilih(m.nama),
                  child: Container(
                    decoration: BoxDecoration(
                      color: m.warna,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.shadow,
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(m.icon, style: const TextStyle(fontSize: 32)),
                        const SizedBox(height: 8),
                        Text(
                          m.nama,
                          style: AppTextStyles.sectionTitle.copyWith(
                            color: m.textColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SoalView extends StatelessWidget {
  final _SoalData soal;
  final int currentIndex;
  final int total;
  final String? selectedJawaban;
  final bool answered;
  final ValueChanged<String> onPilih;
  final VoidCallback onBerikutnya;
  const _SoalView({
    required this.soal,
    required this.currentIndex,
    required this.total,
    required this.selectedJawaban,
    required this.answered,
    required this.onPilih,
    required this.onBerikutnya,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Soal ${currentIndex + 1} dari $total',
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const Spacer(),
              Text(
                '${((currentIndex + 1) / total * 100).round()}%',
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (currentIndex + 1) / total,
              backgroundColor: AppColors.background,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.primary,
              ),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Text(
              soal.pertanyaan,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textPrimary,
                fontSize: 15,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 20),
          ...soal.pilihan.map((p) {
            final isSelected = selectedJawaban == p;
            final isBenar = p == soal.jawaban;
            Color bgColor = AppColors.surface;
            Color borderColor = AppColors.textHint;
            Color textColor = AppColors.textPrimary;
            if (answered) {
              if (isBenar) {
                bgColor = AppColors.green.withValues(alpha: 0.1);
                borderColor = AppColors.green;
                textColor = AppColors.green;
              } else if (isSelected) {
                bgColor = AppColors.pink.withValues(alpha: 0.1);
                borderColor = AppColors.pink;
                textColor = AppColors.pink;
              }
            } else if (isSelected) {
              bgColor = AppColors.primary.withValues(alpha: 0.08);
              borderColor = AppColors.primary;
              textColor = AppColors.primary;
            }
            return GestureDetector(
              onTap: () => onPilih(p),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: borderColor),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        p,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: textColor,
                          fontWeight: isSelected || (answered && isBenar)
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                    if (answered && isBenar)
                      const Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.green,
                        size: 18,
                      ),
                    if (answered && isSelected && !isBenar)
                      const Icon(
                        Icons.cancel_rounded,
                        color: AppColors.pink,
                        size: 18,
                      ),
                  ],
                ),
              ),
            );
          }),
          const Spacer(),
          if (answered)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: onBerikutnya,
                child: Text(
                  currentIndex < total - 1 ? 'Soal Berikutnya' : 'Lihat Hasil',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _HasilScreen extends StatelessWidget {
  final int benar, salah, total;
  final VoidCallback onUlang;
  const _HasilScreen({
    required this.benar,
    required this.salah,
    required this.total,
    required this.onUlang,
  });

  @override
  Widget build(BuildContext context) {
    final skor = (benar / total * 100).round();
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(
                color: AppColors.cardBlue,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                '$skor',
                style: const TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Latihan Selesai!', style: AppTextStyles.heading1),
            const SizedBox(height: 8),
            Text(
              'Kamu menjawab $benar benar dan $salah salah dari $total soal.',
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.primary),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Keluar',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: onUlang,
                    child: const Text(
                      'Ulangi',
                      style: TextStyle(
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

class _MapelData {
  final String nama, icon;
  final Color warna, textColor;
  const _MapelData({
    required this.nama,
    required this.warna,
    required this.textColor,
    required this.icon,
  });
}

class _SoalData {
  final String pertanyaan, jawaban;
  final List<String> pilihan;
  const _SoalData({
    required this.pertanyaan,
    required this.pilihan,
    required this.jawaban,
  });
}
