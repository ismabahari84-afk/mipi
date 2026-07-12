import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../widgets/belajar_app_bar.dart';
import '../../../pages/english_screen.dart';
import '../../../pages/skill_page.dart';
import '../../../pages/challenge_screen.dart';

class BelajarScreen extends StatelessWidget {
  const BelajarScreen({super.key});

  // ── 6 Menu Fitur Utama ────────────────────────────────────
  static const _menuItems = [
    _MenuItem(
      label: 'Learning\nMaterial',
      emoji: '📖',
      bgColor: Color(0xFF4F7CFF),
      color: Colors.white,
      isHighlight: true,
    ),
    _MenuItem(
      label: 'Daily\nChallenge',
      emoji: '🔥',
      bgColor: Color(0xFFFFEDD5),
      color: Color(0xFFE65100),
    ),
    _MenuItem(
      label: 'Word of\nthe Day',
      emoji: '💡',
      bgColor: Color(0xFFFFF3CD),
      color: Color(0xFFF57F17),
    ),
    _MenuItem(
      label: 'AI English\nTutor',
      emoji: '🤖',
      bgColor: Color(0xFFEDE0FF),
      color: Color(0xFF7C4DFF),
    ),
    _MenuItem(
      label: 'Speaking\nPractice',
      emoji: '🎤',
      bgColor: Color(0xFFFFE0EC),
      color: Color(0xFFE91E8C),
    ),
    _MenuItem(
      label: 'Listening\nQuiz',
      emoji: '🎧',
      bgColor: Color(0xFFDCEEFF),
      color: Color(0xFF1565C0),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg(context),
      appBar: const BelajarAppBar(),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          const SizedBox(height: 20),

          // ── Daily Challenge banner ─────────────────────────
          _DailyChallengeBanner(),
          const SizedBox(height: 24),

          // ── Menu Fitur ─────────────────────────────────────
          _SectionHeader(title: 'Features', emoji: '✨'),
          const SizedBox(height: 14),
          _MenuGrid(items: _menuItems),
          const SizedBox(height: 28),

          // ── Word of the Day ────────────────────────────────
          _WordOfTheDay(),
          const SizedBox(height: 28),

          // ── AI Tutor banner ────────────────────────────────
          _AiTutorBanner(),
          const SizedBox(height: 28),

          // ── Continue Learning ──────────────────────────────
          _SectionHeader(title: 'Continue Learning', emoji: '▶️'),
          const SizedBox(height: 12),
          _ContinueLearningList(),
          const SizedBox(height: 28),

          // ── Leaderboard teaser ─────────────────────────────
          _LeaderboardTeaser(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// DATA CLASSES
// ═══════════════════════════════════════════════════════════════════════════

class _MenuItem {
  final String label, emoji;
  final Color bgColor, color;
  final bool isHighlight;
  const _MenuItem({
    required this.label,
    required this.emoji,
    required this.bgColor,
    required this.color,
    this.isHighlight = false,
  });
}

// ═══════════════════════════════════════════════════════════════════════════
// WIDGETS
// ═══════════════════════════════════════════════════════════════════════════

class _SectionHeader extends StatelessWidget {
  final String title, emoji;
  const _SectionHeader({required this.title, required this.emoji});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 8),
          Text(
            title,
            style: AppTextStyles.sectionTitle.copyWith(
              color: AppColors.txtPrimary(context),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Menu Grid ─────────────────────────────────────────────────────────────

class _MenuGrid extends StatelessWidget {
  final List<_MenuItem> items;
  const _MenuGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.95,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return GestureDetector(
            onTap: () => _onMenuTap(context, item),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: item.isHighlight
                    ? item.bgColor
                    : AppColors.surf(context),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: item.isHighlight
                        ? item.bgColor.withValues(alpha: 0.4)
                        : AppColors.shadowOf(context),
                    blurRadius: item.isHighlight ? 12 : 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: item.isHighlight
                          ? Colors.white.withValues(alpha: 0.2)
                          : item.bgColor,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        item.emoji,
                        style: const TextStyle(fontSize: 22),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: item.isHighlight ? Colors.white : item.color,
                      height: 1.3,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _onMenuTap(BuildContext context, _MenuItem item) {
    switch (item.label) {
      case 'Learning\nMaterial':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const EnglishScreen()),
        );
        break;
      case 'Daily\nChallenge':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ChallengeScreen()),
        );
        break;
      case 'Speaking\nPractice':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const SkillPage(
              title: 'Speaking',
              endpoint: 'speaking-materials',
              icon: Icons.record_voice_over_rounded,
              iconColor: Color(0xFFE91E8C),
              isSpeaking: true,
            ),
          ),
        );
        break;
      case 'Listening\nQuiz':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const SkillPage(
              title: 'Listening',
              endpoint: 'listening-materials',
              icon: Icons.headphones_rounded,
              iconColor: Color(0xFF1565C0),
            ),
          ),
        );
        break;
      default:
        break;
    }
  }
}

// ── Daily Challenge Banner ────────────────────────────────────────────────

class _DailyChallengeBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ChallengeScreen()),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF4F7CFF), Color(0xFF6AA8FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF4F7CFF).withValues(alpha: 0.3),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      '🔥 Daily Challenge',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Complete today\'s\nchallenge!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 0.4,
                      backgroundColor: Colors.white.withValues(alpha: 0.25),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFFFFD166),
                      ),
                      minHeight: 6,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '2 / 5 tasks done',
                    style: TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            const Text('🏆', style: TextStyle(fontSize: 52)),
          ],
        ),
      ),
    );
  }
}

// ── Word of the Day ───────────────────────────────────────────────────────

class _WordOfTheDay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surf(context),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowOf(context),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3CD),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text('💡', style: TextStyle(fontSize: 28)),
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
                      'Word of the Day',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.txtSecondary(context),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD4F5EC),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        '+10 XP',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF00897B),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Perseverance',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.txtPrimary(context),
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '/pəˌsɪvɪərəns/ • noun',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.txtSecondary(context),
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Continued effort despite difficulty',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.txtSecondary(context),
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

// ── AI Tutor Banner ───────────────────────────────────────────────────────

class _AiTutorBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF7C4DFF), Color(0xFFB388FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7C4DFF).withValues(alpha: 0.3),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const Text('🤖', style: TextStyle(fontSize: 44)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'AI English Tutor',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Chat & practice with AI anytime',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Start Chatting →',
                    style: TextStyle(
                      color: Color(0xFF7C4DFF),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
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

// ── Continue Learning ─────────────────────────────────────────────────────

class _ContinueLearningList extends StatelessWidget {
  static const _items = [
    _ContinueItem(
      emoji: '📚',
      title: 'Vocabulary - Unit 3',
      subtitle: 'Travel & Transportation',
      progress: 0.65,
      color: Color(0xFF7C4DFF),
      bgColor: Color(0xFFEDE0FF),
    ),
    _ContinueItem(
      emoji: '✏️',
      title: 'Grammar - Present Perfect',
      subtitle: 'Tense & Time expressions',
      progress: 0.3,
      color: Color(0xFF00897B),
      bgColor: Color(0xFFD4F5EC),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _items.map((item) => _ContinueCard(item: item)).toList(),
    );
  }
}

class _ContinueItem {
  final String emoji, title, subtitle;
  final double progress;
  final Color color, bgColor;
  const _ContinueItem({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.progress,
    required this.color,
    required this.bgColor,
  });
}

class _ContinueCard extends StatelessWidget {
  final _ContinueItem item;
  const _ContinueCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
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
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: item.bgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(item.emoji, style: const TextStyle(fontSize: 22)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.txtPrimary(context),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.subtitle,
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
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: item.bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.play_arrow_rounded, color: item.color, size: 18),
          ),
        ],
      ),
    );
  }
}

// ── Leaderboard Teaser ────────────────────────────────────────────────────

class _LeaderboardTeaser extends StatelessWidget {
  static const _top3 = [
    _LeaderEntry(name: 'Andi', xp: 1240, emoji: '🥇'),
    _LeaderEntry(name: 'Siti', xp: 1180, emoji: '🥈'),
    _LeaderEntry(name: 'Budi', xp: 1050, emoji: '🥉'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surf(context),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowOf(context),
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
              const Text('🏆', style: TextStyle(fontSize: 18)),
              const SizedBox(width: 8),
              Text(
                'Leaderboard',
                style: AppTextStyles.sectionTitle.copyWith(
                  color: AppColors.txtPrimary(context),
                ),
              ),
              const Spacer(),
              const Text(
                'See All',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ..._top3.map((e) => _LeaderRow(entry: e)),
        ],
      ),
    );
  }
}

class _LeaderEntry {
  final String name, emoji;
  final int xp;
  const _LeaderEntry({
    required this.name,
    required this.xp,
    required this.emoji,
  });
}

class _LeaderRow extends StatelessWidget {
  final _LeaderEntry entry;
  const _LeaderRow({required this.entry});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Text(entry.emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              entry.name,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.txtPrimary(context),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3CD),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${entry.xp} XP',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFFF57F17),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
