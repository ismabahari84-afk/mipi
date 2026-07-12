import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class BookmarkScreen extends StatefulWidget {
  const BookmarkScreen({super.key});
  @override
  State<BookmarkScreen> createState() => _BookmarkScreenState();
}

class _BookmarkScreenState extends State<BookmarkScreen> {
  final List<_BookmarkData> _bookmarks = [
    _BookmarkData(
      id: '1',
      judul: 'Hukum Newton dan Penerapannya',
      mapel: 'Fisika',
      mapelColor: AppColors.cardPink,
      mapelTextColor: AppColors.pink,
      tanggal: '12 Jan 2025',
    ),
    _BookmarkData(
      id: '2',
      judul: 'Stoikiometri: Konsep Mol dan Perhitungan Kimia',
      mapel: 'Kimia',
      mapelColor: AppColors.cardOrange,
      mapelTextColor: AppColors.gold,
      tanggal: '10 Jan 2025',
    ),
    _BookmarkData(
      id: '3',
      judul: 'Sistem Peredaran Darah Manusia',
      mapel: 'Biologi',
      mapelColor: AppColors.cardGreen,
      mapelTextColor: AppColors.green,
      tanggal: '8 Jan 2025',
    ),
  ];

  void _hapusBookmark(String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Hapus Bookmark?', style: AppTextStyles.heading2),
        content: const Text(
          'Bookmark ini akan dihapus dari daftar kamu.',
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
              setState(() => _bookmarks.removeWhere((b) => b.id == id));
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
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
        title: const Text('Bookmark Saya', style: AppTextStyles.heading2),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.shadow),
        ),
      ),
      body: _bookmarks.isEmpty
          ? const _EmptyBookmark()
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _bookmarks.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final b = _bookmarks[index];
                return Dismissible(
                  key: Key(b.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    decoration: BoxDecoration(
                      color: AppColors.pink.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.delete_outline_rounded,
                      color: AppColors.pink,
                      size: 24,
                    ),
                  ),
                  confirmDismiss: (_) async {
                    bool confirmed = false;
                    await showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        title: const Text(
                          'Hapus Bookmark?',
                          style: AppTextStyles.heading2,
                        ),
                        content: const Text(
                          'Bookmark ini akan dihapus.',
                          style: AppTextStyles.bodyMedium,
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              confirmed = false;
                              Navigator.pop(context);
                            },
                            child: const Text('Batal'),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.pink,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {
                              confirmed = true;
                              Navigator.pop(context);
                            },
                            child: const Text(
                              'Hapus',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    );
                    return confirmed;
                  },
                  onDismissed: (_) =>
                      setState(() => _bookmarks.removeAt(index)),
                  child: _BookmarkCard(
                    bookmark: b,
                    onHapus: () => _hapusBookmark(b.id),
                  ),
                );
              },
            ),
    );
  }
}

class _BookmarkCard extends StatelessWidget {
  final _BookmarkData bookmark;
  final VoidCallback onHapus;
  const _BookmarkCard({required this.bookmark, required this.onHapus});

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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: bookmark.mapelColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.bookmark_rounded,
              color: AppColors.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  bookmark.judul,
                  style: AppTextStyles.sectionTitle.copyWith(fontSize: 14),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: bookmark.mapelColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        bookmark.mapel,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: bookmark.mapelTextColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 12,
                      color: AppColors.textHint,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      bookmark.tanggal,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.textHint,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onHapus,
            child: const Padding(
              padding: EdgeInsets.only(left: 8),
              child: Icon(
                Icons.delete_outline_rounded,
                color: AppColors.textHint,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyBookmark extends StatelessWidget {
  const _EmptyBookmark();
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
              Icons.bookmark_border_rounded,
              size: 48,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 20),
          const Text('Belum ada bookmark', style: AppTextStyles.heading2),
          const SizedBox(height: 8),
          const Text(
            'Simpan materi atau soal favoritmu\nagar mudah ditemukan kembali.',
            style: AppTextStyles.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _BookmarkData {
  final String id, judul, mapel, tanggal;
  final Color mapelColor, mapelTextColor;
  const _BookmarkData({
    required this.id,
    required this.judul,
    required this.mapel,
    required this.mapelColor,
    required this.mapelTextColor,
    required this.tanggal,
  });
}
