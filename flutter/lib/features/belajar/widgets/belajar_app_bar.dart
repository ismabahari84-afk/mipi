import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../core/theme/theme_provider.dart';

class BelajarAppBar extends StatelessWidget implements PreferredSizeWidget {
  final int xp;
  final int coins;
  final int streak;
  final int level;

  const BelajarAppBar({
    super.key,
    this.xp = 240,
    this.coins = 1300,
    this.streak = 7,
    this.level = 5,
  });

  @override
  Size get preferredSize => const Size.fromHeight(260);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4F7CFF), Color(0xFF6AA8FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Dekor lingkaran
          Positioned(
            top: -60,
            right: -40,
            child: _Circle(200, Colors.white.withValues(alpha: 0.05)),
          ),
          Positioned(
            bottom: 10,
            left: -50,
            child: _Circle(160, Colors.white.withValues(alpha: 0.04)),
          ),
          Positioned(
            top: 20,
            right: 90,
            child: _Circle(80, Colors.white.withValues(alpha: 0.04)),
          ),

          // Wave bawah
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: ClipPath(
              clipper: _WaveClipper(),
              child: Container(
                height: 36,
                color: Theme.of(context).scaffoldBackgroundColor,
              ),
            ),
          ),

          // Konten
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 48),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Baris 1: theme toggle + notif ──────────
                  Row(
                    children: [
                      const Spacer(),
                      _ThemeToggleBtn(),
                      const SizedBox(width: 8),
                      _GlassIconBtn(icon: Icons.notifications_none_rounded),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // ── Baris 2: avatar + sapaan ───────────────
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Avatar dengan ring + level badge
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.85),
                                width: 2.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.15),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const CircleAvatar(
                              radius: 30,
                              backgroundImage: AssetImage('assets/profil.png'),
                              backgroundColor: Colors.white24,
                            ),
                          ),
                          // Level badge
                          Positioned(
                            bottom: -2,
                            right: -2,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFD166),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Colors.white,
                                  width: 1.5,
                                ),
                              ),
                              child: Text(
                                'Lv$level',
                                style: const TextStyle(
                                  color: Color(0xFF1A1D3B),
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Hello, Learner! 👋',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 5),
                          _LevelBadge(),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // ── Baris 3: stat pills ────────────────────
                  Row(
                    children: [
                      _StatPill(
                        icon: Icons.bolt_rounded,
                        iconColor: const Color(0xFFFFD166),
                        value: '$xp XP',
                      ),
                      const SizedBox(width: 6),
                      _StatPill(
                        icon: Icons.monetization_on_rounded,
                        iconColor: const Color(0xFFFFD166),
                        value: '$coins',
                      ),
                      const SizedBox(width: 6),
                      _StatPill(
                        icon: Icons.local_fire_department_rounded,
                        iconColor: const Color(0xFFFF8C42),
                        value: '$streak Day',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Wave ─────────────────────────────────────────────────────────────────────

class _WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final p = Path();
    p.lineTo(0, size.height * 0.5);
    p.quadraticBezierTo(
      size.width * 0.25,
      0,
      size.width * 0.5,
      size.height * 0.6,
    );
    p.quadraticBezierTo(
      size.width * 0.75,
      size.height,
      size.width,
      size.height * 0.4,
    );
    p.lineTo(size.width, size.height);
    p.lineTo(0, size.height);
    p.close();
    return p;
  }

  @override
  bool shouldReclip(_WaveClipper old) => false;
}

// ─── Sub-widgets ─────────────────────────────────────────────────────────────

class _Circle extends StatelessWidget {
  final double size;
  final Color color;
  const _Circle(this.size, this.color);

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );
}

class _ThemeToggleBtn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = ThemeScope.of(context);
    final isDark = provider.isDark;
    return GestureDetector(
      onTap: provider.toggle,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.2),
                width: 0.8,
              ),
            ),
            child: Icon(
              isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
              color: isDark ? const Color(0xFFB0C4FF) : const Color(0xFFFFE066),
              size: 18,
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassIconBtn extends StatelessWidget {
  final IconData icon;
  const _GlassIconBtn({required this.icon});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
              width: 0.8,
            ),
          ),
          child: Icon(icon, color: Colors.white, size: 18),
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;

  const _StatPill({
    required this.icon,
    required this.iconColor,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
              width: 0.8,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: iconColor, size: 13),
              const SizedBox(width: 4),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LevelBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.3),
          width: 0.8,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.star_rounded, size: 11, color: Color(0xFFFFD166)),
          SizedBox(width: 4),
          Text(
            'English Learner',
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
