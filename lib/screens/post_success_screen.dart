import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/colors.dart';

class PostSuccessScreen extends StatelessWidget {
  const PostSuccessScreen({super.key});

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
            const Text('Post created!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.ink900)),
            const SizedBox(height: 8),
            const Text('Your post is now live. We\'ll notify you when someone reports a match nearby.', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: AppColors.ink500)),
            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
              child: Row(children: [
                Container(width: 48, height: 48, decoration: BoxDecoration(color: AppColors.brandLight, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.campaign, color: AppColors.brand)),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Boost your post', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink900)),
                  const Text('Reach 5× more users in your area', style: TextStyle(fontSize: 11, color: AppColors.ink500)),
                ])),
                Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: const Color(0xFFFFF7DB), borderRadius: BorderRadius.circular(999)), child: const Text('Boost', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF8C6B00)))),
              ]),
            ),
            const SizedBox(height: 24),
            Row(children: [
              Expanded(child: OutlinedButton(
                onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('WhatsApp share opened'), backgroundColor: AppColors.brand)); },
                style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.share, color: Colors.green, size: 16), const SizedBox(width: 4), const Text('Share')]),
              )),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton(
                onPressed: () => state.resetPostAndGoHome(),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.brand, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                child: const Text('Done', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
              )),
            ]),
            const Spacer(flex: 3),
          ]),
        ),
      ),
    );
  }
}
