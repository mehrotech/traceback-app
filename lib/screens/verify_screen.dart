import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/colors.dart';

class VerifyScreen extends StatefulWidget {
  const VerifyScreen({super.key});

  @override
  State<VerifyScreen> createState() => _VerifyScreenState();
}

class _VerifyScreenState extends State<VerifyScreen> {
  final _answer1 = TextEditingController();
  final _answer2 = TextEditingController();

  @override
  void dispose() { _answer1.dispose(); _answer2.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final it = state.verifyItem;
    if (it == null) return const Scaffold(body: Center(child: Text('Not found')));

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
                const Text('Verify Ownership', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink900)),
                const Text('Answer 2 questions set by the poster', style: TextStyle(fontSize: 12, color: AppColors.ink500)),
              ])),
            ]),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
              child: Row(children: [
                Container(width: 48, height: 48, decoration: BoxDecoration(gradient: LinearGradient(colors: AppColors.gradientColors(it.gradIndex)), borderRadius: BorderRadius.circular(12)), child: Center(child: Icon(_getIcon(it.iconCode), size: 18, color: Colors.white))),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(it.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.ink900), overflow: TextOverflow.ellipsis),
                  Text(it.loc, style: const TextStyle(fontSize: 11, color: AppColors.ink500), overflow: TextOverflow.ellipsis),
                ])),
              ]),
            ),
            const SizedBox(height: 20),
            _questionCard(1, it.securityQ1 ?? 'Verification question 1', _answer1),
            const SizedBox(height: 12),
            _questionCard(2, it.securityQ2 ?? 'Verification question 2', _answer2),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(16)),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.shield, size: 16, color: Color(0xFFF57F17)),
                const SizedBox(width: 8),
                Expanded(child: Text('The owner will review your answers. Contact info & chat will unlock only when both match.', style: TextStyle(fontSize: 12, color: Color(0xFFF57F17)))),
              ]),
            ),
            const SizedBox(height: 20),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: () {
                if (_answer1.text.isEmpty || _answer2.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please answer both questions'), backgroundColor: AppColors.alert));
                  return;
                }
                state.setVerifyAnswer(0, _answer1.text);
                state.setVerifyAnswer(1, _answer2.text);
                state.navigateTo(AppScreen.verifySuccess, pushHistory: false);
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.brand, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.send, color: Colors.white, size: 16), SizedBox(width: 8), Text('Submit Answers', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white))]),
            )),
            const SizedBox(height: 12),
            const Center(child: Text('Be honest — false claims are detected & reported by our fraud system.', style: TextStyle(fontSize: 11, color: AppColors.ink500), textAlign: TextAlign.center)),
          ]),
        ),
      ),
    );
  }

  Widget _questionCard(int n, String question, TextEditingController controller) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('QUESTION $n', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.ink500, letterSpacing: 1)),
        const SizedBox(height: 4),
        Text(question, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.ink900)),
        const SizedBox(height: 12),
        TextField(controller: controller, decoration: const InputDecoration(hintText: 'Your answer')),
      ]),
    );
  }

  IconData _getIcon(String code) {
    switch (code) {
      case 'mobile_screen': return Icons.phone_android;
      case 'wallet': return Icons.wallet;
      case 'key': return Icons.key;
      case 'id_card': return Icons.badge;
      case 'bag_shopping': return Icons.shopping_bag;
      case 'paw': return Icons.pets;
      case 'user': return Icons.person;
      default: return Icons.inventory_2;
    }
  }
}
