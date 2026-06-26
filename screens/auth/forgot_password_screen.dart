import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../widgets/shared_widgets.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: cBg,
    body: SafeArea(child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(children: [
        Align(alignment: Alignment.centerRight,
          child: GestureDetector(onTap: () => Navigator.pop(context),
            child: Container(width: 34, height: 34, decoration: BoxDecoration(color: cPrimaryLight, borderRadius: BorderRadius.circular(10)),
              alignment: Alignment.center, child: const Icon(Icons.arrow_forward_ios, size: 14, color: cPrimary)))),
        const SizedBox(height: 24),
        GradientCircle(size: 72, gradient: gBrandSoft, child: const Icon(Icons.key_outlined, color: cPrimary, size: 34)),
        const SizedBox(height: 16),
        const Text('استعادة كلمة المرور', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: cInk)),
        const SizedBox(height: 6),
        const Text('أدخلي بريدك الإلكتروني وسنرسل لك رمز إعادة التعيين',
          textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: cInkMid, height: 1.5)),
        const SizedBox(height: 28),
        const AppTextField(label: 'البريد الإلكتروني', hint: 'example@email.com', keyboardType: TextInputType.emailAddress, prefixIcon: Icons.email_outlined),
        const SizedBox(height: 6),
        GradientButton(label: 'إرسال رمز التحقق', onTap: () => Navigator.pop(context), icon: Icons.send_rounded),
      ]),
    )),
  );
}