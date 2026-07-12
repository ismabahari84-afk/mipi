// lib/pages/package_detail_page.dart
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../models/material_model.dart';
import '../models/package_model.dart';
import '../services/package_service.dart';
import '../widgets/material_card.dart';
import 'material_detail_page.dart';

/// Halaman detail sebuah package — menampilkan info paket + daftar materi.
class PackageDetailPage extends StatefulWidget {
  final int packageId;

  const PackageDetailPage({super.key, required this.packageId});

  @override
  State<PackageDetailPage> createState() => _PackageDetailPageState();
}

class _PackageDetailPageState extends State<PackageDetailPage> {
  late Future<PackageModel> _future;

  @override
  void initState() {
    super.initState();
    _future = PackageService.getById(widget.packageId);
  }

  void _refresh() {
    setState(() {
      _future = PackageService.getById(widget.packageId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg(context),
      body: FutureBuilder<PackageModel>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (snap.hasError) {
            return _buildError(snap.error.toString());
          }

          final pkg = snap.data!;
          final materials = PackageService.parseMaterials(pkg);
          return _buildContent(pkg, materials);
        },
      ),
    );
  }

  Widget _buildError(String message) {
    return Scaffold(
      backgroundColor: AppColors.bg(context),
      appBar: AppBar(
        backgroundColor: AppColors.surf(context),
        leading: BackButton(color: AppColors.txtPrimary(context)),
        title: Text(
          'Detail Paket',
          style: AppTextStyles.heading2.copyWith(
            color: AppColors.txtPrimary(context),
          ),
        ),
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.wifi_off_rounded,
                size: 64,
                color: AppColors.textHint,
              ),
              const SizedBox(height: 16),
              Text(
                'Gagal memuat data',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.txtPrimary(context),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textHint,
                  height: 1.5,
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _refresh,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Coba Lagi'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(PackageModel pkg, List<MaterialModel> materials) {
    return CustomScrollView(
      slivers: [
        // ── Header ──────────────────────────────────────────
        SliverToBoxAdapter(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: _gradientFor(pkg.kategori),
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Back button
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.arrow_back_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Badge kategori
                    if (pkg.kategori != null && pkg.kategori!.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          pkg.kategori!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    const SizedBox(height: 10),

                    // Nama package
                    Text(
                      pkg.displayName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // Deskripsi
                    if (pkg.description.isNotEmpty)
                      Text(
                        pkg.description,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.5,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    const SizedBox(height: 16),

                    // Stats row
                    Row(
                      children: [
                        _StatChip(
                          icon: Icons.play_lesson_rounded,
                          label: '${materials.length} Materi',
                        ),
                        const SizedBox(width: 8),
                        _StatChip(
                          icon: Icons.sell_rounded,
                          label: pkg.formattedPrice,
                        ),
                        if (pkg.hasQuiz) ...[
                          const SizedBox(width: 8),
                          _StatChip(
                            icon: Icons.quiz_rounded,
                            label: 'Ada Quiz',
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 20)),

        // ── Section judul daftar materi ──────────────────────
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Text('📚', style: TextStyle(fontSize: 18)),
                const SizedBox(width: 8),
                Text(
                  'Daftar Materi',
                  style: AppTextStyles.sectionTitle.copyWith(
                    color: AppColors.txtPrimary(context),
                  ),
                ),
                const Spacer(),
                Text(
                  '${materials.length} item',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.txtSecondary(context),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 12)),

        // ── Daftar materi atau empty state ───────────────────
        if (materials.isEmpty)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.inbox_rounded,
                      size: 52,
                      color: AppColors.textHint,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Belum ada materi.',
                      style: TextStyle(fontSize: 14, color: AppColors.textHint),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final mat = materials[index];
                return MaterialCard(
                  material: mat,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MaterialDetailPage(material: mat),
                    ),
                  ),
                );
              }, childCount: materials.length),
            ),
          ),

        // ── Tombol Quiz (jika ada) ───────────────────────────
        if (pkg.hasQuiz)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Quiz "${pkg.displayName}" segera hadir!',
                        ),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.quiz_rounded, size: 20),
                  label: const Text(
                    'Mulai Quiz',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ),
          )
        else
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }

  List<Color> _gradientFor(String? kategori) {
    switch ((kategori ?? '').toLowerCase()) {
      case 'speaking':
        return [const Color(0xFFE91E8C), const Color(0xFFFF6B9D)];
      case 'listening':
        return [const Color(0xFF1565C0), const Color(0xFF1E88E5)];
      case 'reading':
        return [const Color(0xFF00838F), const Color(0xFF00ACC1)];
      case 'vocabulary':
        return [const Color(0xFF7C4DFF), const Color(0xFFB388FF)];
      case 'grammar':
        return [const Color(0xFF00897B), const Color(0xFF26A69A)];
      case 'quiz':
        return [const Color(0xFFE65100), const Color(0xFFFF8C42)];
      default:
        return [AppColors.primary, AppColors.primaryLight];
    }
  }
}

// ─── Chip statistik di header ─────────────────────────────────────────────────

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _StatChip({required this.icon, required this.label});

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
          Icon(icon, color: Colors.white, size: 13),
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
