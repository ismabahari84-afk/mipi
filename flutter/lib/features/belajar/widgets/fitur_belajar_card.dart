import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../models/belajar_model.dart';

class FiturBelajarCard extends StatelessWidget {
  final FiturBelajarItem item;
  final VoidCallback? onTap;

  const FiturBelajarCard({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.pushNamed(context, item.route),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: item.bgColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: item.bgColor.withValues(alpha: 0.55),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(14),
                child: Image.asset(item.iconPath, fit: BoxFit.contain),
              ),
              if (item.isNew)
                Positioned(
                  top: -6,
                  left: -4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('Baru', style: AppTextStyles.badge),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 9),
          Text(
            item.label,
            style: AppTextStyles.labelSmall,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class FiturBelajarSection extends StatelessWidget {
  final List<FiturBelajarItem> items;
  final VoidCallback? onHelp;

  const FiturBelajarSection({super.key, required this.items, this.onHelp});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('Fitur Belajar', style: AppTextStyles.sectionTitle),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: onHelp,
                child: const Icon(
                  Icons.help_outline_rounded,
                  size: 16,
                  color: AppColors.textHint,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Horizontal row — 4 kartu sejajar dengan jarak merata
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: items
                .map(
                  (item) => FiturBelajarCard(
                    item: item,
                    onTap: () => Navigator.pushNamed(context, item.route),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
