import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../models/faq.dart';
import '../../widgets/shared_widgets.dart';
import '../booklet/booklet_screen.dart';
import '../chatbot/chatbot_screen.dart';
import '../vaccines/vaccines_screen.dart';

// FAQ SCREEN
// ============================================================
class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});
  @override State<FAQScreen> createState() => _FAQScreenState();
}
class _FAQScreenState extends State<FAQScreen> {
  int _catIndex = 0;
  late List<FaqCategory> _categories;

  @override
  void initState() { super.initState();
    _categories = FaqRepository.instance.getCategories(); }

  void _navigate(int i) {
    switch (i) {
      case 0: Navigator.popUntil(context, (r) => r.isFirst);
      case 1: Navigator.push(context, MaterialPageRoute(builder: (_) => const VaccinesScreen()));
      case 2: Navigator.push(context, MaterialPageRoute(builder: (_) => const BookletScreen()));
      case 4: Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatbotScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = _categories[_catIndex].items;
    return Scaffold(backgroundColor: cBg,
      body: SafeArea(child: Column(children: [
        const CustomAppBar(title: 'الأسئلة الشائعة'),
        Expanded(child: ListView(padding: const EdgeInsets.all(16), children: [
          // Category tabs
          SingleChildScrollView(scrollDirection: Axis.horizontal,
            child: Row(children: List.generate(_categories.length, (i) {
              final active = i == _catIndex;
              final cat = _categories[i];
              return Padding(padding: const EdgeInsets.only(left: 8),
                child: GestureDetector(onTap: () => setState(() => _catIndex = i),
                  child: AnimatedContainer(duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                    decoration: BoxDecoration(gradient: active ? gBrand : null, color: active ? null : cCard,
                      borderRadius: BorderRadius.circular(20), border: Border.all(color: active ? Colors.transparent : cLine),
                      boxShadow: active ? [BoxShadow(color: cPrimary.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 3))] : null),
                    child: Row(children: [
                      Icon(cat.icon, size: 14, color: active ? Colors.white : cInkMid),
                      const SizedBox(width: 6),
                      Text(cat.title, style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: active ? Colors.white : cInkMid)),
                    ]))));
            }))),
          const SizedBox(height: 16),
          for (int i = 0; i < items.length; i++)
            GestureDetector(onTap: () => setState(() => items[i].expanded = !items[i].expanded),
              child: AnimatedContainer(duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(color: cCard, borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: items[i].expanded ? cPrimaryMed : cLine, width: items[i].expanded ? 1.5 : 1),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 3))]),
                child: Column(children: [
                  Padding(padding: const EdgeInsets.all(14), child: Row(children: [
                    Container(width: 28, height: 28,
                      decoration: BoxDecoration(color: items[i].expanded ? cPrimaryLight : cBg, shape: BoxShape.circle),
                      alignment: Alignment.center,
                      child: Icon(items[i].expanded ? Icons.remove_rounded : Icons.add_rounded, size: 14, color: items[i].expanded ? cPrimary : cInkMid)),
                    const SizedBox(width: 10),
                    Expanded(child: Text(items[i].question, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: items[i].expanded ? cPrimary : cInk))),
                  ])),
                  if (items[i].expanded) Padding(padding: const EdgeInsets.fromLTRB(14, 0, 14, 14), child: Column(children: [
                    Container(height: 1, color: cLine), const SizedBox(height: 10),
                    Text(items[i].answer, style: const TextStyle(fontSize: 11.5, color: cInk, height: 1.7)),
                  ])),
                ]))),
          const SizedBox(height: 10),
          // Ask bot CTA
          Container(padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(gradient: gBrandSoft, borderRadius: BorderRadius.circular(14), border: Border.all(color: cPrimaryMed)),
            child: Row(children: [
              GradientCircle(size: 46, gradient: gBrand, child: const Icon(Icons.smart_toy_rounded, color: Colors.white, size: 24)),
              const SizedBox(width: 12),
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('لم تجدي إجابتك؟', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: cInk)),
                SizedBox(height: 3),
                Text('اسألي المساعد الذكي مباشرةً', style: TextStyle(fontSize: 10.5, color: cInkMid)),
              ])),
              GestureDetector(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatbotScreen())),
                child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.circular(10)),
                  child: const Text('اسألي الآن', style: TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.bold)))),
            ])),
        ])),
      ])),
      bottomNavigationBar: BottomNav(activeIndex: 3, onTap: _navigate),
    );
  }
}

// ============================================================