import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_state.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/otp_screen.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/post_creation_screen.dart';
import 'screens/post_success_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/verify_screen.dart';
import 'screens/verify_success_screen.dart';
import 'screens/chats_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'widgets/bottom_nav.dart';

class TraceBackApp extends StatelessWidget {
  const TraceBackApp({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return MaterialApp(
      title: 'TraceBack',
      debugShowCheckedModeBanner: false,
      theme: state.isDark ? AppTheme.dark : AppTheme.light,
      home: const _AppRouter(),
    );
  }
}

class _AppRouter extends StatelessWidget {
  const _AppRouter();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    Widget screen;

    switch (state.currentScreen) {
      case AppScreen.splash:
        screen = const SplashScreen();
        break;
      case AppScreen.onboarding:
        screen = const OnboardingScreen();
        break;
      case AppScreen.auth:
        screen = const AuthScreen();
        break;
      case AppScreen.otp:
        screen = const OtpScreen();
        break;
      case AppScreen.home:
        screen = const _TabShell();
        break;
      case AppScreen.search:
        screen = const _TabShell();
        break;
      case AppScreen.post:
        screen = const PostCreationScreen();
        break;
      case AppScreen.postSuccess:
        screen = const PostSuccessScreen();
        break;
      case AppScreen.detail:
        screen = const DetailScreen();
        break;
      case AppScreen.verify:
        screen = const VerifyScreen();
        break;
      case AppScreen.verifySuccess:
        screen = const VerifySuccessScreen();
        break;
      case AppScreen.chats:
        screen = const _TabShell();
        break;
      case AppScreen.chat:
        screen = const ChatScreen();
        break;
      case AppScreen.notifications:
        screen = const NotificationsScreen();
        break;
      case AppScreen.profile:
        screen = const _TabShell();
        break;
      case AppScreen.leaderboard:
        screen = const LeaderboardScreen();
        break;
      default:
        screen = const _TabShell();
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: screen,
    );
  }
}

class _TabShell extends StatelessWidget {
  const _TabShell();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final List<Widget> pages = [
      const HomeScreen(),
      const SearchScreen(),
      const SizedBox.shrink(),
      const ChatsScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: state.currentTab.index,
        children: pages,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => state.navigateTo(AppScreen.post, resetPost: true),
        backgroundColor: const Color(0xFF00875A),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const BottomNav(),
    );
  }
}
