import 'package:flutter/material.dart';
import '../../../core/theme/app_text_styles.dart';

class EkstrakurikulerData {
  final String emoji;
  final String title;
  final String category;
  final String duration;
  final Color bgColor;
  final Color accentColor;

  const EkstrakurikulerData({
    required this.emoji,
    required this.title,
    required this.category,
    required this.duration,
    required this.bgColor,
    required this.accentColor,
  });
}

const _ekstraList = [
  EkstrakurikulerData(
    emoji: '🎨',
    title: 'Photoshop untuk Pemula',
    category: 'Desain Grafis',
    duration: '12 Sesi',
    bgColor: Color(0xFFFFE0EC),
    accentColor: Color(0xFFE91E8C),
  ),
  EkstrakurikulerData(
    emoji: '💻',
    title: 'Programming Tanpa Coding',
    category: 'Teknologi',
    duration: '10 Sesi',
    bgColor: Color(0xFFDCEEFF),
    accentColor: Color(0xFF1565C0),
  ),
  EkstrakurikulerData(
    emoji: '📸',
    title: 'Fotografi Dasar',
    category: 'Seni & Kreativitas',
    duration: '8 Sesi',
    bgColor: Color(0xFFFFF3CD),
    accentColor: Color(0xFFF57F17),
  ),
  EkstrakurikulerData(
    emoji: '🎤',
    title: 'Public Speaking',
    category: 'Komunikasi',
    duration: '6 Sesi',
    bgColor: Color(0xFFDCF5E4),
    accentColor: Color(0xFF2E7D32),
  ),
];

class EkstrakurikulerSection extends StatelessWidget {
  const EkstrakurikulerSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              const Text('Ekstrakurikuler', style: AppTextStyles.sectionTitle),
              const SizedBox(width: 6),
              const Text('🎯', style: TextStyle(fontSize: 14)),
              const Spacer(),
              Text(
                'Lihat Semua',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF3A56E8),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 160,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _ekstraList.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (_, i) => _EkstraCard(data: _ekstraList[i]),
          ),
        ),
      ],
    );
  }
}

class _EkstraCard extends StatelessWidget {
  final EkstrakurikulerData data;
  const _EkstraCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: data.bgColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: data.accentColor.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Emoji icon dalam lingkaran putih
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(data.emoji, style: const TextStyle(fontSize: 20)),
            ),
          ),
          const SizedBox(height: 10),
          // Judul
          Text(
            data.title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: data.accentColor,
              height: 1.3,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          // Category + durasi
          Row(
            children: [
              Expanded(
                child: Text(
                  data.category,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF6B7280),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  data.duration,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: data.accentColor,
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
