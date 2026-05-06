import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../data/sample_data.dart';
import '../theme/colors.dart';
import '../widgets/avatar.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final chat = SampleData.chats.isNotEmpty ? SampleData.chats[0] : null;
    final messages = SampleData.chatMessages;

    return Scaffold(
      body: Column(children: [
        _buildHeader(context, state, chat),
        _buildVerifiedBanner(context),
        Expanded(child: _buildMessages(messages)),
        _buildComposer(context),
      ]),
    );
  }

  Widget _buildHeader(BuildContext context, AppState state, dynamic chat) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: AppColors.ink300.withOpacity(0.4)))),
        child: Row(children: [
          GestureDetector(
            onTap: () => state.goBack(),
            child: const Icon(Icons.arrow_back, color: AppColors.ink700, size: 20),
          ),
          const SizedBox(width: 8),
          if (chat != null) AvatarWidget(gradIndex: chat.gradIndex, initials: chat.initials, size: 40),
          const SizedBox(width: 8),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(chat?.name ?? 'Chat', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink900)),
            Text('${chat?.online == true ? 'Online now' : 'Last seen 2h ago'} · ${chat?.listing ?? ''}', style: const TextStyle(fontSize: 11, color: AppColors.brand), overflow: TextOverflow.ellipsis),
          ])),
          Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.brandLight, borderRadius: BorderRadius.circular(20)), child: const Icon(Icons.phone, color: AppColors.brand, size: 16)),
        ]),
      ),
    );
  }

  Widget _buildVerifiedBanner(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: AppColors.brandLight,
      child: Row(children: [
        const Icon(Icons.shield, size: 14, color: AppColors.brandDark),
        const SizedBox(width: 8),
        const Expanded(child: Text('Verified chat. Stay on TraceBack to keep things safe.', style: TextStyle(fontSize: 11, color: AppColors.brandDark))),
        GestureDetector(
          onTap: () => _showResolveSheet(context),
          child: const Text('Mark Resolved', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.brand)),
        ),
      ]),
    );
  }

  Widget _buildMessages(List messages) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: messages.length + 1,
      itemBuilder: (_, i) {
        if (i == 0) return Center(child: Container(margin: const EdgeInsets.only(bottom: 12), child: const Text('Today · 9:42 AM', style: TextStyle(fontSize: 11, color: AppColors.ink500))));
        final msg = messages[i - 1];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Align(
            alignment: msg.isMe ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              constraints: BoxConstraints(maxWidth: 280),
              decoration: BoxDecoration(
                color: msg.isMe ? null : Colors.white,
                gradient: msg.isMe ? const LinearGradient(colors: [AppColors.brand, AppColors.brandDark]) : null,
                borderRadius: msg.isMe ? const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16), bottomLeft: Radius.circular(4), bottomRight: Radius.circular(16)) : const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16), bottomLeft: Radius.circular(16), bottomRight: Radius.circular(4)),
                border: msg.isMe ? null : Border.all(color: const Color(0xFFECEFF4)),
                boxShadow: msg.isMe ? [BoxShadow(color: AppColors.brand.withOpacity(0.5), blurRadius: 12, offset: const Offset(0, 4))] : null,
              ),
              child: msg.isLocation
                ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(height: 128, width: 224, decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFEAF1EB), Color(0xFFDDE7E0)]), borderRadius: const BorderRadius.vertical(top: Radius.circular(16))), child: Center(child: Icon(Icons.location_on, color: AppColors.alert, size: 28))),
                    Padding(padding: const EdgeInsets.all(10), child: Row(children: [Icon(Icons.push_pin, size: 12, color: AppColors.brand), const SizedBox(width: 4), Text(msg.locationText ?? '', style: TextStyle(fontSize: 11, color: AppColors.ink700))])),
                  ])
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text(msg.text, style: TextStyle(fontSize: 13, color: msg.isMe ? Colors.white : AppColors.ink900)),
                      const SizedBox(height: 4),
                      Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                        Text(msg.time, style: TextStyle(fontSize: 10, color: msg.isMe ? Colors.white70 : AppColors.ink500)),
                        if (msg.isMe) const SizedBox(width: 4),
                        if (msg.isMe) const Text('✓✓', style: TextStyle(fontSize: 10, color: Colors.white70)),
                      ]),
                    ]),
                  ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildComposer(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: AppColors.ink300.withOpacity(0.4)))),
      child: SafeArea(
        top: false,
        child: Row(children: [
          Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.bgApp, borderRadius: BorderRadius.circular(20)), child: const Icon(Icons.add, color: AppColors.ink700, size: 20)),
          const SizedBox(width: 8),
          Expanded(child: TextField(decoration: InputDecoration(hintText: 'Type a message…', suffixIcon: IconButton(icon: const Icon(Icons.emoji_emotions_outlined, color: AppColors.ink500, size: 20), onPressed: null)))),
          const SizedBox(width: 8),
          Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.brand, borderRadius: BorderRadius.circular(20)), child: const Icon(Icons.send, color: Colors.white, size: 14)),
        ]),
      ),
    );
  }

  void _showResolveSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(18),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Center(child: Container(width: 64, height: 64, decoration: BoxDecoration(color: AppColors.brandLight, borderRadius: BorderRadius.circular(32)), child: const Icon(Icons.handshake, color: AppColors.brand, size: 28))),
          const SizedBox(height: 16),
          const Text('Mark as resolved?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink900)),
          const SizedBox(height: 6),
          const Text('This will close the listing and award trust points to both parties.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppColors.ink500)),
          const SizedBox(height: 20),
          SizedBox(width: double.infinity, child: ElevatedButton(
            onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Resolved! +50 trust points 🎉'), backgroundColor: AppColors.brand)); },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.brand, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
            child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.check_circle, color: Colors.white, size: 16), SizedBox(width: 8), Text('Yes, mark resolved', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white))]),
          )),
          const SizedBox(height: 8),
          SizedBox(width: double.infinity, child: OutlinedButton(onPressed: () => Navigator.pop(context), style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))), child: const Text('Not yet'))),
        ]),
      ),
    );
  }
}
