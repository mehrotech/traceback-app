import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/colors.dart';
import '../models/feed_item.dart';

class StatusPill extends StatelessWidget {
  final FeedItem item;
  const StatusPill({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    Color bg, fg;
    IconData icon;
    String text;

    if (item.status == ItemStatus.emergency) {
      bg = AppColors.alertLight; fg = AppColors.alertDark;
      icon = FontAwesomeIcons.bolt; text = 'EMERGENCY';
    } else if (item.status == ItemStatus.police) {
      bg = const Color(0xFFE0EFFB); fg = const Color(0xFF1E5B9B);
      icon = FontAwesomeIcons.shieldHalved; text = 'At Police';
    } else if (item.status == ItemStatus.unverified) {
      bg = AppColors.brandLight; fg = AppColors.brandDark;
      icon = FontAwesomeIcons.circleCheck; text = 'Found';
    } else if (item.type == ItemType.lost) {
      bg = AppColors.alertLight; fg = AppColors.alertDark;
      icon = FontAwesomeIcons.circleExclamation; text = 'Lost';
    } else if (item.type == ItemType.found) {
      bg = AppColors.brandLight; fg = AppColors.brandDark;
      icon = FontAwesomeIcons.handHoldingHeart; text = 'Found';
    } else {
      bg = AppColors.alertLight; fg = AppColors.alertDark;
      icon = FontAwesomeIcons.triangleExclamation; text = 'Missing';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 10, color: fg),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: fg, letterSpacing: 0.2)),
      ]),
    );
  }
}
