import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../widgets/shared_widgets.dart';
import '../booklet/booklet_screen.dart';
import '../chatbot/chatbot_screen.dart';
import '../clinics/clinics_screen.dart';
import '../faq/faq_screen.dart';
import '../vaccines/vaccines_screen.dart';
import 'home_widgets.dart';

// HOME SCREEN
// ============================================================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _navigate(BuildContext context, int i) {
    switch (i) {
      case 1: Navigator.push(context, MaterialPageRoute(builder: (_) => const VaccinesScreen()));
      case 2: Navigator.push(context, MaterialPageRoute(builder: (_) => const BookletScreen()));
      case 3: Navigator.push(context, MaterialPageRoute(builder: (_) => const FAQScreen()));
      case 4: Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatbotScreen()));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: cBg,
    body: SafeArea(child: Column(children: [
      _buildHeroHeader(context),
      Expanded(child: ListView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 24), children: [
        Transform.translate(offset: const Offset(0, -24), child: const ChildCard()),
        const SizedBox(height: 2),
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ClinicsScreen())),
          child: const NextVaccineAlert(vaccineName: 'السعال الديكي — الجرعة ٣', date: '١٢ يوليو ٢٠٢٦', daysLeft: '٢٣')),
        const SizedBox(height: 16),
        const VaccineProgressTracker(done: 6, total: 10),
        const SizedBox(height: 20),
        quickActionsRow(context),
        const SizedBox(height: 20),
        SectionHeader(title: 'جدول التطعيمات',
          actionLabel: 'عرض الكل',
          onAction: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const VaccinesScreen()))),
        const VaccineCalendarWidget(),
        const SizedBox(height: 16),
        aiPromoCard(context),
      ])),
    ])),
    bottomNavigationBar: BottomNav(activeIndex: 0, onTap: (i) => _navigate(context, i)),
  );

  Widget _buildHeroHeader(BuildContext context) => Container(
    color: cPrimaryDark,
    child: Stack(clipBehavior: Clip.hardEdge, children: [
      Positioned(top: -45, left: -45, child: _decoCircle(160, cPrimary, 0.22)),
      Positioned(top: 30, left: 60, child: _decoCircle(70, cSecondary, 0.18)),
      Positioned(top: -10, right: 40, child: _decoCircle(50, cPrimaryMed, 0.15)),
      Positioned(bottom: -50, right: -30, child: Container(width: 140, height: 140,
        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: cPrimary.withValues(alpha: 0.15), width: 22)))),
      Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 38), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Row(children: [
            _headerBtn(icon: Icons.person_outline_rounded, onTap: () {}),
            const SizedBox(width: 8),
            _headerBtnBadge(),
          ]),
          Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: cPrimary.withValues(alpha: 0.22), borderRadius: BorderRadius.circular(20), border: Border.all(color: cPrimary.withValues(alpha: 0.3))),
            child: Row(children: const [Icon(Icons.wb_sunny_outlined, size: 11, color: cPrimaryMed), SizedBox(width: 5), Text('صباح الخير', style: TextStyle(fontSize: 11, color: cPrimaryMed))])),
        ]),
        const SizedBox(height: 18),
        const Text('أهلاً، أم سارة', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 0.3)),
        const SizedBox(height: 5),
        Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(color: cSecondary.withValues(alpha: 0.28), borderRadius: BorderRadius.circular(10)),
          child: Row(mainAxisSize: MainAxisSize.min, children: const [Icon(Icons.child_care_rounded, size: 11, color: cPrimaryMed), SizedBox(width: 4), Text('سارة • ٦ أشهر', style: TextStyle(fontSize: 11, color: cPrimaryMed))])),
      ])),
    ]),
  );

  static Widget _decoCircle(double size, Color color, double opacity) =>
    Container(width: size, height: size, decoration: BoxDecoration(color: color.withValues(alpha: opacity), shape: BoxShape.circle));

  static Widget _headerBtn({required IconData icon, required VoidCallback onTap}) =>
    GestureDetector(onTap: onTap, child: Container(width: 38, height: 38,
      decoration: BoxDecoration(color: cPrimary.withValues(alpha: 0.2), shape: BoxShape.circle, border: Border.all(color: cPrimary.withValues(alpha: 0.3))),
      alignment: Alignment.center, child: Icon(icon, color: Colors.white, size: 18)));

  static Widget _headerBtnBadge() => Stack(children: [
    Container(width: 38, height: 38,
      decoration: BoxDecoration(color: cPrimary.withValues(alpha: 0.2), shape: BoxShape.circle, border: Border.all(color: cPrimary.withValues(alpha: 0.3))),
      alignment: Alignment.center, child: const Icon(Icons.notifications_outlined, color: Colors.white, size: 18)),
    Positioned(top: 7, left: 7, child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFFD4A843), shape: BoxShape.circle))),
  ]);
}