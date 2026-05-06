import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../providers/app_state.dart';
import '../data/sample_data.dart';
import '../theme/colors.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final notifs = SampleData.notifications;

    return Scaffold(
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(children: [
              GestureDetector(
                onTap: () => state.goBack(),
                child: Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]), child: const Icon(Icons.arrow_back, color: AppColors.ink700, size: 20)),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Notifications', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink900)),
                Text('${notifs.where((n) => n.unread).length} new alerts', style: const TextStyle(fontSize: 12, color: AppColors.ink500)),
              ])),
            ]),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: notifs.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, i) {
                final n = notifs[i];
                final colors = AppColors.gradientColors(n.bgGradIndex);
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)],
                    border: n.unread ? Border.all(color: AppColors.brand.withOpacity(0.2)) : null,
                  ),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(width: 40, height: 40, decoration: BoxDecoration(gradient: LinearGradient(colors: colors), borderRadius: BorderRadius.circular(12)), child: Center(child: FaIcon(_getIcon(n.iconCode), size: 16, color: Colors.white))),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Expanded(child: Text(n.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink900))), Text(n.time, style: const TextStyle(fontSize: 11, color: AppColors.ink500))]),
                      const SizedBox(height: 2),
                      Text(n.body, style: const TextStyle(fontSize: 12, color: AppColors.ink500)),
                    ])),
                    if (n.unread) Container(width: 8, height: 8, margin: const EdgeInsets.only(top: 6), decoration: const BoxDecoration(color: AppColors.brand, shape: BoxShape.circle)),
                  ]),
                );
              },
            ),
          ),
        ]),
      ),
    );
  }

  IconData _getIcon(String code) {
    switch (code) {
      case 'circle_check': return FontAwesomeIcons.circleCheck;
      case 'triangle_exclamation': return FontAwesomeIcons.triangleExclamation;
      case 'comment_dots': return FontAwesomeIcons.commentDots;
      case 'star': return FontAwesomeIcons.star;
      case 'clock': return FontAwesomeIcons.clock;
      default: return FontAwesomeIcons.circleInfo;
    }
  }
}
