import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/colors.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final List<TextEditingController> _controllers = List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  bool _isVerified = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 120), () => _focusNodes[0].requestFocus());
    _autoFillDemo();
  }

  void _autoFillDemo() {
    const code = '1234';
    for (int i = 0; i < 4; i++) {
      Future.delayed(Duration(milliseconds: 1000 + i * 250), () {
        if (!mounted) return;
        _controllers[i].text = code[i];
        if (i < 3) _focusNodes[i + 1].requestFocus();
        if (i == 3) setState(() => _isVerified = true);
      });
    }
  }

  @override
  void dispose() {
    for (var c in _controllers) c.dispose();
    for (var f in _focusNodes) f.dispose();
    super.dispose();
  }

  void _onChanged(int idx, String val) {
    if (val.isNotEmpty && idx < 3) _focusNodes[idx + 1].requestFocus();
    final allFilled = _controllers.every((c) => c.text.isNotEmpty);
    setState(() => _isVerified = allFilled);
  }

  void _verify() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Verified successfully'), backgroundColor: AppColors.brand));
    Future.delayed(const Duration(milliseconds: 500), () {
      context.read<AppState>().navigateTo(AppScreen.home, pushHistory: false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () => context.read<AppState>().goBack(),
              child: Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]), child: const Icon(Icons.arrow_back, color: AppColors.ink700, size: 20)),
            ),
            const SizedBox(height: 32),
            const Text('Verify your number', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.ink900)),
            const SizedBox(height: 6),
            const Text.rich(TextSpan(children: [
              TextSpan(text: 'We sent a 4-digit code to '),
              TextSpan(text: '+92 300 1234567', style: TextStyle(fontWeight: FontWeight.w700)),
            ]), style: TextStyle(fontSize: 13, color: AppColors.ink500)),
            const SizedBox(height: 40),
            Row(children: List.generate(4, (i) => Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: TextField(
                  controller: _controllers[i],
                  focusNode: _focusNodes[i],
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  maxLength: 1,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.ink900),
                  decoration: InputDecoration(counterText: '', border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.ink300)), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.brand, width: 1.5))),
                  onChanged: (v) => _onChanged(i, v),
                ),
              ),
            ))),
            const SizedBox(height: 20),
            Center(child: Text.rich(TextSpan(children: [
              const TextSpan(text: "Didn't get code? ", style: TextStyle(fontSize: 12, color: AppColors.ink500)),
              TextSpan(text: 'Resend in 0:42', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.brand)),
            ]))),
            const SizedBox(height: 32),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: _isVerified ? _verify : null,
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.brand, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              child: Text('Verify & Continue', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: _isVerified ? Colors.white : Colors.white54)),
            )),
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.brandLight.withOpacity(0.6), borderRadius: BorderRadius.circular(16)),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.shield, size: 16, color: AppColors.brandDark),
                const SizedBox(width: 8),
                Expanded(child: Text.rich(TextSpan(children: [
                  const TextSpan(text: 'Demo OTP is ', style: TextStyle(fontSize: 12, color: AppColors.brandDark)),
                  TextSpan(text: '1234', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.brandDark)),
                  const TextSpan(text: ' — auto-fills for you in 1 second.', style: TextStyle(fontSize: 12, color: AppColors.brandDark)),
                ]))),
              ]),
            ),
            const SizedBox(height: 24),
          ]),
        ),
      ),
    );
  }
}
