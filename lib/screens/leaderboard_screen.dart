import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../data/sample_data.dart';
import '../theme/colors.dart';
import '../widgets/avatar.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final lb = SampleData.leaderboard;
    final u = SampleData.user;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              GestureDetector(
                onTap: () => state.goBack(),
                child: Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]), child: const Icon(Icons.arrow_back, color: AppColors.ink700, size: 20)),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Leaderboard', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink900)),
                const Text('Top community heroes', style: TextStyle(fontSize: 12, color: AppColors.ink500)),
              ])),
            ]),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: ['This Month', 'All Time', 'My City'].asMap().entries.map((e) => Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(color: e.key == 0 ? AppColors.brand : Colors.white, borderRadius: BorderRadius.circular(999), border: Border.all(color: e.key == 0 ? AppColors.brand : AppColors.ink300)),
                child: Text(e.value, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: e.key == 0 ? Colors.white : AppColors.ink700)),
              )).toList()),
            ),
            const SizedBox(height: 20),
            _buildPodium(lb),
            const SizedBox(height: 20),
            ...lb.skip(3).map((user) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
              child: Row(children: [
                Container(width: 32, height: 32, decoration: BoxDecoration(color: AppColors.bgApp, borderRadius: BorderRadius.circular(16)), child: Center(child: Text('${user.rank}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.ink700)))),
                const SizedBox(width: 12),
                AvatarWidget(gradIndex: user.gradIndex, initials: user.initials, size: 40),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(user.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink900)), Text('${user.city} · ${user.returns} returns', style: const TextStyle(fontSize: 11, color: AppColors.ink500))])),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text('${user.points}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.brand)), const Text('points', style: TextStyle(fontSize: 10, color: AppColors.ink500))]),
              ]),
            )),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.brandLight.withOpacity(0.4), borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.brand.withOpacity(0.3), width: 2)),
              child: Row(children: [
                Container(width: 32, height: 32, decoration: BoxDecoration(color: AppColors.brand, borderRadius: BorderRadius.circular(16)), child: Center(child: Text('${u.rank}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white)))),
                const SizedBox(width: 12),
                AvatarWidget(gradIndex: u.gradIndex, initials: u.initials, size: 40),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('You · ${u.name}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.ink900)), Text('${u.city} · ${u.returns} returns', style: const TextStyle(fontSize: 11, color: AppColors.ink500))])),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text('${u.trustPoints}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.brand)), const Text('points', style: TextStyle(fontSize: 10, color: AppColors.ink500))]),
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildPodium(List lb) {
    if (lb.length < 3) return const SizedBox();
    final order = [lb[1], lb[0], lb[2]];
    final heights = [110.0, 140.0, 90.0];
    final ranks = [2, 1, 3];
    final gradients = [
      [Color(0xFFC0C0C0), Color(0xFF8E9192)],
      [Color(0xFFFFD700), Color(0xFFFFA500)],
      [Color(0xFFCD7F32), Color(0xFF8B4513)],
    ];

    return Row(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: List.generate(3, (i) {
      final user = order[i];
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Stack(children: <Widget>[
            AvatarWidget(gradIndex: user.gradIndex, initials: user.initials, size: 56),
            Positioned(top: -4, right: -4, child: Container(width: 28, height: 28, decoration: BoxDecoration(gradient: LinearGradient(colors: gradients[i]), shape: BoxShape.circle, boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 10)]), child: Center(child: Text('${ranks[i]}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white))))),
          ]),
          const SizedBox(height: 8),
          Text(user.name.split(' ')[0], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.ink900)),
          Text('${user.points} pts', style: const TextStyle(fontSize: 10, color: AppColors.ink500)),
          const SizedBox(height: 8),
          Container(
            width: 80,
            height: heights[i],
            decoration: BoxDecoration(gradient: LinearGradient(colors: gradients[i], begin: Alignment.topCenter, end: Alignment.bottomCenter), borderRadius: const BorderRadius.vertical(top: Radius.circular(16))),
            child: Center(child: Text('#${ranks[i]}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.white))),
          ),
        ]),
      );
    }));
  }
}
