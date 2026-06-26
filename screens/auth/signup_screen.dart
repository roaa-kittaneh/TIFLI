import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../services/api_service.dart';
import '../../widgets/shared_widgets.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameCtrl = TextEditingController();
  bool _saving = false;
  String? _error;

  Future<void> _createAccount() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      setState(() => _error = 'يرجى إدخال اسم الطفل');
      return;
    }
    setState(() { _saving = true; _error = null; });
    try {
      await ApiService.saveChild(name: name, ageMonths: 6, weightKg: 7.2, heightCm: 65);
      if (!mounted) return;
      Navigator.pop(context);
    } on ApiException catch (e) {
      setState(() { _error = e.message; _saving = false; });
    } catch (_) {
      setState(() { _error = 'تعذّر حفظ البيانات. حاولي مجدداً.'; _saving = false; });
    }
  }

  @override void dispose() { _nameCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: cBg,
    body: SafeArea(child: SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(children: [
        Align(alignment: Alignment.centerRight,
          child: GestureDetector(onTap: () => Navigator.pop(context),
            child: Container(width: 34, height: 34, decoration: BoxDecoration(color: cPrimaryLight, borderRadius: BorderRadius.circular(10)),
              alignment: Alignment.center, child: const Icon(Icons.arrow_forward_ios, size: 14, color: cPrimary)))),
        const SizedBox(height: 16),
        const Text('إنشاء حساب جديد', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: cInk)),
        const SizedBox(height: 5),
        const Text('ابدئي رحلة رعاية طفلك معنا', style: TextStyle(fontSize: 12, color: cInkMid)),
        const SizedBox(height: 24),
        Container(padding: const EdgeInsets.all(20), decoration: cardDecoration(elevated: true),
          child: Column(children: [
            const AppTextField(label: 'الاسم الكامل', hint: 'مثال: نورة أحمد', prefixIcon: Icons.person_outline),
            AppTextField(label: 'اسم الطفل', hint: 'مثال: سارة أحمد', prefixIcon: Icons.child_care_outlined, controller: _nameCtrl),
            const AppTextField(label: 'البريد الإلكتروني', hint: 'example@email.com', keyboardType: TextInputType.emailAddress, prefixIcon: Icons.email_outlined),
            const AppTextField(label: 'رقم الجوال', hint: '07XXXXXXXX', keyboardType: TextInputType.phone, prefixIcon: Icons.phone_outlined),
            const AppTextField(label: 'كلمة المرور', hint: '••••••••', obscure: true, prefixIcon: Icons.lock_outline),
            const SizedBox(height: 4),
            Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: cSecLight, borderRadius: BorderRadius.circular(10)),
              child: const Row(children: [
                Icon(Icons.info_outline, size: 16, color: cSecondary), SizedBox(width: 8),
                Expanded(child: Text('سنرسل تذكيرات مواعيد المطاعيم قبل يومين من كل موعد.',
                  style: TextStyle(fontSize: 10, color: cSecondary, height: 1.4))),
              ])),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(_error!, style: const TextStyle(fontSize: 11, color: cError), textAlign: TextAlign.center),
            ],
            const SizedBox(height: 16),
            GradientButton(label: 'إنشاء الحساب', onTap: _createAccount, loading: _saving, icon: Icons.check_rounded),
          ])),
        const SizedBox(height: 16),
        GestureDetector(onTap: () => Navigator.pop(context),
          child: const Text.rich(TextSpan(
            text: 'عندك حساب بالفعل؟\n', style: TextStyle(fontSize: 12, color: cInkMid),
            children: [TextSpan(text: 'تسجيل الدخول ›', style: TextStyle(color: cPrimary, fontWeight: FontWeight.bold))]))),
        const SizedBox(height: 20),
      ]),
    )),
  );
}

// ============================================================