import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../providers/app_state.dart';
import '../data/sample_data.dart';
import '../theme/colors.dart';
import '../models/feed_item.dart';
import '../widgets/status_pill.dart';
import '../widgets/avatar.dart';
import '../utils/format.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final it = state.detailItem;
    if (it == null) return const Scaffold(body: Center(child: Text('Not found')));

    final isMissing = it.type == ItemType.missing;
    final hasThumb = it.thumb != null && it.thumb!.isNotEmpty;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 80),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _buildHero(context, it, hasThumb),
          _buildContent(context, state, it, isMissing),
        ]),
      ),
      bottomNavigationBar: _buildBottomBar(context, state, it, isMissing),
    );
  }

  Widget _buildHero(BuildContext context, FeedItem it, bool hasThumb) {
    final colors = AppColors.gradientColors(it.gradIndex);
    return SizedBox(
      height: 288,
      child: Stack(
        children: [
          Container(
            decoration: hasThumb ? BoxDecoration(image: DecorationImage(image: NetworkImage(it.thumb!), fit: BoxFit.cover)) : BoxDecoration(gradient: LinearGradient(colors: colors)),
            child: hasThumb ? null : Center(child: FaIcon(_getIcon(it.iconCode), size: 120, color: Colors.white.withOpacity(0.8))),
          ),
          Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.black.withOpacity(0.4), Colors.transparent, Colors.transparent], begin: Alignment.topCenter, end: Alignment.bottomCenter))),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                GestureDetector(
                  onTap: () => context.read<AppState>().goBack(),
                  child: Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white.withOpacity(0.95), borderRadius: BorderRadius.circular(20)), child: const Icon(Icons.arrow_back, color: AppColors.ink900, size: 20)),
                ),
                Row(children: [
                  GestureDetector(
                    child: Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white.withOpacity(0.95), borderRadius: BorderRadius.circular(20)), child: const Icon(Icons.bookmark_border, color: AppColors.ink900, size: 20)),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    child: Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white.withOpacity(0.95), borderRadius: BorderRadius.circular(20)), child: const Icon(Icons.share, color: AppColors.ink900, size: 20)),
                  ),
                ]),
              ]),
            ),
          ),
          Positioned(bottom: 16, left: 16, child: Row(children: <Widget>[
            StatusPill(item: it),
            if (it.reward > 0) Container(
              margin: const EdgeInsets.only(left: 8),
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
              decoration: BoxDecoration(color: const Color(0xFFFFF7DB), borderRadius: BorderRadius.circular(999)),
              child: Row(children: <Widget>[
                const FaIcon(FontAwesomeIcons.gift, size: 10, color: Color(0xFF8C6B00)),
                const SizedBox(width: 4),
                Text('Rs ${formatNumber(it.reward)} reward', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF8C6B00))),
              ]),
            ),
          ])),
        ]),
      );
  }

  Widget _buildContent(BuildContext context, AppState state, FeedItem it, bool isMissing) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(it.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.ink900)),
        const SizedBox(height: 8),
        Row(children: [
          Icon(Icons.location_on, size: 12, color: AppColors.brand), const SizedBox(width: 4), Text('${it.dist} away', style: TextStyle(fontSize: 12, color: AppColors.ink500)),
          const SizedBox(width: 12),
          Icon(Icons.access_time, size: 12, color: AppColors.ink500), const SizedBox(width: 4), Text(it.time, style: TextStyle(fontSize: 12, color: AppColors.ink500)),
        ]),
        const SizedBox(height: 16),
        Text(it.desc, style: const TextStyle(fontSize: 13, color: AppColors.ink700, height: 1.6)),
        if (isMissing) ...[
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12,
            children: [
              _infoCard('Age', '${it.age ?? '—'} yrs'),
              _infoCard('Gender', it.gender ?? '—'),
              _infoCard('Height', it.height ?? '—'),
              _infoCard('Complexion', it.complexion ?? '—'),
            ],
          ),
        ],
        const SizedBox(height: 20),
        _buildMapCard(it),
        const SizedBox(height: 20),
        _buildOwnerCard(it),
        if (it.status == ItemStatus.police) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: const Color(0xFFE3F2FD), borderRadius: BorderRadius.circular(16)),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.shield, size: 16, color: Color(0xFF1565C0)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Submitted to F-8 Police Station', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF0D47A1))),
                const SizedBox(height: 2),
                Text('Reference #2841 — bring your CNIC to collect.', style: TextStyle(fontSize: 11, color: Color(0xFF1565C0))),
              ])),
            ]),
          ),
        ],
        if (isMissing) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.alert, borderRadius: BorderRadius.circular(16)),
            child: Row(children: [
              const Icon(Icons.campaign, size: 18, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Help spread the word', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
                Text('Share to WhatsApp, Facebook & nearby users', style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.9))),
              ])),
              GestureDetector(
                child: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)), child: Row(children: [const FaIcon(FontAwesomeIcons.whatsapp, size: 12, color: AppColors.alert), const SizedBox(width: 4), const Text('Share', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.alert))])),
              ),
            ]),
          ),
        ],
      ]),
    );
  }

  Widget _buildMapCard(FeedItem it) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
      child: Column(children: [
        Container(
          height: 176,
          decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFEAF1EB), Color(0xFFDDE7E0)]), borderRadius: const BorderRadius.vertical(top: Radius.circular(20))),
          child: Stack(children: [
            Center(child: Icon(Icons.location_on, color: AppColors.alert, size: 36)),
            Positioned(bottom: 8, right: 8, child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(999), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 10)]), child: Row(children: [Icon(Icons.route, size: 12, color: AppColors.brand), const SizedBox(width: 4), Text(it.dist, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600))]))),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            Icon(Icons.push_pin, color: AppColors.brand, size: 16),
            const SizedBox(width: 8),
            Expanded(child: Text(it.loc, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink900), overflow: TextOverflow.ellipsis)),
            Text('Directions', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.brand)),
          ]),
        ),
      ]),
    );
  }

  Widget _buildOwnerCard(FeedItem it) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
      child: Row(children: [
        AvatarWidget(gradIndex: it.owner.gradIndex, initials: it.owner.initials, size: 48),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [Text(it.owner.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink900)), const SizedBox(width: 4), const Icon(Icons.verified, size: 12, color: AppColors.brand)]),
          Row(children: [const Icon(Icons.star, size: 12, color: Colors.amber), const SizedBox(width: 4), Text('${it.owner.rating}', style: TextStyle(fontSize: 11, color: AppColors.ink500)), const SizedBox(width: 12), Text('${it.owner.posts} posts', style: TextStyle(fontSize: 11, color: AppColors.ink500))]),
        ])),
        Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6), decoration: BoxDecoration(color: AppColors.bgApp, borderRadius: BorderRadius.circular(8)), child: const Text('View', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.ink700))),
      ]));
  }

  Widget _buildBottomBar(BuildContext context, AppState state, FeedItem it, bool isMissing) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.95), border: Border(top: BorderSide(color: AppColors.ink300.withOpacity(0.4)))),
      child: Row(children: [
        Expanded(child: OutlinedButton.icon(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Contact unlocks after verification'), backgroundColor: AppColors.brand)),
          icon: const Icon(Icons.phone, color: AppColors.brand, size: 16),
          label: const Text('Call'),
          style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
        )),
        const SizedBox(width: 12),
        Expanded(flex: 2, child: isMissing
          ? ElevatedButton.icon(
              onPressed: () => _showSightingSheet(context, it),
              icon: const Icon(Icons.visibility, color: Colors.white, size: 16),
              label: const Text('Seen this person?', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.alert, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
            )
          : ElevatedButton.icon(
              onPressed: () => state.startVerify(it.id),
              icon: const Icon(Icons.arrow_forward, color: Colors.white, size: 14),
              label: Text(it.type == ItemType.lost ? 'I have this' : 'I am the owner', style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.brand, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
            ),
        ),
      ]),
    );
  }

  void _showSightingSheet(BuildContext context, FeedItem it) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: EdgeInsets.fromLTRB(18, 18, 18, MediaQuery.of(context).viewInsets.bottom + 18),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.ink300, borderRadius: BorderRadius.circular(999)))),
          const SizedBox(height: 14),
          const Text('Report a sighting', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.ink900)),
          const SizedBox(height: 4),
          const Text('Help reunite the family — your tip is anonymous.', style: TextStyle(fontSize: 12, color: AppColors.ink500)),
          const SizedBox(height: 16),
          const TextField(decoration: InputDecoration(hintText: 'Where did you see them?')),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(hintText: 'Any details — clothing, direction, condition…'), maxLines: 3),
          const SizedBox(height: 12),
          SizedBox(width: double.infinity, child: ElevatedButton(
            onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sighting reported. Family notified.'), backgroundColor: AppColors.brand)); },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.alert, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), padding: const EdgeInsets.symmetric(vertical: 14)),
            child: const Text('Submit Sighting', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
          )),
        ]),
      ),
    );
  }

  Widget _infoCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: TextStyle(fontSize: 11, color: AppColors.ink500)), const SizedBox(height: 2), Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink900))]),
    );
  }

  IconData _getIcon(String code) {
    switch (code) {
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
