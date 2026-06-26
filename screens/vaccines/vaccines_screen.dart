import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../models/vaccine.dart';
import '../../widgets/shared_widgets.dart';
import '../booklet/booklet_screen.dart';
import '../chatbot/chatbot_screen.dart';
import '../faq/faq_screen.dart';
import 'vaccine_detail_screen.dart';
import 'vaccine_widgets.dart';

// VACCINES SCREEN
// ============================================================
class VaccinesScreen extends StatefulWidget {
  const VaccinesScreen({super.key});
  @override State<VaccinesScreen> createState() => _VaccinesScreenState();
}
class _VaccinesScreenState extends State<VaccinesScreen> {
  int _tabIndex = 0;
  static const _tabs = [
    (label: 'حسب العمر', icon: Icons.timeline_rounded,             status: null as VaccineStatus?),
    (label: 'مكتملة',   icon: Icons.check_circle_outline_rounded,  status: VaccineStatus.done as VaccineStatus?),
    (label: 'قادمة',    icon: Icons.schedule_rounded,              status: VaccineStatus.upcoming as VaccineStatus?),
    (label: 'متأخرة',   icon: Icons.warning_amber_rounded,         status: VaccineStatus.late as VaccineStatus?),
  ];

  int _count(VaccineStatus s) => VaccineRepository.instance.getAll().where((v) => v.status == s).length;

  void _navigate(int i) {
    switch (i) {
      case 0: Navigator.popUntil(context, (r) => r.isFirst);
      case 2: Navigator.push(context, MaterialPageRoute(builder: (_) => const BookletScreen()));
      case 3: Navigator.push(context, MaterialPageRoute(builder: (_) => const FAQScreen()));
      case 4: Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatbotScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: cBg,
      body: SafeArea(child: Column(children: [
        _buildHeader(),
        _buildTabs(),
        Expanded(child: _tabIndex == 0 ? _buildAgeGroupedList() : _buildFilteredList(_tabs[_tabIndex].status!)),
      ])),
      bottomNavigationBar: BottomNav(activeIndex: 1, onTap: _navigate),
    );
  }

  Widget _buildHeader() {
    final done = _count(VaccineStatus.done);
    final upcoming = _count(VaccineStatus.upcoming);
    final late = _count(VaccineStatus.late);
    return Container(padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
      decoration: const BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.vertical(bottom: Radius.circular(28))),
      child: Stack(children: [
        Positioned(top: -20, left: -20, child: Container(width: 90, height: 90, decoration: BoxDecoration(color: cSecondary.withValues(alpha: 0.2), shape: BoxShape.circle))),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            GestureDetector(onTap: () => Navigator.pop(context),
              child: Container(width: 36, height: 36, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), shape: BoxShape.circle), alignment: Alignment.center,
                child: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 16))),
            const SizedBox(width: 12),
            const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('جدول المطاعيم', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              Text('سارة أحمد — ٦ أشهر', style: TextStyle(fontSize: 11, color: Colors.white70)),
            ]),
          ]),
          const SizedBox(height: 16),
          Row(children: [
            StatCard(value: '$done',     label: 'مكتملة', icon: Icons.check_circle_rounded,    cardColor: cSuccess),
            const SizedBox(width: 8),
            StatCard(value: '$upcoming', label: 'قادمة',  icon: Icons.schedule_rounded,         cardColor: cPrimary),
            const SizedBox(width: 8),
            StatCard(value: '$late',     label: 'متأخرة', icon: Icons.warning_amber_rounded,    cardColor: cError),
          ]),
        ]),
      ]));
  }

  Widget _buildTabs() => Container(color: cCard, padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
    child: Row(children: List.generate(_tabs.length, (i) {
      final active = i == _tabIndex;
      return Expanded(child: GestureDetector(onTap: () => setState(() => _tabIndex = i),
        child: AnimatedContainer(duration: const Duration(milliseconds: 200),
          margin: EdgeInsets.only(left: i > 0 ? 6 : 0), padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(gradient: active ? gBrand : null, color: active ? null : cBg, borderRadius: BorderRadius.circular(10)),
          child: Column(children: [
            Icon(_tabs[i].icon, size: 15, color: active ? Colors.white : cInkMid),
            const SizedBox(height: 3),
            Text(_tabs[i].label, style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.bold, color: active ? Colors.white : cInkMid)),
          ]))));
    })));

  Widget _buildAgeGroupedList() {
    final grouped = VaccineRepository.instance.getGroupedByAge();
    const childAgeGroup = '٦ أشهر';
    return ListView(padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: grouped.entries.map((entry) {
        final isCurrent = entry.key == childAgeGroup;
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(margin: const EdgeInsets.only(bottom: 10), child: Row(children: [
            Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: cPrimary.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 3))]),
              child: Row(children: [
                Icon(isCurrent ? Icons.my_location_rounded : Icons.schedule_rounded, size: 12, color: Colors.white),
                const SizedBox(width: 5),
                Text(entry.key, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Colors.white)),
                if (isCurrent) ...[
                  const SizedBox(width: 6),
                  Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.25), borderRadius: BorderRadius.circular(10)),
                    child: const Text('عمر سارة الآن', style: TextStyle(fontSize: 9, color: Colors.white))),
                ],
              ])),
            const SizedBox(width: 10),
            Expanded(child: Container(height: 1, color: cLine)),
          ])),
          ...entry.value.map((v) => Padding(padding: const EdgeInsets.only(bottom: 10),
            child: VaccineCard(vaccine: v, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => VaccineDetailScreen(vaccine: v)))))),
          const SizedBox(height: 6),
        ]);
      }).toList());
  }

  Widget _buildFilteredList(VaccineStatus status) {
    final vaccines = VaccineRepository.instance.getByStatus(status);
    if (vaccines.isEmpty) return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.check_circle_outline_rounded, size: 48, color: cPrimaryMed),
      const SizedBox(height: 12),
      const Text('لا توجد مطاعيم في هذه الفئة', style: TextStyle(fontSize: 13, color: cInkMid)),
    ]));
    return ListView.builder(padding: const EdgeInsets.fromLTRB(16, 14, 16, 24), itemCount: vaccines.length,
      itemBuilder: (_, i) => Padding(padding: const EdgeInsets.only(bottom: 10),
        child: VaccineCard(vaccine: vaccines[i], onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => VaccineDetailScreen(vaccine: vaccines[i]))))));
  }
}
