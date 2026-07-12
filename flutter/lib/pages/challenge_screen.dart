import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

/// Tab Challenge — Daily Challenge & Quiz
class ChallengeScreen extends StatelessWidget {
  const ChallengeScreen({super.key});

  static const _challenges = [
    _ChallengeItem(
      emoji: '🔥',
      title: 'Daily Vocabulary',
      desc: 'Learn 10 new words today',
      xp: 50,
      progress: 0.4,
      color: Color(0xFF7C4DFF),
      bgColor: Color(0xFFEDE0FF),
      isActive: true,
    ),
    _ChallengeItem(
      emoji: '🎧',
      title: 'Listening Sprint',
      desc: 'Complete 3 listening exercises',
      xp: 40,
      progress: 0.0,
      color: Color(0xFF1565C0),
      bgColor: Color(0xFFDCEEFF),
      isActive: true,
    ),
    _ChallengeItem(
      emoji: '✏️',
      title: 'Grammar Master',
      desc: 'Answer 15 grammar questions',
      xp: 60,
      progress: 0.0,
      color: Color(0xFF00897B),
      bgColor: Color(0xFFD4F5EC),
      isActive: false,
    ),
    _ChallengeItem(
      emoji: '🗣️',
      title: 'Speaking Practice',
      desc: 'Record yourself speaking for 2 min',
      xp: 80,
      progress: 0.0,
      color: Color(0xFFE91E8C),
      bgColor: Color(0xFFFFE0EC),
      isActive: false,
    ),
  ];

  static const _achievements = [
    _Achievement(
      emoji: '🏆',
      title: 'First Step',
      desc: 'Complete first lesson',
      unlocked: true,
    ),
    _Achievement(
      emoji: '🔥',
      title: '7-Day Streak',
      desc: 'Learn 7 days in a row',
      unlocked: true,
    ),
    _Achievement(
      emoji: '📚',
      title: 'Word Collector',
      desc: 'Learn 100 words',
      unlocked: false,
    ),
    _Achievement(
      emoji: '🎯',
      title: 'Perfect Score',
      desc: 'Get 100% on a quiz',
      unlocked: false,
    ),
    _Achievement(
      emoji: '🌟',
      title: 'Level 10',
      desc: 'Reach level 10',
      unlocked: false,
    ),
    _Achievement(
      emoji: '👑',
      title: 'Top Learner',
      desc: 'Rank #1 on leaderboard',
      unlocked: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg(context),
      body: CustomScrollView(
        slivers: [
          // ── Header ──────────────────────────────────────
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
                      const Text(
                        'Challenge',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Complete challenges to earn XP',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      const SizedBox(height: 16),
                      // Daily reset timer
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
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.timer_outlined,
                              color: Colors.white,
                              size: 16,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Resets in 08:42:15',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // ── Daily Challenges ─────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Text('🎯', style: TextStyle(fontSize: 18)),
                  const SizedBox(width: 8),
                  Text(
                    'Daily Challenges',
                    style: AppTextStyles.sectionTitle.copyWith(
                      color: AppColors.txtPrimary(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 12)),

          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _ChallengeCard(item: _challenges[index]),
              childCount: _challenges.length,
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 28)),

          // ── Achievements ─────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Text('🏅', style: TextStyle(fontSize: 18)),
                  const SizedBox(width: 8),
                  Text(
                    'Achievements',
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
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.85,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) =>
                    _AchievementCard(item: _achievements[index]),
                childCount: _achievements.length,
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

// ─── Data classes ─────────────────────────────────────────────────────────────

class _ChallengeItem {
  final String emoji, title, desc;
  final int xp;
  final double progress;
  final Color color, bgColor;
  final bool isActive;
  const _ChallengeItem({
    required this.emoji,
    required this.title,
    required this.desc,
    required this.xp,
    required this.progress,
    required this.color,
    required this.bgColor,
    required this.isActive,
  });
}

class _Achievement {
  final String emoji, title, desc;
  final bool unlocked;
  const _Achievement({
    required this.emoji,
    required this.title,
    required this.desc,
    required this.unlocked,
  });
}

// ─── Widgets ─────────────────────────────────────────────────────────────────

class _ChallengeCard extends StatelessWidget {
  final _ChallengeItem item;
  const _ChallengeCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surf(context),
        borderRadius: BorderRadius.circular(18),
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
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: item.bgColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(item.emoji, style: const TextStyle(fontSize: 24)),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      item.title,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.txtPrimary(context),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: item.bgColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '+${item.xp} XP',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: item.color,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  item.desc,
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.txtSecondary(context),
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: item.progress,
                    backgroundColor: item.bgColor,
                    valueColor: AlwaysStoppedAnimation<Color>(item.color),
                    minHeight: 5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Icon(
            item.isActive
                ? Icons.play_arrow_rounded
                : Icons.lock_outline_rounded,
            color: item.isActive ? item.color : AppColors.textHint,
            size: 22,
          ),
        ],
      ),
    );
  }
}

class _AchievementCard extends StatelessWidget {
  final _Achievement item;
  const _AchievementCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: item.unlocked ? AppColors.surf(context) : AppColors.bg(context),
        borderRadius: BorderRadius.circular(16),
        border: item.unlocked
            ? Border.all(
                color: const Color(0xFFFFD166).withValues(alpha: 0.5),
                width: 1.5,
              )
            : null,
        boxShadow: item.unlocked
            ? [
                BoxShadow(
                  color: AppColors.shadowOf(context),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ColorFiltered(
            colorFilter: item.unlocked
                ? const ColorFilter.mode(Colors.transparent, BlendMode.multiply)
                : const ColorFilter.mode(Colors.grey, BlendMode.saturation),
            child: Text(item.emoji, style: const TextStyle(fontSize: 28)),
          ),
          const SizedBox(height: 6),
          Text(
            item.title,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: item.unlocked
                  ? AppColors.txtPrimary(context)
                  : AppColors.textHint,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
