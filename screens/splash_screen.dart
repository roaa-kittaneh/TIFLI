import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../services/api_service.dart';
import '../widgets/shared_widgets.dart';
import 'auth/login_screen.dart';

// SPLASH SCREEN
// ============================================================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fade, _scale;
  bool _backendOnline = false;
  bool _aiEnabled = false;

  @override
  void initState() {
    super.initState();
    _ctrl  = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _fade  = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _scale = Tween<double>(begin: 0.8, end: 1.0).animate(CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));
    _ctrl.forward();
    _boot();
  }

  Future<void> _boot() async {
    final health = await ApiService.getHealth();
    if (mounted) {
      setState(() {
        _backendOnline = health != null && health['status'] == 'online';
        _aiEnabled = health?['ai_enabled'] == true;
      });
    }
    await Future.delayed(const Duration(seconds: 2, milliseconds: 200));
    if (mounted) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
    }
  }

  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(gradient: gBrand),
      child: FadeTransition(opacity: _fade, child: ScaleTransition(scale: _scale, child: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          GradientCircle(size: 90, gradient: LinearGradient(colors: [Colors.white.withValues(alpha: 0.3), Colors.white.withValues(alpha: 0.1)]),
            child: const Icon(Icons.child_care_rounded, color: Colors.white, size: 50)),
          const SizedBox(height: 20),
          const Text('SmartCare Jordan', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.0)),
          const SizedBox(height: 6),
          const Text('رعاية ذكية لتطعيمات طفلك', style: TextStyle(fontSize: 13, color: Colors.white70)),
          const SizedBox(height: 12),
          Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(
              _backendOnline ? Icons.cloud_done_rounded : Icons.cloud_off_rounded,
              color: _backendOnline ? cSuccessBg : Colors.white70,
              size: 14,
            ),
            const SizedBox(width: 6),
            Text(
              _backendOnline
                  ? (_aiEnabled ? 'الخادم متصل • د. لينا جاهزة' : 'الخادم متصل • المساعد غير مفعّل')
                  : 'وضع بدون اتصال',
              style: TextStyle(fontSize: 11, color: _backendOnline ? cSuccessBg : Colors.white70),
            ),
          ]),
          const SizedBox(height: 18),
          const SizedBox(width: 28, height: 28, child: CircularProgressIndicator(color: Colors.white70, strokeWidth: 2)),
        ]),
      ))),
    ),
  );
}

// ============================================================