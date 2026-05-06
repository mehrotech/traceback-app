import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _scaleAnim = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();
    Future.delayed(const Duration(milliseconds: 2400), () {
      if (mounted) context.read<AppState>().navigateTo(AppScreen.onboarding, pushHistory: false);
    });
  }

  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFFE6F4EE), Colors.white, AppColors.bgApp], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        ),
        child: SafeArea(
          child: Column(children: [
            const Spacer(),
            ScaleTransition(
              scale: _scaleAnim,
              child: Container(
                width: 92, height: 92,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [AppColors.brand, AppColors.brandDark]),
                  borderRadius: BorderRadius.circular(26),
                  boxShadow: [BoxShadow(color: AppColors.brand.withOpacity(0.55), blurRadius: 50, offset: const Offset(0, 22))],
                ),
                child: const Icon(Icons.my_location, color: Colors.white, size: 44),
              ),
            ),
            const SizedBox(height: 28),
            FadeTransition(
              opacity: _fadeAnim,
              child: RichText(text: const TextSpan(children: [
                TextSpan(text: 'Trace', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.ink900)),
                TextSpan(text: 'Back', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.brand)),
              ])),
            ),
            const SizedBox(height: 8),
            FadeTransition(
              opacity: _fadeAnim,
              child: const Text('Khoi hui cheezein aur log\n— wapas ghar tak', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: AppColors.ink500, height: 1.5)),
            ),
            const Spacer(),
            const Text('Made in 🇵🇰 with care', style: TextStyle(fontSize: 11, color: AppColors.ink500)),
            const SizedBox(height: 32),
          ]),
        ),
      ),
    );
  }
}
