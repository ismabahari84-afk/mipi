// lib/widgets/material_card.dart
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/material_model.dart';

class MaterialCard extends StatelessWidget {
  final MaterialModel material;
  final VoidCallback onTap;

  const MaterialCard({super.key, required this.material, required this.onTap});

  /// Ikon & warna berdasarkan kategori
  static _CardStyle _styleFor(String kategori) {
    switch (kategori.toLowerCase()) {
      case 'speaking':
        return _CardStyle(
          icon: Icons.record_voice_over_rounded,
          color: const Color(0xFFE91E8C),
          bgColor: const Color(0xFFFFE0EC),
        );
      case 'listening':
        return _CardStyle(
          icon: Icons.headphones_rounded,
          color: const Color(0xFF1565C0),
          bgColor: const Color(0xFFDCEEFF),
        );
      case 'reading':
        return _CardStyle(
          icon: Icons.menu_book_rounded,
          color: const Color(0xFF00838F),
          bgColor: const Color(0xFFD0F4F0),
        );
      case 'vocabulary':
        return _CardStyle(
          icon: Icons.abc_rounded,
          color: const Color(0xFF7C4DFF),
          bgColor: const Color(0xFFEDE0FF),
        );
      case 'grammar':
        return _CardStyle(
          icon: Icons.spellcheck_rounded,
          color: const Color(0xFF00897B),
          bgColor: const Color(0xFFD4F5EC),
        );
      case 'quiz':
        return _CardStyle(
          icon: Icons.quiz_rounded,
          color: const Color(0xFFE65100),
          bgColor: const Color(0xFFFFEDD5),
        );
      default:
        return _CardStyle(
          icon: Icons.play_lesson_rounded,
          color: AppColors.primary,
          bgColor: AppColors.cardBlue,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = _styleFor(material.kategori);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surf(context),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowOf(context),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // ── Icon ─────────────────────────────────────────
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: style.bgColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(style.icon, color: style.color, size: 22),
            ),
            const SizedBox(width: 14),

            // ── Judul & kategori ─────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    material.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.txtPrimary(context),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (material.kategori.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: style.bgColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        material.kategori,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: style.color,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // ── Arrow ────────────────────────────────────────
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 15,
              color: AppColors.txtSecondary(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardStyle {
  final IconData icon;
  final Color color;
  final Color bgColor;
  const _CardStyle({
    required this.icon,
    required this.color,
    required this.bgColor,
  });
}
