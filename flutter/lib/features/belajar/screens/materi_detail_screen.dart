import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class MateriDetailScreen extends StatefulWidget {
  final String namaMapel;
  final String iconPath;
  final Color bgColor;

  const MateriDetailScreen({
    super.key,
    required this.namaMapel,
    required this.iconPath,
    required this.bgColor,
  });

  @override
  State<MateriDetailScreen> createState() => _MateriDetailScreenState();
}

class _MateriDetailScreenState extends State<MateriDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Set<int> _expandedBab = {};

  List<_BabData> get _babList => [
    _BabData(
      nomor: 1,
      judul: 'Pengantar ${widget.namaMapel}',
      deskripsi: 'Konsep dasar dan sejarah perkembangan ${widget.namaMapel}.',
      isi:
          'Bab ini membahas konsep-konsep fundamental dalam ${widget.namaMapel} yang menjadi dasar untuk memahami materi selanjutnya.',
    ),
    _BabData(
      nomor: 2,
      judul: 'Konsep Dasar dan Teori',
      deskripsi: 'Teori-teori utama yang menjadi fondasi ${widget.namaMapel}.',
      isi:
          'Pada bab ini kita akan mempelajari teori-teori utama yang menjadi fondasi ${widget.namaMapel}. Setiap teori dijelaskan dengan contoh konkret.',
    ),
    _BabData(
      nomor: 3,
      judul: 'Rumus dan Perhitungan',
      deskripsi: 'Kumpulan rumus penting beserta cara penggunaannya.',
      isi:
          'Bab ini berisi kumpulan rumus-rumus penting dalam ${widget.namaMapel} beserta cara penggunaannya. Dilengkapi dengan contoh soal dan pembahasan.',
    ),
    _BabData(
      nomor: 4,
      judul: 'Aplikasi dan Penerapan',
      deskripsi: 'Penerapan ${widget.namaMapel} dalam kehidupan nyata.',
      isi:
          'Pelajari bagaimana ${widget.namaMapel} diterapkan dalam kehidupan sehari-hari dan industri.',
    ),
    _BabData(
      nomor: 5,
      judul: 'Soal-Soal UTBK & Ujian',
      deskripsi: 'Kumpulan soal ujian nasional dan UTBK beserta pembahasannya.',
      isi:
          'Bab terakhir berisi kumpulan soal-soal dari ujian nasional dan UTBK tahun-tahun sebelumnya dengan pembahasan lengkap.',
    ),
  ];

  List<_LatihanData> get _latihanList => [
    _LatihanData(
      judul: 'Latihan Bab 1 - Pengantar',
      jumlahSoal: 10,
      durasi: '15 menit',
      tingkat: 'Mudah',
    ),
    _LatihanData(
      judul: 'Latihan Bab 2 - Konsep Dasar',
      jumlahSoal: 15,
      durasi: '20 menit',
      tingkat: 'Sedang',
    ),
    _LatihanData(
      judul: 'Latihan Bab 3 - Rumus',
      jumlahSoal: 20,
      durasi: '30 menit',
      tingkat: 'Sedang',
    ),
    _LatihanData(
      judul: 'Latihan Bab 4 - Aplikasi',
      jumlahSoal: 15,
      durasi: '25 menit',
      tingkat: 'Sulit',
    ),
    _LatihanData(
      judul: 'Simulasi UTBK',
      jumlahSoal: 30,
      durasi: '45 menit',
      tingkat: 'Sulit',
    ),
  ];

  List<_VideoData> get _videoList => [
    _VideoData(
      judul: 'Pengantar ${widget.namaMapel} untuk Pemula',
      durasi: '12:34',
      views: '45.2k',
    ),
    _VideoData(
      judul: 'Konsep Dasar ${widget.namaMapel} - Part 1',
      durasi: '18:20',
      views: '38.7k',
    ),
    _VideoData(
      judul: 'Konsep Dasar ${widget.namaMapel} - Part 2',
      durasi: '15:45',
      views: '32.1k',
    ),
    _VideoData(
      judul: 'Rumus-Rumus Penting ${widget.namaMapel}',
      durasi: '22:10',
      views: '61.4k',
    ),
    _VideoData(
      judul: 'Pembahasan Soal UTBK ${widget.namaMapel}',
      durasi: '35:00',
      views: '89.3k',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: const BackButton(color: AppColors.textPrimary),
        title: Text(widget.namaMapel, style: AppTextStyles.heading2),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primary,
          labelStyle: AppTextStyles.sectionTitle,
          tabs: const [
            Tab(text: 'Materi'),
            Tab(text: 'Latihan'),
            Tab(text: 'Video'),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: widget.bgColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Image.asset(
                  widget.iconPath,
                  width: 60,
                  height: 60,
                  errorBuilder: (_, __, ___) => Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.book_rounded,
                      size: 32,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.namaMapel,
                        style: AppTextStyles.heading2.copyWith(fontSize: 18),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_babList.length} Bab · ${_latihanList.length} Latihan · ${_videoList.length} Video',
                        style: AppTextStyles.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Tab Materi
                ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  itemCount: _babList.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final bab = _babList[index];
                    final isExpanded = _expandedBab.contains(bab.nomor);
                    return GestureDetector(
                      onTap: () => setState(() {
                        if (isExpanded)
                          _expandedBab.remove(bab.nomor);
                        else
                          _expandedBab.add(bab.nomor);
                      }),
                      child: Container(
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
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Container(
                                    width: 36,
                                    height: 36,
                                    decoration: const BoxDecoration(
                                      color: AppColors.background,
                                      shape: BoxShape.circle,
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      '${bab.nomor}',
                                      style: AppTextStyles.sectionTitle
                                          .copyWith(color: AppColors.primary),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          bab.judul,
                                          style: AppTextStyles.sectionTitle,
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          bab.deskripsi,
                                          style: AppTextStyles.bodyMedium,
                                          maxLines: isExpanded ? null : 1,
                                          overflow: isExpanded
                                              ? null
                                              : TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(
                                    isExpanded
                                        ? Icons.keyboard_arrow_up_rounded
                                        : Icons.keyboard_arrow_down_rounded,
                                    color: AppColors.textSecondary,
                                    size: 22,
                                  ),
                                ],
                              ),
                            ),
                            if (isExpanded)
                              Container(
                                width: double.infinity,
                                margin: const EdgeInsets.fromLTRB(
                                  16,
                                  0,
                                  16,
                                  16,
                                ),
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: AppColors.background,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  bab.isi,
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.textPrimary,
                                    height: 1.6,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                // Tab Latihan
                ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  itemCount: _latihanList.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final l = _latihanList[index];
                    Color tingkatColor;
                    switch (l.tingkat) {
                      case 'Mudah':
                        tingkatColor = AppColors.green;
                        break;
                      case 'Sulit':
                        tingkatColor = AppColors.pink;
                        break;
                      default:
                        tingkatColor = AppColors.gold;
                    }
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
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: tingkatColor.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.quiz_outlined,
                              color: tingkatColor,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l.judul,
                                  style: AppTextStyles.sectionTitle.copyWith(
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Text(
                                      '${l.jumlahSoal} soal',
                                      style: AppTextStyles.labelSmall.copyWith(
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                    const Text(
                                      ' · ',
                                      style: AppTextStyles.bodyMedium,
                                    ),
                                    Text(
                                      l.durasi,
                                      style: AppTextStyles.labelSmall.copyWith(
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: tingkatColor.withValues(
                                          alpha: 0.1,
                                        ),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        l.tingkat,
                                        style: AppTextStyles.labelSmall
                                            .copyWith(color: tingkatColor),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            onPressed: () {},
                            child: const Text(
                              'Mulai',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                // Tab Video
                ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  itemCount: _videoList.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final v = _videoList[index];
                    return Container(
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
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                            child: Container(
                              height: 160,
                              width: double.infinity,
                              color: AppColors.cardBlue,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  const Icon(
                                    Icons.play_circle_fill_rounded,
                                    size: 56,
                                    color: AppColors.primary,
                                  ),
                                  Positioned(
                                    bottom: 8,
                                    right: 8,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(
                                          alpha: 0.6,
                                        ),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        v.durasi,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  v.judul,
                                  style: AppTextStyles.sectionTitle.copyWith(
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.visibility_outlined,
                                      size: 13,
                                      color: AppColors.textHint,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${v.views} ditonton',
                                      style: AppTextStyles.labelSmall.copyWith(
                                        color: AppColors.textHint,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BabData {
  final int nomor;
  final String judul, deskripsi, isi;
  const _BabData({
    required this.nomor,
    required this.judul,
    required this.deskripsi,
    required this.isi,
  });
}

class _LatihanData {
  final String judul, durasi, tingkat;
  final int jumlahSoal;
  const _LatihanData({
    required this.judul,
    required this.jumlahSoal,
    required this.durasi,
    required this.tingkat,
  });
}

class _VideoData {
  final String judul, durasi, views;
  const _VideoData({
    required this.judul,
    required this.durasi,
    required this.views,
  });
}
