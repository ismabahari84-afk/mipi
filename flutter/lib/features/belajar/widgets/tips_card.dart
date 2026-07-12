import 'package:flutter/material.dart';
import '../../../core/theme/app_text_styles.dart';

class TipsData {
  final String emoji;
  final String title;
  final String body;
  final Color bgColor;
  final Color accentColor;

  const TipsData({
    required this.emoji,
    required this.title,
    required this.body,
    required this.bgColor,
    required this.accentColor,
  });
}

const _tipsList = [
  TipsData(
    emoji: '🧠',
    title: 'Teknik Pomodoro',
    body:
        'Belajar 25 menit, istirahat 5 menit. Ulangi 4 kali lalu istirahat panjang. Terbukti meningkatkan fokus!',
    bgColor: Color(0xFFEDE0FF),
    accentColor: Color(0xFF7C4DFF),
  ),
  TipsData(
    emoji: '🌟',
    title: 'Tetap Semangat!',
    body:
        'Setiap langkah kecil yang kamu ambil hari ini adalah investasi besar untuk masa depanmu.',
    bgColor: Color(0xFFFFF3CD),
    accentColor: Color(0xFFF5A623),
  ),
  TipsData(
    emoji: '📖',
    title: 'Active Recall',
    body:
        'Setelah membaca, tutup buku dan coba ingat kembali apa yang baru kamu pelajari. Lebih efektif dari membaca ulang!',
    bgColor: Color(0xFFDCF5E4),
    accentColor: Color(0xFF2E7D32),
  ),
];

class TipsSection extends StatelessWidget {
  const TipsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: const [
              Text('Tips & Motivasi', style: AppTextStyles.sectionTitle),
              SizedBox(width: 6),
              Text('✨', style: TextStyle(fontSize: 14)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 170,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _tipsList.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (_, i) => _TipsCard(data: _tipsList[i]),
          ),
        ),
      ],
    );
  }
}

class _TipsCard extends StatelessWidget {
  final TipsData data;
  const _TipsCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      decoration: BoxDecoration(
        color: data.bgColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: data.accentColor.withValues(alpha: 0.12),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(data.emoji, style: const TextStyle(fontSize: 22)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  data.title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: data.accentColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            data.body,
            style: const TextStyle(
              fontSize: 11.5,
              color: Color(0xFF4A4A6A),
              height: 1.45,
            ),
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
