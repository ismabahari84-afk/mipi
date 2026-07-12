import 'package:flutter/material.dart';
import 'core/auth/auth_provider.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/theme_provider.dart';
import 'features/belajar/screens/belajar_screen.dart';
import 'features/profil/screens/profil_screen.dart';
import 'pages/english_screen.dart';
import 'pages/challenge_screen.dart';
import 'pages/shop_screen.dart';
import 'routes/app_routes.dart';

void main() {
  runApp(const MipiApp());
}

class MipiApp extends StatefulWidget {
  const MipiApp({super.key});

  @override
  State<MipiApp> createState() => _MipiAppState();
}

class _MipiAppState extends State<MipiApp> {
  final ThemeProvider _themeProvider = ThemeProvider();
  final AuthProvider _authProvider = AuthProvider();

  @override
  void initState() {
    super.initState();
    _themeProvider.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _themeProvider.dispose();
    _authProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScope(
      provider: _authProvider,
      child: ThemeScope(
        provider: _themeProvider,
        child: MaterialApp(
          title: 'MIPI English',
          debugShowCheckedModeBanner: false,
          themeMode: _themeProvider.themeMode,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              primary: AppColors.primary,
              secondary: AppColors.green,
            ),
            fontFamily: 'Nunito',
            scaffoldBackgroundColor: AppColors.background,
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.textPrimary,
              elevation: 0,
              centerTitle: false,
            ),
            cardTheme: CardThemeData(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              brightness: Brightness.dark,
              surface: const Color(0xFF1C1F2E),
              onSurface: Colors.white,
            ),
            fontFamily: 'Nunito',
            scaffoldBackgroundColor: const Color(0xFF0F1117),
            cardColor: const Color(0xFF1C1F2E),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF1C1F2E),
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            cardTheme: CardThemeData(
              color: const Color(0xFF1C1F2E),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            useMaterial3: true,
          ),
          routes: AppRoutes.routes,
          initialRoute: AppRoutes.splash,
        ),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  static const _tabs = [
    BelajarScreen(),
    EnglishScreen(),
    ChallengeScreen(),
    ShopScreen(),
    ProfilScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final auth = AuthScope.of(context);

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _tabs),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1C1F2E) : Colors.white,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF4F7CFF).withValues(alpha: 0.1),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: const Color(0xFF4F7CFF),
          unselectedItemColor: isDark
              ? Colors.white38
              : const Color(0xFFB0B8C1),
          selectedLabelStyle: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
          unselectedLabelStyle: const TextStyle(fontSize: 11),
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Learn',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.school_rounded),
              label: 'Practice',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.emoji_events_rounded),
              label: 'Challenge',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.storefront_rounded),
              label: 'Shop',
            ),
            BottomNavigationBarItem(
              icon: auth.isLoggedIn
                  ? const Icon(Icons.person_rounded)
                  : const Icon(Icons.login_rounded),
              label: auth.isLoggedIn ? 'Profile' : 'Login',
            ),
          ],
        ),
      ),
    );
  }
}
