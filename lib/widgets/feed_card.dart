import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/colors.dart';
import '../models/feed_item.dart';
import '../utils/format.dart';
import 'status_pill.dart';

class FeedCard extends StatelessWidget {
  final FeedItem item;
  final int index;
  final VoidCallback onTap;

  const FeedCard({super.key, required this.item, required this.index, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isEmergency = item.status == ItemStatus.emergency;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300 + index * 60),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: isEmergency ? Border.all(color: AppColors.alert.withOpacity(0.4), width: 2) : null,
          boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, 6))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildImage(),
            _buildInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    final colors = AppColors.gradientColors(item.gradIndex);
    final hasThumb = item.thumb != null && item.thumb!.isNotEmpty;
    final height = item.type == ItemType.missing ? 176.0 : 144.0;

    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        gradient: hasThumb ? null : LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: Stack(
        children: [
          if (!hasThumb)
            Center(child: FaIcon(_getIcon(), size: 68, color: Colors.white.withOpacity(0.85))),
          if (hasThumb)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Image.network(item.thumb!, height: height, width: double.infinity, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: height,
                  decoration: BoxDecoration(gradient: LinearGradient(colors: colors)),
                  child: Center(child: FaIcon(_getIcon(), size: 68, color: Colors.white.withOpacity(0.85))),
                ),
              ),
            ),
          Positioned(top: 12, left: 12, child: StatusPill(item: item)),
          if (item.reward > 0)
            Positioned(top: 12, right: 12, child: _RewardPill(reward: item.reward)),
          if (item.status == ItemStatus.emergency)
            Positioned(bottom: 12, right: 12, child: _EmergencyPulse()),
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(height: 64, decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.transparent, Colors.black.withOpacity(0.55)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
            )),
          ),
        ],
      ),
    );
  }

  Widget _buildInfo() {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(item.title, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: AppColors.ink900), maxLines: 1, overflow: TextOverflow.ellipsis),
        const SizedBox(height: 6),
        Row(children: [
          Icon(Icons.location_on, size: 12, color: AppColors.brand),
          const SizedBox(width: 4),
          Text(item.dist, style: const TextStyle(fontSize: 12, color: AppColors.ink500)),
          const SizedBox(width: 12),
          const Icon(Icons.access_time, size: 12, color: AppColors.ink500),
          const SizedBox(width: 4),
          Text(item.time, style: const TextStyle(fontSize: 12, color: AppColors.ink500)),
        ]),
        const SizedBox(height: 4),
        Text(item.loc, style: const TextStyle(fontSize: 12, color: AppColors.ink500), maxLines: 1, overflow: TextOverflow.ellipsis),
      ]),
    );
  }

  IconData _getIcon() {
    switch (item.iconCode) {
      case 'mobile_screen': return FontAwesomeIcons.mobileScreen;
      case 'wallet': return FontAwesomeIcons.wallet;
      case 'key': return FontAwesomeIcons.key;
      case 'id_card': return FontAwesomeIcons.idCard;
      case 'bag_shopping': return FontAwesomeIcons.bagShopping;
      case 'paw': return FontAwesomeIcons.paw;
      case 'user': return FontAwesomeIcons.user;
      default: return FontAwesomeIcons.box;
    }
  }
}

class _RewardPill extends StatelessWidget {
  final int reward;
  const _RewardPill({required this.reward});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(color: const Color(0xFFFFF7DB), borderRadius: BorderRadius.circular(999)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        const FaIcon(FontAwesomeIcons.gift, size: 10, color: Color(0xFF8C6B00)),
        const SizedBox(width: 4),
        Text('Rs ${formatNumber(reward)}', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF8C6B00))),
      ]),
    );
  }
}

class _EmergencyPulse extends StatelessWidget {
  const _EmergencyPulse();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40, height: 40,
      decoration: BoxDecoration(color: AppColors.alert, shape: BoxShape.circle),
      child: const Center(child: FaIcon(FontAwesomeIcons.bell, size: 16, color: Colors.white)),
    );
  }
}
