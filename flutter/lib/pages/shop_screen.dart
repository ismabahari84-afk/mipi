import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  static const _items = [
    _ShopItem(
      emoji: '🔥',
      title: 'Streak Freeze',
      desc: 'Protect your streak for 1 day',
      price: 200,
      bgColor: Color(0xFFFFEDD5),
      color: Color(0xFFE65100),
    ),
    _ShopItem(
      emoji: '⚡',
      title: 'XP Boost',
      desc: 'Double XP for 1 hour',
      price: 300,
      bgColor: Color(0xFFFFF3CD),
      color: Color(0xFFF57F17),
    ),
    _ShopItem(
      emoji: '💎',
      title: 'Premium Week',
      desc: 'Unlock all premium content',
      price: 500,
      bgColor: Color(0xFFEDE0FF),
      color: Color(0xFF7C4DFF),
    ),
    _ShopItem(
      emoji: '🎯',
      title: 'Extra Lives',
      desc: 'Get 5 extra hearts',
      price: 150,
      bgColor: Color(0xFFFFE0EC),
      color: Color(0xFFE91E8C),
    ),
    _ShopItem(
      emoji: '🌟',
      title: 'Avatar Frame',
      desc: 'Exclusive golden frame',
      price: 400,
      bgColor: Color(0xFFFFF3CD),
      color: Color(0xFFF57F17),
    ),
    _ShopItem(
      emoji: '🎵',
      title: 'Sound Pack',
      desc: 'Fun learning sound effects',
      price: 100,
      bgColor: Color(0xFFD4F5EC),
      color: Color(0xFF00897B),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg(context),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4F7CFF), Color(0xFF6AA8FF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'Shop',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.monetization_on_rounded,
                                  color: Color(0xFFFFD166),
                                  size: 16,
                                ),
                                SizedBox(width: 5),
                                Text(
                                  '1,300',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Spend coins to boost your learning',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Text('⭐', style: TextStyle(fontSize: 18)),
                  const SizedBox(width: 8),
                  Text(
                    'Featured Items',
                    style: AppTextStyles.sectionTitle.copyWith(
                      color: AppColors.txtPrimary(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 12)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.0,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => _ShopCard(item: _items[index]),
                childCount: _items.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

class _ShopItem {
  final String emoji, title, desc;
  final int price;
  final Color bgColor, color;
  const _ShopItem({
    required this.emoji,
    required this.title,
    required this.desc,
    required this.price,
    required this.bgColor,
    required this.color,
  });
}

class _ShopCard extends StatelessWidget {
  final _ShopItem item;
  const _ShopCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surf(context),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowOf(context),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: item.bgColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(item.emoji, style: const TextStyle(fontSize: 24)),
            ),
          ),
          const Spacer(),
          Text(
            item.title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.txtPrimary(context),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            item.desc,
            style: TextStyle(
              fontSize: 10,
              color: AppColors.txtSecondary(context),
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: item.bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.monetization_on_rounded,
                  color: Color(0xFFFFD166),
                  size: 14,
                ),
                const SizedBox(width: 4),
                Text(
                  '${item.price}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: item.color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
