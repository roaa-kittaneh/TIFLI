import 'package:flutter/material.dart';

import '../core/theme.dart';

// VACCINE MODEL & REPOSITORY
// ============================================================
enum VaccineStatus { done, upcoming, late }

class VaccineModel {
  final String id, name, dateLabel, ageGroup, disease, protects, schedule, lastDateNote, graceInfo;
  final VaccineStatus status;
  final int ageOrder;

  const VaccineModel({
    required this.id, required this.name, required this.dateLabel,
    required this.status, required this.ageGroup, required this.ageOrder,
    required this.disease, required this.protects, required this.schedule,
    required this.lastDateNote, required this.graceInfo,
  });

  String get statusLabel => switch (status) {
    VaccineStatus.done     => 'مكتمل',
    VaccineStatus.upcoming => 'قادم',
    VaccineStatus.late     => 'متأخر',
  };

  Color get statusColor => switch (status) {
    VaccineStatus.done     => cSuccess,
    VaccineStatus.upcoming => cPrimary,
    VaccineStatus.late     => cError,
  };

  Color get statusBg => switch (status) {
    VaccineStatus.done     => cSuccessBg,
    VaccineStatus.upcoming => cPrimaryLight,
    VaccineStatus.late     => cErrorBg,
  };

  IconData get statusIcon => switch (status) {
    VaccineStatus.done     => Icons.check_circle_rounded,
    VaccineStatus.upcoming => Icons.schedule_rounded,
    VaccineStatus.late     => Icons.warning_amber_rounded,
  };
}

class ClinicModel {
  final String name, distance, hours, phone;
  final bool available;
  const ClinicModel({required this.name, required this.distance, required this.hours, required this.phone, required this.available});
}

class VaccineRepository {
  VaccineRepository._();
  static final VaccineRepository instance = VaccineRepository._();

  List<VaccineModel> getAll() => _vaccines;
  List<VaccineModel> getByStatus(VaccineStatus s) => _vaccines.where((v) => v.status == s).toList();
  Map<String, List<VaccineModel>> getGroupedByAge() {
    final sorted = [..._vaccines]..sort((a, b) => a.ageOrder.compareTo(b.ageOrder));
    final map = <String, List<VaccineModel>>{};
    for (final v in sorted) map.putIfAbsent(v.ageGroup, () => []).add(v);
    return map;
  }

  static const _vaccines = [
    VaccineModel(id: 'bcg', name: 'BCG — السل', dateLabel: 'تم • فبراير 2026',
      status: VaccineStatus.done, ageGroup: 'عند الولادة', ageOrder: 0,
      disease: 'السل (Tuberculosis)', protects: 'يقي من السل الرئوي والسحائي عند الرضع والأطفال الصغار.',
      schedule: 'جرعة واحدة عند الولادة', lastDateNote: 'تم في موعده.', graceInfo: 'جرعة مكتملة.'),
    VaccineModel(id: 'hepb-1', name: 'الكبد الوبائي ب — ج١', dateLabel: 'تم • فبراير 2026',
      status: VaccineStatus.done, ageGroup: 'عند الولادة', ageOrder: 0,
      disease: 'التهاب الكبد الفيروسي ب', protects: 'يقي من فيروس الكبد ب الذي قد يؤدي إلى تليف الكبد.',
      schedule: 'ج١: الولادة — ج٢: شهر — ج٣: ٦ أشهر', lastDateNote: 'تم في موعده.', graceInfo: 'جرعة مكتملة.'),
    VaccineModel(id: 'dtp-3', name: 'السعال الديكي — ج٣', dateLabel: 'موعد: ١٢ يوليو ٢٠٢٦',
      status: VaccineStatus.upcoming, ageGroup: '٦ أشهر', ageOrder: 6,
      disease: 'السعال الديكي + الدفتيريا + الكزاز (DTP)', protects: 'يقي من ثلاثة أمراض خطيرة تؤثر على الجهاز التنفسي والأعصاب.',
      schedule: 'ج١: شهرين — ج٢: ٤ أشهر — ج٣: ٦ أشهر — منشطة: ١٨ شهراً',
      lastDateNote: 'آخر موعد مقبول: ٢٦ يوليو ٢٠٢٦.',
      graceInfo: 'يُقبل التأخير حتى ١٤ يوماً دون تأثير على الفعالية.\n\nإذا فات أكثر من ١٤ يوماً: أكملي في أقرب وقت ولا تبدئي من جديد.'),
    VaccineModel(id: 'mmr-1', name: 'الحصبة MMR — ج١', dateLabel: 'متأخرة — آخر موعد ٢٠ يوليو',
      status: VaccineStatus.late, ageGroup: '١٢ شهراً', ageOrder: 12,
      disease: 'الحصبة + الحصبة الألمانية + النكاف (MMR)', protects: 'يقي من ثلاثة أمراض فيروسية شديدة العدوى.',
      schedule: 'ج١: ١٢ شهراً — ج٢: ٤–٦ سنوات',
      lastDateNote: 'يجب إعطاؤه فوراً — تجاوز الموعد المحدد.',
      graceInfo: 'أقل من شهر تأخير: يمكن إعطاؤه فوراً.\n\nأكثر من شهر: راجعي طبيب الأطفال لإعادة تقييم الجدول.'),
  ];
}

// ============================================================