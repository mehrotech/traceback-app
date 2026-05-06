import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/colors.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _phoneController = TextEditingController();

  @override
  void dispose() { _phoneController.dispose(); super.dispose(); }

  void _sendOtp() {
    final phone = _phoneController.text.replaceAll(RegExp(r'\s'), '');
    if (phone.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter a valid phone number'), backgroundColor: AppColors.alert));
      return;
    }
    context.read<AppState>().navigateTo(AppScreen.otp);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('OTP sent to +92 $phone'), backgroundColor: AppColors.brand));
  }

  void _googleLogin() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Signed in with Google'), backgroundColor: AppColors.brand));
    Future.delayed(const Duration(milliseconds: 600), () {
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
            const SizedBox(height: 16),
            Row(children: [
              Container(
                width: 54, height: 54,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [AppColors.brand, AppColors.brandDark]),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: AppColors.brand.withOpacity(0.55), blurRadius: 24, offset: const Offset(0, 10))],
                ),
                child: const Icon(Icons.my_location, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                RichText(text: const TextSpan(children: [
                  TextSpan(text: 'Trace', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.ink900)),
                  TextSpan(text: 'Back', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.brand)),
                ])),
                const Text('Khoi hui cheezein aur log — wapas ghar tak', style: TextStyle(fontSize: 11, color: AppColors.ink500)),
              ]),
            ]),
            const SizedBox(height: 40),
            const Text('Welcome back 👋', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.ink900)),
            const SizedBox(height: 4),
            const Text('Sign in with your phone to continue', style: TextStyle(fontSize: 13, color: AppColors.ink500)),
            const SizedBox(height: 32),
            const Text('Phone Number', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink700)),
            const SizedBox(height: 8),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              maxLength: 11,
              decoration: InputDecoration(
                hintText: '3XX XXXXXXX',
                prefixIcon: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Text('🇵🇰', style: TextStyle(fontSize: 16)),
                    const SizedBox(width: 8),
                    Text('+92', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.ink700)),
                  ]),
                ),
                prefixIconConstraints: const BoxConstraints(minWidth: 80),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: _sendOtp,
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.brand, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.send, size: 16, color: Colors.white),
                SizedBox(width: 8),
                Text('Send OTP', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
              ]),
            )),
            const SizedBox(height: 20),
            Row(children: [
              Expanded(child: Divider(color: AppColors.ink300.withOpacity(0.6))),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text('OR CONTINUE WITH', style: TextStyle(fontSize: 11, color: AppColors.ink500))),
              Expanded(child: Divider(color: AppColors.ink300.withOpacity(0.6))),
            ]),
            const SizedBox(height: 20),
            SizedBox(width: double.infinity, child: OutlinedButton(
              onPressed: _googleLogin,
              style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Image.network('https://www.gstatic.com/firebasejs/ui/2.0.0/images/auth/google.svg', width: 18, height: 18, errorBuilder: (_, __, ___) => const Icon(Icons.g_mobiledata)),
                const SizedBox(width: 8),
                const Text('Continue with Google', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              ]),
            )),
            const Spacer(),
            Center(child: Text.rich(TextSpan(children: [
              const TextSpan(text: 'By continuing you agree to our ', style: TextStyle(fontSize: 11, color: AppColors.ink500)),
              TextSpan(text: 'Terms', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.brand)),
              const TextSpan(text: ' & ', style: TextStyle(fontSize: 11, color: AppColors.ink500)),
              TextSpan(text: 'Privacy Policy', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.brand)),
            ]))),
            const SizedBox(height: 24),
          ]),
        ),
      ),
    );
  }
}
