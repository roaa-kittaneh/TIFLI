import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../models/vaccine.dart';
import '../../widgets/shared_widgets.dart';
import '../chatbot/chatbot_screen.dart';
import '../clinics/clinics_screen.dart';

// VACCINE DETAIL SCREEN
// ============================================================
class VaccineDetailScreen extends StatelessWidget {
  final VaccineModel vaccine;
  const VaccineDetailScreen({super.key, required this.vaccine});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: cBg,
    body: SafeArea(child: Column(children: [
      CustomAppBar(title: vaccine.name, showBack: true),
      Expanded(child: ListView(padding: const EdgeInsets.all(16), children: [
        // Hero card
        Container(padding: const EdgeInsets.all(16), decoration: const BoxDecoration(gradient: gBrandSoft, borderRadius: BorderRadius.all(Radius.circular(18))),
          child: Row(children: [
            GradientCircle(size: 50, gradient: gBrand, child: const Icon(Icons.vaccines_rounded, color: Colors.white, size: 24)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(vaccine.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: cInk)),
              const SizedBox(height: 4),
              Text(vaccine.dateLabel, style: const TextStyle(fontSize: 10.5, color: cInkMid)),
            ])),
            StatusBadge(label: vaccine.statusLabel, color: vaccine.statusColor, bg: vaccine.statusBg),
          ])),
        const SizedBox(height: 14),
        _infoBlock(icon: Icons.coronavirus_outlined, iconColor: cPrimary, bgColor: cPrimaryLight, title: 'يحمي من', body: vaccine.disease),
        const SizedBox(height: 10),
        _infoBlock(icon: Icons.shield_outlined, iconColor: cSecondary, bgColor: cSecLight, title: 'لماذا هو مهم؟', body: vaccine.protects),
        const SizedBox(height: 10),
        _infoBlock(icon: Icons.calendar_today_outlined, iconColor: cSuccess, bgColor: cSuccessBg, title: 'جدول الجرعات', body: vaccine.schedule),
        const SizedBox(height: 10),
        // Status/date alert
        Container(padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: vaccine.statusBg, borderRadius: BorderRadius.circular(14), border: Border(right: BorderSide(color: vaccine.statusColor, width: 4))),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(vaccine.statusIcon, color: vaccine.statusColor, size: 20), const SizedBox(width: 10),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(vaccine.status == VaccineStatus.done ? 'حالة المطعوم' : 'آخر موعد للإعطاء',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: vaccine.statusColor)),
              const SizedBox(height: 5),
              Text(vaccine.lastDateNote, style: const TextStyle(fontSize: 11.5, color: cInk, height: 1.5)),
            ])),
          ])),
        const SizedBox(height: 10),
        // Grace period
        Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: cCard, borderRadius: BorderRadius.circular(14), border: Border.all(color: cSecLight),
          boxShadow: [BoxShadow(color: cSecondary.withValues(alpha: 0.07), blurRadius: 10, offset: const Offset(0, 3))]),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              GradientCircle(size: 34, gradient: gBrand, child: const Icon(Icons.timer_outlined, color: Colors.white, size: 17)),
              const SizedBox(width: 10),
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('الفترة المسموحة', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: cInk)),
                Text('هل يمكن أخذه بعد الموعد؟', style: TextStyle(fontSize: 10, color: cInkMid)),
              ]),
            ]),
            const SizedBox(height: 10), Container(height: 1, color: cLine), const SizedBox(height: 10),
            Text(vaccine.graceInfo, style: const TextStyle(fontSize: 11.5, color: cInk, height: 1.7)),
          ])),
        const SizedBox(height: 18),
        // Ask AI
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatbotScreen(initialMessage: 'أخبريني عن تطعيم ${vaccine.name}'))),
          child: Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.circular(14)),
            child: Row(children: [
              const Text('👩‍⚕️', style: TextStyle(fontSize: 22)), const SizedBox(width: 10),
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('اسألي د. لينا عن هذا التطعيم', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white)),
                Text('احصلي على معلومات تفصيلية من المساعدة الذكية', style: TextStyle(fontSize: 10, color: Colors.white70)),
              ])),
              const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 14),
            ]))),
        if (vaccine.status != VaccineStatus.done) ...[
          const SizedBox(height: 12),
          GradientButton(label: 'احجز موعداً', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ClinicsScreen())), icon: Icons.calendar_today_rounded),
        ],
        const SizedBox(height: 8),
      ])),
    ])),
  );

  static Widget _infoBlock({required IconData icon, required Color iconColor, required Color bgColor, required String title, required String body}) =>
    Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(14)),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        IconBox(icon: icon, iconColor: iconColor, bgColor: Colors.transparent, size: 28, iconSize: 22),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: iconColor)),
          const SizedBox(height: 4),
          Text(body, style: const TextStyle(fontSize: 11.5, color: cInk, height: 1.6)),
        ])),
      ]));
}

// ============================================================