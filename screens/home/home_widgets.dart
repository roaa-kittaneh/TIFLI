import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../models/vaccine.dart';
import '../../widgets/shared_widgets.dart';
import '../chatbot/chatbot_screen.dart';
import '../clinics/clinics_screen.dart';
import '../schedule/schedule_screen.dart';
import '../vaccines/vaccines_screen.dart';

// ─── Child card ─────────────────────────────────────────────────────────────
class ChildCard extends StatelessWidget {
  const ChildCard({super.key});
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(color: cCard, borderRadius: BorderRadius.circular(20),
      boxShadow: [BoxShadow(color: cPrimaryDark.withValues(alpha: 0.12), blurRadius: 24, offset: const Offset(0, 8))]),
    child: Row(children: [
      Container(width: 5, height: 80, decoration: const BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.horizontal(right: Radius.circular(4)))),
      const SizedBox(width: 14),
      GradientCircle(size: 48, gradient: gBrand, child: const Icon(Icons.child_care_rounded, color: Colors.white, size: 24)),
      const SizedBox(width: 12),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('سارة أحمد', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: cInk)),
        SizedBox(height: 4),
        Text('٦ أشهر', style: TextStyle(fontSize: 11, color: cPrimary, fontWeight: FontWeight.w600)),
        SizedBox(height: 3),
        Text('الوزن: ٧.٢ كغ  ·  الطول: ٦٥ سم', style: TextStyle(fontSize: 11, color: cInkMid)),
      ])),
      Column(children: [
        Stack(alignment: Alignment.center, children: [
          SizedBox(width: 44, height: 44, child: CircularProgressIndicator(value: 0.6, strokeWidth: 5, backgroundColor: cPrimaryLight, valueColor: AlwaysStoppedAnimation<Color>(cPrimary))),
          const Text('6/10', style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.bold, color: cInk)),
        ]),
        const SizedBox(height: 2),
        const Text('تطعيمات', style: TextStyle(fontSize: 9, color: cInkMid)),
      ]),
      const SizedBox(width: 12),
      const Icon(Icons.chevron_left_rounded, color: cPrimaryMed, size: 18),
      const SizedBox(width: 8),
    ]),
  );
}

// ─── Next vaccine alert ──────────────────────────────────────────────────────
class NextVaccineAlert extends StatelessWidget {
  final String vaccineName, date, daysLeft;
  const NextVaccineAlert({super.key, required this.vaccineName, required this.date, required this.daysLeft});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(0, 0, 14, 0),
    decoration: BoxDecoration(color: cCard, borderRadius: BorderRadius.circular(16), border: Border.all(color: cLine),
      boxShadow: [BoxShadow(color: cPrimaryDark.withValues(alpha: 0.07), blurRadius: 14, offset: const Offset(0, 4))]),
    child: Row(children: [
      Container(width: 52, height: 64, decoration: const BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.horizontal(right: Radius.circular(12))),
        alignment: Alignment.center, child: const Icon(Icons.alarm_rounded, color: Colors.white, size: 24)),
      const SizedBox(width: 14),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(color: cPrimaryLight, borderRadius: BorderRadius.circular(6)),
          child: const Text('موعد مطعوم قادم', style: TextStyle(fontSize: 9.5, color: cPrimary, fontWeight: FontWeight.bold))),
        const SizedBox(height: 5),
        Text(vaccineName, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: cInk)),
        const SizedBox(height: 3),
        Text(date, style: const TextStyle(fontSize: 10.5, color: cInkMid)),
      ])),
      Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(gradient: gBrandSoft, borderRadius: BorderRadius.circular(10), border: Border.all(color: cPrimaryMed)),
          child: Column(children: [
            Text(daysLeft, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: cPrimaryDark)),
            const Text('يوم', style: TextStyle(fontSize: 9, color: cInkMid)),
          ])),
      ]),
    ]),
  );
}

// ─── Vaccine progress tracker ────────────────────────────────────────────────
class VaccineProgressTracker extends StatelessWidget {
  final int done, total;
  const VaccineProgressTracker({super.key, this.done = 6, this.total = 10});

  static const _milestones = [
    (label: 'الولادة', done: true,  current: false),
    (label: 'شهرين',  done: true,  current: false),
    (label: '٤ أشهر', done: true,  current: false),
    (label: '٦ أشهر', done: false, current: true),
    (label: '٩ أشهر', done: false, current: false),
    (label: '١٢ شهر', done: false, current: false),
    (label: '١٨ شهر', done: false, current: false),
  ];

  @override
  Widget build(BuildContext context) {
    final pct = done / total;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: cCard, borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: cPrimaryDark.withValues(alpha: 0.08), blurRadius: 16, offset: const Offset(0, 5))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('تتبع التطعيمات', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: cInk)),
            const SizedBox(height: 3),
            Text('$done من $total جرعة مكتملة', style: const TextStyle(fontSize: 11, color: cInkMid)),
          ]),
          Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.circular(12)),
            child: Text('${(pct * 100).round()}%', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white))),
        ]),
        const SizedBox(height: 14),
        // Progress bar
        Stack(children: [
          Container(height: 8, decoration: BoxDecoration(color: cLine, borderRadius: BorderRadius.circular(8))),
          FractionallySizedBox(alignment: Alignment.centerRight, widthFactor: pct,
            child: Container(height: 8, decoration: BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.circular(8),
              boxShadow: [BoxShadow(color: cPrimary.withValues(alpha: 0.35), blurRadius: 6, offset: const Offset(0, 2))]))),
        ]),
        const SizedBox(height: 16),
        // Milestone track
        SizedBox(height: 56, child: Stack(children: [
          Positioned(top: 13, left: 0, right: 0, child: Container(height: 2, color: cLine)),
          Positioned(top: 13, right: 0,
            child: FractionallySizedBox(widthFactor: 3 / (_milestones.length - 1),
              child: Container(height: 2, color: cPrimary))),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _milestones.map((m) => MilestoneNode(label: m.label, isDone: m.done, isCurrent: m.current)).toList()),
        ])),
      ]),
    );
  }
}

class MilestoneNode extends StatelessWidget {
  final String label; final bool isDone, isCurrent;
  const MilestoneNode({required this.label, required this.isDone, required this.isCurrent});

  @override
  Widget build(BuildContext context) => Column(mainAxisSize: MainAxisSize.min, children: [
    Container(width: 28, height: 28,
      decoration: BoxDecoration(
        gradient: isDone ? gBrand : isCurrent ? const LinearGradient(colors: [Color(0xFF9B5FA0), Color(0xFF5FA8D3)]) : null,
        color: isDone || isCurrent ? null : cLine, shape: BoxShape.circle,
        border: isCurrent ? Border.all(color: cPrimary, width: 2) : null,
        boxShadow: isCurrent ? [BoxShadow(color: cPrimary.withValues(alpha: 0.4), blurRadius: 8, spreadRadius: 1)] : null),
      alignment: Alignment.center,
      child: isDone
        ? const Icon(Icons.check_rounded, color: Colors.white, size: 13)
        : isCurrent
          ? Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle))
          : Container(width: 6, height: 6, decoration: const BoxDecoration(color: cInkLight, shape: BoxShape.circle))),
    const SizedBox(height: 5),
    Text(label, style: TextStyle(fontSize: 8.5,
      color: isDone ? cPrimary : isCurrent ? cPrimary : cInkLight,
      fontWeight: (isDone || isCurrent) ? FontWeight.bold : FontWeight.normal)),
  ]);
}

// ─── Inline vaccine calendar ─────────────────────────────────────────────────
class VCalEvent {
  final String name; final VaccineStatus status;
  const VCalEvent(this.name, this.status);
}

class VaccineCalendarWidget extends StatefulWidget {
  const VaccineCalendarWidget({super.key});
  @override State<VaccineCalendarWidget> createState() => _VaccineCalendarWidgetState();
}
class _VaccineCalendarWidgetState extends State<VaccineCalendarWidget> {
  late DateTime _month;
  static final _events = {
    DateTime(2026, 2, 15): const VCalEvent('شلل الأطفال', VaccineStatus.done),
    DateTime(2026, 7, 12): const VCalEvent('السعال الديكي', VaccineStatus.upcoming),
    DateTime(2026, 7, 20): const VCalEvent('الحصبة', VaccineStatus.late),
    DateTime(2026, 8,  5): const VCalEvent('الكبد الوبائي', VaccineStatus.upcoming),
  };
  static const _months = ['يناير','فبراير','مارس','إبريل','مايو','يونيو','يوليو','أغسطس','سبتمبر','أكتوبر','نوفمبر','ديسمبر'];
  static const _days   = ['أحد','إثن','ثلا','أرب','خمي','جمع','سبت'];

  @override
  void initState() {
    super.initState();
    final upcoming = _events.entries.where((e) => e.value.status != VaccineStatus.done).toList()..sort((a,b) => a.key.compareTo(b.key));
    _month = upcoming.isNotEmpty ? DateTime(upcoming.first.key.year, upcoming.first.key.month) : DateTime(DateTime.now().year, DateTime.now().month);
  }

  void _prevMonth() => setState(() => _month = DateTime(_month.year, _month.month - 1));
  void _nextMonth() => setState(() => _month = DateTime(_month.year, _month.month + 1));
  int _startOffset() => DateTime(_month.year, _month.month, 1).weekday % 7;
  int _daysInMonth() => DateTime(_month.year, _month.month + 1, 0).day;
  VCalEvent? _eventFor(int day) => _events[DateTime(_month.year, _month.month, day)];
  bool _isToday(int day) { final n = DateTime.now(); return n.year == _month.year && n.month == _month.month && n.day == day; }

  @override
  Widget build(BuildContext context) {
    final offset = _startOffset(); final daysCount = _daysInMonth();
    final monthEvents = _events.entries.where((e) => e.key.year == _month.year && e.key.month == _month.month).toList();
    return Container(
      decoration: BoxDecoration(color: cCard, borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: cPrimary.withValues(alpha: 0.08), blurRadius: 18, offset: const Offset(0, 5))]),
      child: Column(children: [
        Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: const BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            NavBtn(icon: Icons.chevron_left_rounded, onTap: _nextMonth),
            Text('${_months[_month.month - 1]}  ${_month.year}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
            NavBtn(icon: Icons.chevron_right_rounded, onTap: _prevMonth),
          ])),
        Padding(padding: const EdgeInsets.fromLTRB(12, 14, 12, 6), child: Column(children: [
          Row(children: _days.map((d) => Expanded(child: Center(child: Text(d, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: cInkMid))))).toList()),
          const SizedBox(height: 8),
          GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, childAspectRatio: 1, mainAxisSpacing: 4, crossAxisSpacing: 0),
            itemCount: offset + daysCount,
            itemBuilder: (_, i) {
              if (i < offset) return const SizedBox.shrink();
              final day = i - offset + 1;
              final event = _eventFor(day); final today = _isToday(day);
              return CalDayCell(day: day, event: event, isToday: today);
            }),
        ])),
        if (monthEvents.isNotEmpty) ...[
          Container(height: 1, color: cLine, margin: const EdgeInsets.symmetric(horizontal: 16)),
          Padding(padding: const EdgeInsets.fromLTRB(14, 10, 14, 14), child: Column(children: monthEvents.map((e) {
            Color color = _statusColor(e.value.status);
            IconData icon = _statusIcon(e.value.status);
            bool done = e.value.status == VaccineStatus.done;
            return Padding(padding: const EdgeInsets.only(bottom: 6), child: Row(children: [
              Container(width: 26, height: 26, decoration: BoxDecoration(color: color.withValues(alpha: 0.12), shape: BoxShape.circle),
                alignment: Alignment.center, child: Icon(icon, size: 13, color: color)),
              const SizedBox(width: 10),
              Text('${e.key.day} ${_months[_month.month - 1]}', style: TextStyle(fontSize: 11, color: cInkMid, decoration: done ? TextDecoration.lineThrough : null)),
              const SizedBox(width: 6), const Text('—', style: TextStyle(fontSize: 11, color: cInkLight)), const SizedBox(width: 6),
              Expanded(child: Text(e.value.name, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: done ? cInkMid : cInk, decoration: done ? TextDecoration.lineThrough : null))),
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20)),
                child: Text(_statusLabel(e.value.status), style: TextStyle(fontSize: 9.5, color: color, fontWeight: FontWeight.bold))),
            ]));
          }).toList())),
        ] else Padding(padding: const EdgeInsets.fromLTRB(0, 4, 0, 16),
          child: const Text('لا توجد تطعيمات هذا الشهر', style: TextStyle(fontSize: 11, color: cInkLight))),
      ]),
    );
  }

  static Color _statusColor(VaccineStatus s) => switch (s) {
    VaccineStatus.done => cSuccess, VaccineStatus.upcoming => cPrimary, VaccineStatus.late => cError };
  static IconData _statusIcon(VaccineStatus s) => switch (s) {
    VaccineStatus.done => Icons.check_circle_rounded, VaccineStatus.upcoming => Icons.schedule_rounded, VaccineStatus.late => Icons.warning_amber_rounded };
  static String _statusLabel(VaccineStatus s) => switch (s) {
    VaccineStatus.done => 'مكتمل', VaccineStatus.upcoming => 'قادم', VaccineStatus.late => 'متأخر' };
}

class CalDayCell extends StatelessWidget {
  final int day; final VCalEvent? event; final bool isToday;
  const CalDayCell({required this.day, required this.event, required this.isToday});

  @override
  Widget build(BuildContext context) {
    final done = event?.status == VaccineStatus.done;
    final upcoming = event?.status == VaccineStatus.upcoming;
    final late = event?.status == VaccineStatus.late;
    Color? bgColor; Color? dotColor;
    if (isToday)  bgColor = cPrimary;
    if (upcoming) dotColor = cPrimary;
    if (late)     dotColor = cError;
    if (done)     dotColor = cSuccess;

    return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Container(width: 30, height: 30,
        decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle,
          border: upcoming ? Border.all(color: cPrimary, width: 1.5) : late ? Border.all(color: cError, width: 1.5) : null),
        alignment: Alignment.center,
        child: Text('$day', style: TextStyle(fontSize: 11.5,
          fontWeight: (isToday || event != null) ? FontWeight.bold : FontWeight.normal,
          color: isToday ? Colors.white : done ? cInkLight : (upcoming || late) ? (upcoming ? cPrimary : cError) : cInk,
          decoration: done ? TextDecoration.lineThrough : null, decorationColor: cInkLight, decorationThickness: 1.5))),
      if (dotColor != null && !isToday)
        Container(width: 4, height: 4, margin: const EdgeInsets.only(top: 2), decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle))
      else const SizedBox(height: 6),
    ]);
  }
}

class NavBtn extends StatelessWidget {
  final IconData icon; final VoidCallback onTap;
  const NavBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(onTap: onTap,
    child: Container(width: 32, height: 32, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), shape: BoxShape.circle),
      alignment: Alignment.center, child: Icon(icon, color: Colors.white, size: 20)));
}

Widget quickActionsRow(BuildContext context) => Row(children: [
  qAction(context, Icons.vaccines_rounded, 'المطاعيم', const VaccinesScreen()),
  const SizedBox(width: 8),
  qAction(context, Icons.local_hospital_outlined, 'العيادات', const ClinicsScreen()),
  const SizedBox(width: 8),
  qAction(context, Icons.calendar_today_rounded, 'الجدول', const ScheduleScreen()),
  const SizedBox(width: 8),
  qAction(context, Icons.smart_toy_rounded, 'مساعدتي', const ChatbotScreen()),
]);

Widget qAction(BuildContext ctx, IconData icon, String label, Widget dest) => Expanded(
  child: GestureDetector(onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => dest)),
    child: Container(padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(color: cCard, borderRadius: BorderRadius.circular(14), border: Border.all(color: cLine),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)]),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: cPrimary, size: 22),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 10, color: cInk, fontWeight: FontWeight.w600)),
      ]))));

Widget aiPromoCard(BuildContext context) => GestureDetector(
  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatbotScreen())),
  child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.circular(18)),
    child: Row(children: [
      GradientCircle(size: 52, gradient: LinearGradient(colors: [Colors.white.withValues(alpha: 0.2), Colors.white.withValues(alpha: 0.05)]),
        child: const Text('👩‍⚕️', style: TextStyle(fontSize: 26))),
      const SizedBox(width: 14),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('د. لينا — مساعدتك الذكية', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white)),
        SizedBox(height: 4),
        Text('اسألي عن التطعيمات، الأعراض، أو الجرعات الفائتة', style: TextStyle(fontSize: 10, color: Colors.white70, height: 1.4)),
      ])),
      const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 14),
    ])));

// ============================================================