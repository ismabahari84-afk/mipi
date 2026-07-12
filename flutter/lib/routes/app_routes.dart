import 'package:flutter/material.dart';
import '../features/belajar/screens/belajar_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../pages/english_screen.dart';
import '../pages/challenge_screen.dart';
import '../pages/package_detail_page.dart';
import '../pages/payment_method_page.dart';
import '../pages/payment_info_page.dart';
import '../pages/payment_status_page.dart';
import '../pages/shop_screen.dart';
import '../pages/skill_page.dart';
import '../pages/splash_page.dart';
import '../pages/payment_page.dart';
import '../main.dart';

class AppRoutes {
  AppRoutes._();

  // ── Splash & Main ─────────────────────────────────────────
  static const String splash = '/';
  static const String main = '/home';

  // ── Auth ──────────────────────────────────────────────────
  static const String login = '/login';

  // ── Payment (lama) ────────────────────────────────────────
  static const String payment = '/payment';

  // ── Payment (baru — multi-step) ───────────────────────────
  static const String paymentMethod = '/payment/method';
  static const String paymentInfo = '/payment/info';
  static const String paymentStatus = '/payment/status';

  // ── Main tabs ─────────────────────────────────────────────
  static const String learn = '/learn';
  static const String practice = '/practice';
  static const String challenge = '/challenge';
  static const String shop = '/shop';

  // ── Learning Material (7 skills) ──────────────────────────
  static const String learningMaterial = '/learning-material';
  static const String speaking = '/skill/speaking';
  static const String listening = '/skill/listening';
  static const String reading = '/skill/reading';
  static const String vocabulary = '/skill/vocabulary';
  static const String grammar = '/skill/grammar';
  static const String quiz = '/skill/quiz';
  static const String dailyPractice = '/skill/daily-practice';

  // ── E-Learning Packages ───────────────────────────────────
  static const String packageDetail = '/package/detail';
  static const String materialDetail = '/material/detail';

  static Map<String, WidgetBuilder> get routes => {
    splash: (_) => const SplashPage(),
    main: (_) => const MainShell(),
    login: (_) => const LoginScreen(),
    payment: (_) => const PaymentPage(),
    learn: (_) => const BelajarScreen(),
    practice: (_) => const EnglishScreen(),
    challenge: (_) => const ChallengeScreen(),
    shop: (_) => const ShopScreen(),
    learningMaterial: (_) => const EnglishScreen(),

    // ── 7 Skill pages ────────────────────────────────────────
    speaking: (_) => const SkillPage(
      title: 'Speaking',
      endpoint: 'speaking-materials',
      icon: Icons.record_voice_over_rounded,
      iconColor: Color(0xFFE91E8C),
      isSpeaking: true,
    ),
    listening: (_) => const SkillPage(
      title: 'Listening',
      endpoint: 'listening-materials',
      icon: Icons.headphones_rounded,
      iconColor: Color(0xFF1565C0),
    ),
    reading: (_) => const SkillPage(
      title: 'Reading',
      endpoint: 'reading-materials',
      icon: Icons.menu_book_rounded,
      iconColor: Color(0xFF00838F),
    ),
    vocabulary: (_) => const SkillPage(
      title: 'Vocabulary',
      endpoint: 'vocabulary-materials',
      icon: Icons.abc_rounded,
      iconColor: Color(0xFF7C4DFF),
    ),
    grammar: (_) => const SkillPage(
      title: 'Grammar',
      endpoint: 'grammar-materials',
      icon: Icons.spellcheck_rounded,
      iconColor: Color(0xFF00897B),
    ),
    quiz: (_) => const SkillPage(
      title: 'Quiz',
      endpoint: 'quiz-materials',
      icon: Icons.quiz_rounded,
      iconColor: Color(0xFFE65100),
    ),
    dailyPractice: (_) => const SkillPage(
      title: 'Daily Practice',
      endpoint: 'daily-practice-materials',
      icon: Icons.calendar_today_rounded,
      iconColor: Color(0xFFC62828),
    ),

    // ── E-Learning Package routes ─────────────────────────
    packageDetail: (context) {
      final id = ModalRoute.of(context)?.settings.arguments as int? ?? 0;
      return PackageDetailPage(packageId: id);
    },
    materialDetail: (context) {
      return const SizedBox.shrink();
    },

    // ── Payment multi-step routes ─────────────────────────
    paymentMethod: (context) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is Map<String, dynamic>) {
        return PaymentMethodPage(
          menuName: args['menu_name']?.toString() ?? '',
          packageId: args['package_id'] as int?,
        );
      }
      return PaymentMethodPage(menuName: args?.toString() ?? '');
    },
    paymentInfo: (context) {
      final data = ModalRoute.of(context)?.settings.arguments;
      if (data is Map<String, dynamic>) {
        return PaymentInfoPage(paymentData: data);
      }
      return const SizedBox.shrink();
    },
    paymentStatus: (context) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is Map<String, dynamic>) {
        return PaymentStatusPage(
          paymentId: args['payment_id'] as int? ?? 0,
          initialToken: args['token']?.toString() ?? '',
        );
      }
      return PaymentStatusPage(paymentId: args as int? ?? 0);
    },
  };
}
