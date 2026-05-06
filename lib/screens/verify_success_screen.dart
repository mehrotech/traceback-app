import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/colors.dart';
import '../widgets/avatar.dart';

class VerifySuccessScreen extends StatelessWidget {
  const VerifySuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(children: [
            const Spacer(flex: 2),
            Container(
              width: 112, height: 112,
              decoration: BoxDecoration(color: AppColors.brandLight, shape: BoxShape.circle),
              child: const Center(child: Icon(Icons.check_circle, color: AppColors.brand, size: 56)),
            ),
            const SizedBox(height: 24),
            const Text('Both answers correct!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.ink900)),
            const SizedBox(height: 8),
            const Text('Owner has been notified. Chat is now unlocked. You can also see contact info.', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: AppColors.ink500)),
            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
              child: Row(children: [
                const AvatarWidget(gradIndex: 4, initials: 'SK', size: 48),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Sara Khan', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.ink900)),
                  const Text('+92 312 9876543 · DHA, Lahore', style: TextStyle(fontSize: 11, color: AppColors.ink500)),
                ])),
                Container(width: 36, height: 36, decoration: BoxDecoration(color: AppColors.brandLight, borderRadius: BorderRadius.circular(18)), child: const Icon(Icons.phone, color: AppColors.brand, size: 16)),
              ]),
            ),
            const SizedBox(height: 24),
            Row(children: [
              Expanded(child: OutlinedButton(
                onPressed: () => state.resetPostAndGoHome(),
                style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                child: const Text('Back home'),
              )),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton(
                onPressed: () => state.openChat('C1'),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.brand, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                child: const Text('Open Chat', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
              )),
            ]),
            const Spacer(flex: 3),
          ]),
        ),
      ),
    );
  }
}
