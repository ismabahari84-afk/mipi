import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class InfoKuliahScreen extends StatefulWidget {
  const InfoKuliahScreen({super.key});
  @override
  State<InfoKuliahScreen> createState() => _InfoKuliahScreenState();
}

class _InfoKuliahScreenState extends State<InfoKuliahScreen> {
  String _searchQuery = '';
  String _selectedFilter = 'Semua';
  static const _filters = ['Semua', 'Negeri', 'Swasta', 'Kedinasan'];

  static const _universitasList = [
    _UniversitasData(
      id: '1',
      nama: 'Universitas Indonesia',
      singkatan: 'UI',
      lokasi: 'Depok, Jawa Barat',
      akreditasi: 'A',
      jumlahProdi: 180,
      tipe: 'Negeri',
      deskripsi:
          'Universitas Indonesia adalah universitas riset terkemuka di Indonesia yang berlokasi di Depok dan Jakarta. UI memiliki 14 fakultas dengan berbagai program studi unggulan.',
      keunggulan: ['Riset Internasional', 'Kampus Hijau', 'Beasiswa Lengkap'],
    ),
    _UniversitasData(
      id: '2',
      nama: 'Institut Teknologi Bandung',
      singkatan: 'ITB',
      lokasi: 'Bandung, Jawa Barat',
      akreditasi: 'A',
      jumlahProdi: 120,
      tipe: 'Negeri',
      deskripsi:
          'ITB adalah perguruan tinggi teknik terkemuka di Indonesia. Dikenal dengan keunggulan di bidang sains, teknologi, dan seni.',
      keunggulan: ['Teknik Terbaik', 'Inovasi & Riset', 'Alumni Berprestasi'],
    ),
    _UniversitasData(
      id: '3',
      nama: 'Universitas Gadjah Mada',
      singkatan: 'UGM',
      lokasi: 'Yogyakarta',
      akreditasi: 'A',
      jumlahProdi: 270,
      tipe: 'Negeri',
      deskripsi:
          'UGM adalah universitas nasional pertama di Indonesia. Terkenal dengan program studi yang beragam dan kualitas pendidikan yang tinggi.',
      keunggulan: ['Universitas Tertua', 'Prodi Terlengkap', 'Kampus Budaya'],
    ),
    _UniversitasData(
      id: '4',
      nama: 'Institut Teknologi Sepuluh Nopember',
      singkatan: 'ITS',
      lokasi: 'Surabaya, Jawa Timur',
      akreditasi: 'A',
      jumlahProdi: 95,
      tipe: 'Negeri',
      deskripsi:
          'ITS adalah perguruan tinggi teknik terkemuka di Indonesia Timur. Unggul di bidang teknologi kelautan, informatika, dan teknik.',
      keunggulan: ['Teknologi Kelautan', 'Robotika', 'Smart Campus'],
    ),
    _UniversitasData(
      id: '5',
      nama: 'Universitas Padjadjaran',
      singkatan: 'UNPAD',
      lokasi: 'Bandung, Jawa Barat',
      akreditasi: 'A',
      jumlahProdi: 160,
      tipe: 'Negeri',
      deskripsi:
          'UNPAD adalah universitas negeri terkemuka di Jawa Barat. Dikenal dengan program kedokteran, hukum, dan ilmu sosial yang berkualitas.',
      keunggulan: ['Kedokteran Terbaik', 'Hukum Unggulan', 'Riset Sosial'],
    ),
    _UniversitasData(
      id: '6',
      nama: 'Universitas Bina Nusantara',
      singkatan: 'BINUS',
      lokasi: 'Jakarta',
      akreditasi: 'A',
      jumlahProdi: 85,
      tipe: 'Swasta',
      deskripsi:
          'BINUS adalah universitas swasta terkemuka di Indonesia yang fokus pada teknologi informasi dan bisnis.',
      keunggulan: ['IT Terdepan', 'Kerjasama Industri', 'Kampus Modern'],
    ),
    _UniversitasData(
      id: '7',
      nama: 'STAN - PKN STAN',
      singkatan: 'STAN',
      lokasi: 'Tangerang Selatan, Banten',
      akreditasi: 'A',
      jumlahProdi: 12,
      tipe: 'Kedinasan',
      deskripsi:
          'PKN STAN adalah perguruan tinggi kedinasan di bawah Kementerian Keuangan yang mencetak ahli keuangan negara.',
      keunggulan: ['Ikatan Dinas', 'Gratis Biaya', 'Langsung Kerja'],
    ),
  ];

  List<_UniversitasData> get _filtered => _universitasList.where((u) {
    final matchSearch =
        _searchQuery.isEmpty ||
        u.nama.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        u.singkatan.toLowerCase().contains(_searchQuery.toLowerCase());
    final matchFilter = _selectedFilter == 'Semua' || u.tipe == _selectedFilter;
    return matchSearch && matchFilter;
  }).toList();

  void _showDetail(_UniversitasData univ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _UniversitasDetailSheet(univ: univ),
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
        title: const Text('Info Kuliah', style: AppTextStyles.heading2),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.shadow),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v),
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: 'Cari universitas...',
                hintStyle: AppTextStyles.bodyMedium,
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: AppColors.textHint,
                  size: 20,
                ),
                filled: true,
                fillColor: AppColors.surface,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                suffixIcon: _searchQuery.isNotEmpty
                    ? GestureDetector(
                        onTap: () => setState(() => _searchQuery = ''),
                        child: const Icon(
                          Icons.close_rounded,
                          color: AppColors.textHint,
                          size: 18,
                        ),
                      )
                    : null,
              ),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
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
                      horizontal: 16,
                      vertical: 4,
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
          Expanded(
            child: _filtered.isEmpty
                ? const Center(
                    child: Text(
                      'Universitas tidak ditemukan',
                      style: AppTextStyles.bodyMedium,
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) => _UniversitasCard(
                      univ: _filtered[index],
                      onTap: () => _showDetail(_filtered[index]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _UniversitasCard extends StatelessWidget {
  final _UniversitasData univ;
  final VoidCallback onTap;
  const _UniversitasCard({required this.univ, required this.onTap});

  Color get _tipeColor {
    switch (univ.tipe) {
      case 'Negeri':
        return AppColors.primary;
      case 'Swasta':
        return AppColors.gold;
      case 'Kedinasan':
        return AppColors.green;
      default:
        return AppColors.textSecondary;
    }
  }

  Color get _tipeBgColor {
    switch (univ.tipe) {
      case 'Negeri':
        return AppColors.cardBlue;
      case 'Swasta':
        return AppColors.cardOrange;
      case 'Kedinasan':
        return AppColors.cardGreen;
      default:
        return AppColors.background;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: _tipeBgColor,
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: Text(
                univ.singkatan,
                style: TextStyle(
                  fontSize: univ.singkatan.length > 3 ? 10 : 13,
                  fontWeight: FontWeight.w700,
                  color: _tipeColor,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    univ.nama,
                    style: AppTextStyles.sectionTitle.copyWith(fontSize: 13),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 12,
                        color: AppColors.textHint,
                      ),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          univ.lokasi,
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.textHint,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _tipeBgColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          univ.tipe,
                          style: AppTextStyles.labelSmall.copyWith(
                            color: _tipeColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.gold.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Akreditasi ${univ.akreditasi}',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.gold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textHint,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

class _UniversitasDetailSheet extends StatelessWidget {
  final _UniversitasData univ;
  const _UniversitasDetailSheet({required this.univ});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.65,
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
            const SizedBox(height: 20),
            Text(univ.nama, style: AppTextStyles.heading2),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 13,
                  color: AppColors.textHint,
                ),
                const SizedBox(width: 2),
                Text(univ.lokasi, style: AppTextStyles.bodyMedium),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Tentang', style: AppTextStyles.sectionTitle),
            const SizedBox(height: 8),
            Text(univ.deskripsi, style: AppTextStyles.bodyMedium),
            const SizedBox(height: 16),
            const Text('Keunggulan', style: AppTextStyles.sectionTitle),
            const SizedBox(height: 8),
            ...univ.keunggulan.map(
              (k) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.green,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      k,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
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
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Tutup',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UniversitasData {
  final String id, nama, singkatan, lokasi, akreditasi, tipe, deskripsi;
  final int jumlahProdi;
  final List<String> keunggulan;
  const _UniversitasData({
    required this.id,
    required this.nama,
    required this.singkatan,
    required this.lokasi,
    required this.akreditasi,
    required this.jumlahProdi,
    required this.tipe,
    required this.deskripsi,
    required this.keunggulan,
  });
}
