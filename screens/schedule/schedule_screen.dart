import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../services/api_service.dart';
import '../../widgets/shared_widgets.dart';

// SCHEDULE SCREEN — LIVE from backend /schedule
// ============================================================
class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});
  @override State<ScheduleScreen> createState() => _ScheduleScreenState();
}
class _ScheduleScreenState extends State<ScheduleScreen> {
  List<dynamic>? _schedule;
  bool _loading = true;
  String? _error;

  @override void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    setState(() { _loading = true; _error = null; });
    try {
      final data = await ApiService.getSchedule();
      setState(() { _schedule = data; _loading = false; });
    } catch (e) {
      setState(() { _error = 'تعذّر تحميل الجدول.\nتأكد من تشغيل الخادم.'; _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Column(children: [
      const CustomAppBar(title: 'جدول التطعيمات الأردني', showBack: true),
      Expanded(child: _loading
        ? const Center(child: CircularProgressIndicator(color: cPrimary))
        : _error != null
          ? Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Text('😔', style: TextStyle(fontSize: 44)),
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: cInkMid, fontSize: 13), textAlign: TextAlign.center),
              const SizedBox(height: 20),
              GradientButton(label: 'إعادة المحاولة', onTap: _load, icon: Icons.refresh_rounded),
            ])))
          : ListView(padding: const EdgeInsets.all(14), children: [
              Container(margin: const EdgeInsets.only(bottom: 16), padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: cSuccessBg, borderRadius: BorderRadius.circular(12)),
                child: const Text('✅ جميع اللقاحات مجانية في مراكز وزارة الصحة الأردنية — خط المساعدة: 110',
                  style: TextStyle(fontSize: 11, color: cSuccess, fontWeight: FontWeight.w600), textAlign: TextAlign.center)),
              ..._schedule!.map((item) => Container(margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(color: cCard, borderRadius: BorderRadius.circular(16), border: Border.all(color: cLine),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)]),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: const BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
                    child: Row(children: [
                      Text(item['icon'] ?? '💉', style: const TextStyle(fontSize: 20)),
                      const SizedBox(width: 10),
                      Text(item['age'] ?? '', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
                    ])),
                  Padding(padding: const EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: (item['vaccines'] as List).map<Widget>((v) => Padding(padding: const EdgeInsets.only(bottom: 6),
                      child: Row(children: [
                        Container(width: 6, height: 6, decoration: const BoxDecoration(color: cPrimary, shape: BoxShape.circle)),
                        const SizedBox(width: 8),
                        Expanded(child: Text(v.toString(), style: const TextStyle(fontSize: 12, color: cInk, height: 1.4))),
                      ]))).toList())),
                ]))),
            ]),
      ),
    ])),
  );
}

// ============================================================