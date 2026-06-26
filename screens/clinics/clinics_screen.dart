import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../services/api_service.dart';
import '../../widgets/shared_widgets.dart';

// CLINICS SCREEN — LIVE from backend /clinics
// ============================================================
class ClinicsScreen extends StatefulWidget {
  const ClinicsScreen({super.key});
  @override State<ClinicsScreen> createState() => _ClinicsScreenState();
}
class _ClinicsScreenState extends State<ClinicsScreen> {
  List<dynamic>? _clinics;
  bool _loading = true;
  String? _error;

  @override void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    setState(() { _loading = true; _error = null; });
    try {
      final data = await ApiService.getClinics();
      setState(() { _clinics = data; _loading = false; });
    } catch (e) {
      setState(() { _error = 'تعذّر تحميل المراكز.'; _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Column(children: [
      const CustomAppBar(title: 'المراكز الصحية القريبة', showBack: true),
      Expanded(child: _loading
        ? const Center(child: CircularProgressIndicator(color: cPrimary))
        : _error != null
          ? Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Text('😔', style: TextStyle(fontSize: 44)),
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: cInkMid)),
              const SizedBox(height: 16),
              GradientButton(label: 'إعادة المحاولة', onTap: _load, icon: Icons.refresh_rounded),
            ]))
          : ListView(padding: const EdgeInsets.all(14), children: [
              Container(margin: const EdgeInsets.only(bottom: 14), padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: cPrimaryLight, borderRadius: BorderRadius.circular(12)),
                child: const Row(children: [
                  Icon(Icons.location_on_rounded, color: cPrimary, size: 18), SizedBox(width: 8),
                  Text('عمّان، الأردن', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: cPrimary)),
                ])),
              ...?_clinics?.map((c) {
                final isAvail = c['available'] as bool;
                return Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: cCard, borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: isAvail ? cSuccess.withValues(alpha: 0.3) : cLine)),
                  child: Row(children: [
                    Container(width: 46, height: 46, decoration: BoxDecoration(color: isAvail ? cSuccessBg : const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)),
                      alignment: Alignment.center, child: const Icon(Icons.local_hospital_outlined, color: cSecondary, size: 22)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(c['name'], style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: cInk)),
                      const SizedBox(height: 3),
                      Text('${c['distance']} • ${c['hours']}', style: const TextStyle(fontSize: 10, color: cInkMid)),
                      Text(c['phone'], style: const TextStyle(fontSize: 10, color: cSecondary)),
                    ])),
                    StatusBadge(label: isAvail ? 'متاح' : 'مزدحم', color: isAvail ? cSuccess : cWarning, bg: isAvail ? cSuccessBg : cWarningBg),
                  ]));
              }),
              const SizedBox(height: 10),
              Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: cErrorBg, borderRadius: BorderRadius.circular(14)),
                child: const Row(children: [
                  Text('🚨', style: TextStyle(fontSize: 22)), SizedBox(width: 10),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('حالة طوارئ؟', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: cError)),
                    Text('اتصل بـ 110 فوراً — خط وزارة الصحة الأردنية', style: TextStyle(fontSize: 11, color: cInk)),
                  ])),
                ])),
            ]),
      ),
    ])),
  );
}

// ============================================================