import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../providers/app_state.dart';
import '../data/sample_data.dart';
import '../theme/colors.dart';
import '../widgets/avatar.dart';
import '../utils/format.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final u = SampleData.user;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(children: [
                const Text('My Profile', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.ink900)),
                const Spacer(),
                GestureDetector(
                  onTap: () => _showSettings(context, state),
                  child: Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]), child: const Icon(Icons.settings, color: AppColors.ink700, size: 20)),
                ),
              ]),
            ),
            const SizedBox(height: 16),
            _buildProfileCard(u),
            const SizedBox(height: 20),
            _buildBadges(),
            const SizedBox(height: 20),
            _buildTiles(context, state),
            const SizedBox(height: 20),
            _buildMenuItems(context, state),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(width: double.infinity, child: OutlinedButton(
                onPressed: () => state.logout(),
                style: OutlinedButton.styleFrom(foregroundColor: AppColors.alert, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.logout, size: 16), SizedBox(width: 4), Text('Sign out', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.alert))]),
              )),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildProfileCard(u) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
        child: Column(children: [
          Row(children: [
            AvatarWidget(gradIndex: u.gradIndex, initials: u.initials, size: 64),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
              Row(children: [Text(u.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink900)), const SizedBox(width: 4), const Icon(Icons.verified, size: 14, color: AppColors.brand)]),
              Text('${u.phone} · ${u.city}', style: const TextStyle(fontSize: 12, color: AppColors.ink500)),
              const SizedBox(height: 4),
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: const Color(0xFFFFF7DB), borderRadius: BorderRadius.circular(999)), child: Row(mainAxisSize: MainAxisSize.min, children: [const FaIcon(FontAwesomeIcons.trophy, size: 10, color: Color(0xFF8C6B00)), const SizedBox(width: 4), Text('Rank #${u.rank} in ${u.city}', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF8C6B00)))])),
            ])),
          ]),
          const SizedBox(height: 20),
          Row(children: [
            Expanded(child: Column(children: [Text(formatNumber(u.trustPoints), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.brand)), const Text('Trust Points', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.ink500, letterSpacing: 1))])),
            Container(width: 1, height: 40, color: AppColors.ink300.withOpacity(0.3)),
            Expanded(child: Column(children: [Text('${u.finds}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.ink900)), const Text('Finds', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.ink500, letterSpacing: 1))])),
            Container(width: 1, height: 40, color: AppColors.ink300.withOpacity(0.3)),
            Expanded(child: Column(children: [Text('${u.returns}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.ink900)), const Text('Returns', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.ink500, letterSpacing: 1))])),
          ]),
        ]),
      ),
    );
  }

  Widget _buildBadges() {
    final badges = [
      ('Trusted Finder', FontAwesomeIcons.medal, 0),
      ('Community Hero', FontAwesomeIcons.shieldHeart, 1),
      ('Top Contributor', FontAwesomeIcons.star, 2),
      ('Quick Responder', FontAwesomeIcons.bolt, 1),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text('Badges', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink900)),
          GestureDetector(
            onTap: null,
            child: const Text('See all', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.brand)),
          ),
        ]),
        const SizedBox(height: 12),
        SizedBox(
          height: 80,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: badges.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final b = badges[i];
              final rankGrads = [
                [Color(0xFFFFD700), Color(0xFFFFA500)],
                [Color(0xFFC0C0C0), Color(0xFF8E9192)],
                [Color(0xFFCD7F32), Color(0xFF8B4513)],
              ];
              final colors = i < 3 ? rankGrads[i] : AppColors.gradientColors(b.$3);
              return Container(
                width: 110,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
                child: Column(children: [
                  Container(width: 48, height: 48, decoration: BoxDecoration(gradient: LinearGradient(colors: colors), borderRadius: BorderRadius.circular(16)), child: Center(child: FaIcon(b.$2, size: 18, color: Colors.white))),
                  const SizedBox(height: 8),
                  Text(b.$1, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.ink900), textAlign: TextAlign.center),
                ]),
              );
            },
          ),
        ),
      ]),
    );
  }

  Widget _buildTiles(BuildContext context, AppState state) {
    final tiles = [
      ('My Posts', Icons.list_alt, '7 active', 2),
      ('Leaderboard', Icons.leaderboard, 'You are #14', 0),
      ('Saved', Icons.bookmark, '12 items', 4),
      ('Wallet', Icons.account_balance_wallet, 'Rs 2,400', 1),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.4,
        children: tiles.asMap().entries.map((e) {
          final t = e.value;
          final colors = AppColors.gradientColors(t.$4);
          return GestureDetector(
            onTap: () { if (e.key == 1) state.navigateTo(AppScreen.leaderboard); },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(width: 40, height: 40, decoration: BoxDecoration(gradient: LinearGradient(colors: colors), borderRadius: BorderRadius.circular(12)), child: Center(child: Icon(t.$2, color: Colors.white, size: 18))),
                const Spacer(),
                Text(t.$1, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.ink900)),
                Text(t.$3, style: const TextStyle(fontSize: 11, color: AppColors.ink500)),
              ]),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMenuItems(BuildContext context, AppState state) {
    final items = [
      ('Police Submissions', Icons.shield, '1 active case'),
      ('Privacy & Security', Icons.lock, '2-step verification: ON'),
      ('Help & Support', Icons.help, 'FAQs, contact us'),
      ('About TraceBack', Icons.info, 'Version 1.0.0'),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
        child: Column(children: items.map((item) => ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          leading: Icon(item.$2, color: AppColors.ink500, size: 20),
          title: Text(item.$1, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink900)),
          subtitle: Text(item.$3, style: const TextStyle(fontSize: 11, color: AppColors.ink500)),
          trailing: const Icon(Icons.chevron_right, color: AppColors.ink300, size: 16),
        )).toList()),
      ),
    );
  }

  void _showSettings(BuildContext context, AppState state) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => StatefulBuilder(
        builder: (context, setState) => Padding(
          padding: const EdgeInsets.all(18),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.ink300, borderRadius: BorderRadius.circular(999)))),
            const SizedBox(height: 14),
            const Text('Settings', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.ink900)),
            const SizedBox(height: 4),
            const Text('Personalise your TraceBack experience', style: TextStyle(fontSize: 12, color: AppColors.ink500)),
            const SizedBox(height: 16),
            _settingRow('Dark mode', 'Easier on the eyes at night', Icons.dark_mode, Switch(value: state.isDark, onChanged: (_) { state.toggleDark(); setState(() {}); })),
            _settingRow('Language', 'Choose preferred language', Icons.language, Row(children: [
              GestureDetector(onTap: () { state.setLang('en'); setState(() {}); }, child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: state.lang == 'en' ? AppColors.brand : AppColors.bgApp, borderRadius: BorderRadius.circular(8)), child: Text('EN', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: state.lang == 'en' ? Colors.white : AppColors.ink700)))),
              const SizedBox(width: 4),
              GestureDetector(onTap: () { state.setLang('ur'); setState(() {}); }, child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: state.lang == 'ur' ? AppColors.brand : AppColors.bgApp, borderRadius: BorderRadius.circular(8)), child: Text('اُردُو', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: state.lang == 'ur' ? Colors.white : AppColors.ink700)))),
            ])),
            _settingRow('Offline posting', 'Sync when back online', Icons.cloud, Switch(value: true, onChanged: null)),
            _settingRow('Nearby alerts', 'Notify for matches within 5 km', Icons.notifications, Switch(value: true, onChanged: null)),
            const SizedBox(height: 20),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.brand, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              child: const Text('Done', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
            )),
          ]),
        ),
      ),
    );
  }

  Widget _settingRow(String title, String subtitle, IconData icon, Widget trailing) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(children: [
        Container(width: 36, height: 36, decoration: BoxDecoration(color: AppColors.bgApp, borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: AppColors.ink700, size: 18)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink900)), Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.ink500))])),
        trailing,
      ]),
    );
  }
}
