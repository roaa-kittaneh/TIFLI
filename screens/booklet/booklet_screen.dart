import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../widgets/shared_widgets.dart';
import '../chatbot/chatbot_screen.dart';
import '../faq/faq_screen.dart';
import '../vaccines/vaccines_screen.dart';

// BOOKLET SCREEN
// ============================================================
class BookletEntry {
  final String name, date, location, doctor;
  const BookletEntry(this.name, this.date, this.location, this.doctor);
}

class BookletScreen extends StatelessWidget {
  const BookletScreen({super.key});
  static const _entries = [
    BookletEntry('BCG — السل',                    '١٥ فبراير ٢٠٢٦', 'مركز صحي عمّان', 'د. خالد المطيري'),
    BookletEntry('الكبد الوبائي ب — ج١',          '١٥ فبراير ٢٠٢٦', 'مركز صحي عمّان', 'د. خالد المطيري'),
    BookletEntry('شلل الأطفال — ج١',              '١٥ فبراير ٢٠٢٦', 'مركز صحي عمّان', 'د. خالد المطيري'),
    BookletEntry('السعال الديكي — ج١',            '١٥ فبراير ٢٠٢٦', 'مركز صحي عمّان', 'د. خالد المطيري'),
    BookletEntry('السعال الديكي — ج٢',            '١٥ إبريل ٢٠٢٦',  'مركز صحي الوسط', 'د. أميرة سالم'),
    BookletEntry('شلل الأطفال — ج٢',              '١٥ إبريل ٢٠٢٦',  'مركز صحي الوسط', 'د. أميرة سالم'),
  ];

  void _navigate(BuildContext ctx, int i) {
    switch (i) {
      case 0: Navigator.popUntil(ctx, (r) => r.isFirst);
      case 1: Navigator.push(ctx, MaterialPageRoute(builder: (_) => const VaccinesScreen()));
      case 3: Navigator.push(ctx, MaterialPageRoute(builder: (_) => const FAQScreen()));
      case 4: Navigator.push(ctx, MaterialPageRoute(builder: (_) => const ChatbotScreen()));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: cBg,
    body: SafeArea(child: Column(children: [
      const CustomAppBar(title: 'الدفتر الرقمي'),
      Expanded(child: ListView(padding: const EdgeInsets.all(16), children: [
        // Cover card
        Container(padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
          decoration: const BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.all(Radius.circular(20))),
          child: Column(children: [
            GradientCircle(size: 64, gradient: LinearGradient(colors: [Colors.white.withValues(alpha: 0.25), Colors.white.withValues(alpha: 0.1)]),
              child: const Icon(Icons.menu_book_rounded, color: Colors.white, size: 34)),
            const SizedBox(height: 12),
            const Text('دفتر تطعيمات', style: TextStyle(fontSize: 13, color: Colors.white70)),
            const Text('سارة أحمد', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 6),
            Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
              child: const Text('آخر تحديث: يوليو ٢٠٢٦', style: TextStyle(fontSize: 10, color: Colors.white))),
          ])),
        const SizedBox(height: 16),
        // Stats row
        Row(children: [
          _bStat('6', 'مكتملة', cSuccess, cSuccessBg),
          const SizedBox(width: 10),
          _bStat('2', 'قادمة', cPrimary, cPrimaryLight),
          const SizedBox(width: 10),
          _bStat('1', 'متأخرة', cError, cErrorBg),
        ]),
        const SizedBox(height: 18),
        const SectionHeader(title: 'سجل المطاعيم الموثّق'),
        for (final e in _entries) ...[
          Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
            decoration: cardDecoration(),
            child: Row(children: [
              GradientCircle(size: 38, gradient: gBrand, child: const Icon(Icons.vaccines_rounded, color: Colors.white, size: 18)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(e.name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: cInk)),
                const SizedBox(height: 3),
                Text('${e.date} — ${e.location}', style: const TextStyle(fontSize: 10, color: cInkMid)),
                Text('د. ${e.doctor}', style: const TextStyle(fontSize: 10, color: cSecondary)),
              ])),
              const StatusBadge(label: 'مكتمل', color: cSuccess, bg: cSuccessBg),
            ])),
        ],
      ])),
    ])),
    bottomNavigationBar: BottomNav(activeIndex: 2, onTap: (i) => _navigate(context, i)),
  );

  static Widget _bStat(String v, String l, Color c, Color bg) => Expanded(child: Container(
    padding: const EdgeInsets.symmetric(vertical: 12),
    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14), border: Border.all(color: c.withValues(alpha: 0.3))),
    child: Column(children: [
      Text(v, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: c)),
      Text(l, style: TextStyle(fontSize: 10, color: c)),
    ])));
}

// ============================================================