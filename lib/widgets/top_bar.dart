import 'package:flutter/material.dart';
import '../theme/colors.dart';

class TopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? subtitle;
  final bool showBack;
  final Widget? action;
  final VoidCallback? onBack;

  const TopBar({super.key, required this.title, this.subtitle, this.showBack = true, this.action, this.onBack});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(children: [
          if (showBack)
            GestureDetector(
              onTap: onBack ?? () => Navigator.maybePop(context),
              child: Container(
                width: 40, height: 40,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, 6))]),
                child: const Icon(Icons.arrow_back, color: AppColors.ink700, size: 20),
              ),
            ),
          if (showBack) const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink900), overflow: TextOverflow.ellipsis),
            if (subtitle != null) Text(subtitle!, style: const TextStyle(fontSize: 12, color: AppColors.ink500), overflow: TextOverflow.ellipsis),
          ])),
          if (action != null) action!,
        ]),
      ),
    );
  }
}
