import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class TanyaMipiScreen extends StatefulWidget {
  const TanyaMipiScreen({super.key});
  @override
  State<TanyaMipiScreen> createState() => _TanyaMipiScreenState();
}

class _TanyaMipiScreenState extends State<TanyaMipiScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  static const _semuaPertanyaan = [
    _PertanyaanData(
      id: '1',
      nama: 'Andi Pratama',
      avatar: 'A',
      pertanyaan:
          'Bagaimana cara menghitung energi potensial gravitasi pada benda yang berada di ketinggian tertentu?',
      mapel: 'Fisika',
      jumlahJawaban: 5,
      waktu: '2 jam lalu',
      isMine: true,
    ),
    _PertanyaanData(
      id: '2',
      nama: 'Siti Rahayu',
      avatar: 'S',
      pertanyaan:
          'Apa perbedaan antara reaksi eksoterm dan endoterm dalam kimia? Bisa kasih contohnya?',
      mapel: 'Kimia',
      jumlahJawaban: 8,
      waktu: '4 jam lalu',
      isMine: false,
    ),
    _PertanyaanData(
      id: '3',
      nama: 'Budi Santoso',
      avatar: 'B',
      pertanyaan:
          'Jelaskan proses terjadinya fotosintesis secara lengkap beserta faktor-faktor yang mempengaruhinya!',
      mapel: 'Biologi',
      jumlahJawaban: 12,
      waktu: '6 jam lalu',
      isMine: false,
    ),
    _PertanyaanData(
      id: '4',
      nama: 'Dewi Lestari',
      avatar: 'D',
      pertanyaan:
          'Bagaimana cara menyelesaikan persamaan kuadrat dengan metode melengkapi kuadrat sempurna?',
      mapel: 'Matematika',
      jumlahJawaban: 3,
      waktu: '1 hari lalu',
      isMine: true,
    ),
    _PertanyaanData(
      id: '5',
      nama: 'Rizky Firmansyah',
      avatar: 'R',
      pertanyaan:
          'Apa yang dimaksud dengan Sumpah Palapa dan apa dampaknya bagi persatuan Nusantara?',
      mapel: 'Sejarah',
      jumlahJawaban: 7,
      waktu: '2 hari lalu',
      isMine: false,
    ),
  ];

  List<_PertanyaanData> get _milikSaya =>
      _semuaPertanyaan.where((p) => p.isMine).toList();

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

  void _showTambahPertanyaan() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const _TambahPertanyaanSheet(),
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
        title: const Text('Tanya MIPI', style: AppTextStyles.heading2),
        actions: [
          GestureDetector(
            onTap: _showTambahPertanyaan,
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add_rounded, color: Colors.white, size: 16),
                  SizedBox(width: 4),
                  Text(
                    'Tanya',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primary,
          labelStyle: AppTextStyles.sectionTitle,
          tabs: const [
            Tab(text: 'Pertanyaan Saya'),
            Tab(text: 'Semua Pertanyaan'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showTambahPertanyaan,
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _milikSaya.isEmpty
              ? const _EmptyPertanyaan()
              : _PertanyaanList(pertanyaanList: _milikSaya),
          _PertanyaanList(pertanyaanList: _semuaPertanyaan),
        ],
      ),
    );
  }
}

class _PertanyaanList extends StatelessWidget {
  final List<_PertanyaanData> pertanyaanList;
  const _PertanyaanList({required this.pertanyaanList});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: pertanyaanList.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) =>
          _PertanyaanCard(pertanyaan: pertanyaanList[index]),
    );
  }
}

class _PertanyaanCard extends StatelessWidget {
  final _PertanyaanData pertanyaan;
  const _PertanyaanCard({required this.pertanyaan});

  Color get _mapelColor {
    switch (pertanyaan.mapel) {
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

  Color get _mapelBgColor {
    switch (pertanyaan.mapel) {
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
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: AppColors.cardBlue,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  pertanyaan.avatar,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pertanyaan.nama,
                      style: AppTextStyles.sectionTitle.copyWith(fontSize: 13),
                    ),
                    Text(
                      pertanyaan.waktu,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.textHint,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: _mapelBgColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  pertanyaan.mapel,
                  style: AppTextStyles.labelSmall.copyWith(color: _mapelColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            pertanyaan.pertanyaan,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textPrimary,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(
                Icons.chat_bubble_outline_rounded,
                size: 14,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 4),
              Text(
                '${pertanyaan.jumlahJawaban} jawaban',
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {},
                child: Text(
                  'Lihat Jawaban',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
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

class _EmptyPertanyaan extends StatelessWidget {
  const _EmptyPertanyaan();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: const BoxDecoration(
              color: AppColors.cardBlue,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.help_outline_rounded,
              size: 48,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 20),
          const Text('Belum ada pertanyaan', style: AppTextStyles.heading2),
          const SizedBox(height: 8),
          const Text(
            'Ajukan pertanyaan pertamamu\ndan dapatkan jawaban dari komunitas!',
            style: AppTextStyles.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _TambahPertanyaanSheet extends StatefulWidget {
  const _TambahPertanyaanSheet();
  @override
  State<_TambahPertanyaanSheet> createState() => _TambahPertanyaanSheetState();
}

class _TambahPertanyaanSheetState extends State<_TambahPertanyaanSheet> {
  final _ctrl = TextEditingController();
  String _selectedMapel = 'Fisika';
  static const _mapelOptions = [
    'Fisika',
    'Kimia',
    'Biologi',
    'Matematika',
    'Sejarah',
    'B. Inggris',
  ];

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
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
          const Text('Ajukan Pertanyaan', style: AppTextStyles.heading2),
          const SizedBox(height: 16),
          const Text('Mata Pelajaran', style: AppTextStyles.sectionTitle),
          const SizedBox(height: 8),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _mapelOptions.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final m = _mapelOptions[index];
                final isSelected = _selectedMapel == m;
                return GestureDetector(
                  onTap: () => setState(() => _selectedMapel = m),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.background,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      m,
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
          const SizedBox(height: 16),
          const Text('Pertanyaan', style: AppTextStyles.sectionTitle),
          const SizedBox(height: 8),
          TextField(
            controller: _ctrl,
            maxLines: 4,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textPrimary,
            ),
            decoration: InputDecoration(
              hintText: 'Tulis pertanyaanmu di sini...',
              hintStyle: AppTextStyles.bodyMedium,
              filled: true,
              fillColor: AppColors.background,
              contentPadding: const EdgeInsets.all(14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 16),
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
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Pertanyaan berhasil dikirim!'),
                    backgroundColor: AppColors.green,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
              },
              child: const Text(
                'Kirim Pertanyaan',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PertanyaanData {
  final String id, nama, avatar, pertanyaan, mapel, waktu;
  final int jumlahJawaban;
  final bool isMine;
  const _PertanyaanData({
    required this.id,
    required this.nama,
    required this.avatar,
    required this.pertanyaan,
    required this.mapel,
    required this.jumlahJawaban,
    required this.waktu,
    required this.isMine,
  });
}
