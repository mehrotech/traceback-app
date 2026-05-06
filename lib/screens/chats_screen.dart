import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../data/sample_data.dart';
import '../theme/colors.dart';
import '../widgets/avatar.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final chats = SampleData.chats;

    return Scaffold(
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(children: [
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Chats', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink900)),
                Text('Messages & negotiations', style: TextStyle(fontSize: 12, color: AppColors.ink500)),
              ])),
              Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]), child: const Icon(Icons.search, color: AppColors.ink700, size: 20)),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: ['All', 'Unread', 'Active', 'Resolved'].asMap().entries.map((e) => Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(color: e.key == 0 ? AppColors.brand : Colors.white, borderRadius: BorderRadius.circular(999), border: Border.all(color: e.key == 0 ? AppColors.brand : AppColors.ink300)),
                child: Text(e.value, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: e.key == 0 ? Colors.white : AppColors.ink700)),
              )).toList()),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: chats.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, i) {
                final c = chats[i];
                return GestureDetector(
                  onTap: () => state.openChat(c.id),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
                    child: Row(children: [
                      Stack(children: [
                        AvatarWidget(gradIndex: c.gradIndex, initials: c.initials, size: 50),
                        if (c.online) Positioned(bottom: 0, right: 0, child: Container(width: 12, height: 12, decoration: BoxDecoration(color: AppColors.brand, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)))),
                      ]),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                        Row(children: [Expanded(child: Text(c.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.ink900), overflow: TextOverflow.ellipsis)), Text(c.time, style: const TextStyle(fontSize: 10, color: AppColors.ink500))]),
                        Text(c.listing, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.brand), overflow: TextOverflow.ellipsis),
                        Text(c.preview, style: const TextStyle(fontSize: 12, color: AppColors.ink500), overflow: TextOverflow.ellipsis),
                      ])),
                      if (c.unread > 0) Container(width: 20, height: 20, decoration: const BoxDecoration(color: AppColors.brand, shape: BoxShape.circle), child: Center(child: Text('${c.unread}', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white)))),
                    ]),
                  ),
                );
              },
            ),
          ),
        ]),
      ),
    );
  }
}
