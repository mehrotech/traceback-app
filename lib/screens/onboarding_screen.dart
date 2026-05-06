import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../providers/app_state.dart';
import '../theme/colors.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const _slides = [
    _SlideData(icon: FontAwesomeIcons.magnifyingGlassLocation, gradIndex: 1, title: 'Find lost items', desc: 'Browse a live feed of lost & found items reported by people around you.'),
    _SlideData(icon: FontAwesomeIcons.handHoldingHeart, gradIndex: 0, title: 'Help others & earn', desc: 'Return items to their owners and earn trust points, rewards & badges.'),
    _SlideData(icon: FontAwesomeIcons.triangleExclamation, gradIndex: 8, title: 'Missing person alerts', desc: 'Get instant alerts when a missing person is reported near your location.'),
  ];

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final slide = _slides[state.onboardIdx];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(children: [
            Align(alignment: Alignment.topRight, child: TextButton(
              onPressed: () => state.skipOnboard(),
              child: const Text('Skip', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink500)),
            )),
            const Spacer(),
            _SlideIcon(slide: slide),
            const SizedBox(height: 40),
            Text(slide.title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.ink900), textAlign: TextAlign.center),
            const SizedBox(height: 12),
            Text(slide.desc, style: const TextStyle(fontSize: 14, color: AppColors.ink500), textAlign: TextAlign.center, maxLines: 3),
            const Spacer(),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: i == state.onboardIdx ? 24 : 8, height: 8,
              decoration: BoxDecoration(
                color: i == state.onboardIdx ? AppColors.brand : AppColors.ink300,
                borderRadius: BorderRadius.circular(999),
              ),
            ))),
            const SizedBox(height: 32),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: () => state.nextOnboard(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.brand,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text(state.onboardIdx == 2 ? 'Get Started' : 'Next', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward, size: 14, color: Colors.white),
              ]),
            )),
            const SizedBox(height: 40),
          ]),
        ),
      ),
    );
  }
}

class _SlideIcon extends StatelessWidget {
  final _SlideData slide;
  const _SlideIcon({required this.slide});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.gradientColors(slide.gradIndex);
    return Container(
      width: 224, height: 224,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(44),
        boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.12), blurRadius: 20, offset: const Offset(0, 6))],
      ),
      child: Center(child: FaIcon(slide.icon, size: 88, color: Colors.white)),
    );
  }
}

class _SlideData {
  final IconData icon;
  final int gradIndex;
  final String title;
  final String desc;
  const _SlideData({required this.icon, required this.gradIndex, required this.title, required this.desc});
}
