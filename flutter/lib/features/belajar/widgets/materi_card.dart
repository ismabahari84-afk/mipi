import 'package:flutter/material.dart';
import '../../../core/theme/app_text_styles.dart';
import '../models/belajar_model.dart';

class MateriCard extends StatelessWidget {
  final MateriItem item;
  final VoidCallback? onTap;

  const MateriCard({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.pushNamed(context, item.route),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            height: 60,
            decoration: BoxDecoration(
              color: item.bgColor,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: item.bgColor.withValues(alpha: 0.5),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            padding: const EdgeInsets.all(11),
            child: Image.asset(item.iconPath, fit: BoxFit.contain),
          ),
          const SizedBox(height: 6),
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

class MateriGrid extends StatelessWidget {
  final List<MateriItem> items;

  const MateriGrid({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 14,
        crossAxisSpacing: 10,
        childAspectRatio: 0.65,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) => MateriCard(item: items[i]),
    );
  }
}
