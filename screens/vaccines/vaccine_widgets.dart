import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../models/vaccine.dart';
import '../../widgets/shared_widgets.dart';

class StatCard extends StatelessWidget {
  final String value, label; final IconData icon; final Color cardColor;
  const StatCard({super.key, required this.value, required this.label, required this.icon, required this.cardColor});
  @override
  Widget build(BuildContext context) => Expanded(child: Container(
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
    decoration: BoxDecoration(color: cardColor.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white.withValues(alpha: 0.2))),
    child: Row(children: [
      Icon(icon, color: Colors.white, size: 16), const SizedBox(width: 7),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        Text(label, style: TextStyle(fontSize: 9.5, color: Colors.white.withValues(alpha: 0.8))),
      ]),
    ])));
}

class VaccineCard extends StatelessWidget {
  final VaccineModel vaccine; final VoidCallback onTap;
  const VaccineCard({super.key, required this.vaccine, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDone = vaccine.status == VaccineStatus.done;
    return GestureDetector(onTap: onTap, child: Container(
      decoration: BoxDecoration(color: cCard, borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: vaccine.statusColor.withValues(alpha: 0.1), blurRadius: 14, offset: const Offset(0, 4))]),
      child: Row(children: [
        Container(width: 5, height: 76, decoration: BoxDecoration(color: vaccine.statusColor, borderRadius: const BorderRadius.horizontal(right: Radius.circular(5)))),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Container(width: 44, height: 44, decoration: BoxDecoration(color: vaccine.statusBg, shape: BoxShape.circle),
            alignment: Alignment.center, child: Icon(vaccine.statusIcon, color: vaccine.statusColor, size: 22))),
        Expanded(child: Padding(padding: const EdgeInsets.symmetric(vertical: 14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(vaccine.name, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: isDone ? cInkMid : cInk,
            decoration: isDone ? TextDecoration.lineThrough : null, decorationColor: cInkMid, decorationThickness: 1.5)),
          const SizedBox(height: 4),
          Row(children: [
            Icon(isDone ? Icons.check_circle_outline_rounded : Icons.calendar_today_outlined, size: 11, color: cInkLight),
            const SizedBox(width: 4),
            Text(vaccine.dateLabel, style: const TextStyle(fontSize: 10.5, color: cInkMid)),
          ]),
        ]))),
        Padding(padding: const EdgeInsets.only(left: 12), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          StatusBadge(label: vaccine.statusLabel, color: vaccine.statusColor, bg: vaccine.statusBg),
          const SizedBox(height: 6),
          Icon(Icons.chevron_left_rounded, size: 16, color: vaccine.statusColor.withValues(alpha: 0.5)),
        ])),
        const SizedBox(width: 8),
      ]),
    ));
  }
}

// ============================================================