import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../widgets/shared_widgets.dart';
import '../home/home_screen.dart';
import 'forgot_password_screen.dart';
import 'signup_screen.dart';

// AUTH SCREENS
// ============================================================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
  bool _loading = false;

 void _login() async {
    setState(() => _loading = true);
    
    // Give the loading animation a brief moment to render cleanly
    await Future.delayed(const Duration(milliseconds: 300));
    
    if (!mounted) return;
    
    // Push directly to the home screen
    Navigator.pushReplacement(
      context, 
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
    
    setState(() => _loading = false);
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: cBg,
    body: Column(children: [
      Container(width: double.infinity, padding: const EdgeInsets.fromLTRB(24, 56, 24, 32),
        decoration: const BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.vertical(bottom: Radius.circular(36))),
        child: Column(children: [
          GradientCircle(size: 76, gradient: LinearGradient(colors: [Colors.white.withValues(alpha: 0.25), Colors.white.withValues(alpha: 0.1)]),
            child: const Icon(Icons.child_care_rounded, color: Colors.white, size: 38)),
          const SizedBox(height: 14),
          const Text('SmartCare Jordan', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 4),
          const Text('تتبع تطعيمات طفلك بسهولة ويسر', style: TextStyle(fontSize: 12, color: Colors.white70)),
        ])),
      Expanded(child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
        child: Column(children: [
          const Text('تسجيل الدخول', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: cInk)),
          const SizedBox(height: 4),
          const Text('أدخلي بياناتك للمتابعة', style: TextStyle(fontSize: 12, color: cInkMid)),
          const SizedBox(height: 22),
          Container(padding: const EdgeInsets.all(20), decoration: cardDecoration(elevated: true),
            child: Column(children: [
              const AppTextField(label: 'البريد الإلكتروني', hint: 'example@email.com', keyboardType: TextInputType.emailAddress, prefixIcon: Icons.email_outlined),
              const AppTextField(label: 'كلمة المرور', hint: '••••••••', obscure: true, prefixIcon: Icons.lock_outline),
              Align(alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgotPasswordScreen())),
                  child: const Text('نسيت كلمة المرور؟', style: TextStyle(fontSize: 10.5, color: cPrimary, fontWeight: FontWeight.bold)))),
              const SizedBox(height: 18),
              GradientButton(label: 'تسجيل الدخول', onTap: _login, loading: _loading, icon: Icons.login_rounded),
            ])),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Expanded(child: Container(height: 1, color: cLine)),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text('أو', style: TextStyle(fontSize: 11, color: cInkLight))),
            Expanded(child: Container(height: 1, color: cLine)),
          ]),
          const SizedBox(height: 16),
          OutlinedAppButton(label: 'إنشاء حساب جديد', icon: Icons.person_add_outlined,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignupScreen()))),
          const SizedBox(height: 12),
          GestureDetector(onTap: _login,
            child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 13),
              decoration: BoxDecoration(color: cSecLight, borderRadius: BorderRadius.circular(13), border: Border.all(color: cSecondary.withValues(alpha: 0.4))),
              alignment: Alignment.center,
              child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.visibility_outlined, size: 16, color: cSecondary),
                SizedBox(width: 8),
                Text('المتابعة كزائر', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: cSecondary)),
              ]))),
        ]),
      )),
    ]),
  );
}