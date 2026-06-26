import 'package:flutter/material.dart';

// FAQ MODEL & REPOSITORY
// ============================================================
class FaqCategory {
  final String title;
  final IconData icon;
  final List<FaqItem> items;
  const FaqCategory({required this.title, required this.icon, required this.items});
}
class FaqItem {
  final String question, answer;
  bool expanded;
  FaqItem({required this.question, required this.answer, this.expanded = false});
}

class FaqRepository {
  FaqRepository._();
  static final FaqRepository instance = FaqRepository._();

  List<FaqCategory> getCategories() => [
    FaqCategory(title: 'قبل المطعوم', icon: Icons.medication_outlined, items: [
      FaqItem(question: 'هل يجب أن يكون الطفل بصحة جيدة قبل التطعيم؟',
        answer: 'نعم، يُفضَّل أن يكون الطفل بصحة جيدة. إذا كانت لديه حمى فوق 38.5° أو مرض حاد يُنصح بالتأجيل. نزلات البرد الخفيفة لا تمنع التطعيم.'),
      FaqItem(question: 'هل يجب إعطاء مسكنات قبل المطعوم وقايةً؟',
        answer: 'لا يُنصح به. بعض الدراسات تشير إلى أن الباراسيتامول الوقائي قد يقلل فعالية اللقاح. يمكن استخدامه بعد التطعيم عند الحاجة.'),
      FaqItem(question: 'ما الوثائق المطلوبة عند مركز التطعيم؟',
        answer: 'بطاقة الهوية الوطنية للوالد/الوالدة، سجل المواليد، ودفتر التطعيمات.'),
    ]),
    FaqCategory(title: 'بعد المطعوم', icon: Icons.local_hospital_outlined, items: [
      FaqItem(question: 'ما الأعراض الطبيعية بعد التطعيم؟',
        answer: 'احمرار وتورم خفيف في مكان الحقن (يختفي 1–3 أيام)، حمى خفيفة حتى 38.5°، بكاء وتهيج، وقلة شهية مؤقتة.'),
      FaqItem(question: 'متى يجب مراجعة الطبيب؟',
        answer: 'راجعي فوراً إذا: ارتفعت الحرارة فوق 39.5° أو استمرت أكثر من 48 ساعة، بكاء متواصل أكثر من 3 hours، تشنجات، أو تورم شديد.'),
    ]),
    FaqCategory(title: 'الأعراض الجانبية', icon: Icons.thermostat_outlined, items: [
      FaqItem(question: 'ما الجرعة المناسبة من الباراسيتامول لتخفيف الحمى؟',
        answer: '10–15 مغم لكل كيلوغرام من وزن الطفل، كل 4–6 ساعات عند الحاجة. مثال: طفل 7 كغ = 70–105 مغم.'),
      FaqItem(question: 'كيف أخفف الألم في مكان الحقن؟',
        answer: 'ضعي كمادة باردة (قماش مبلول) لمدة 10–15 دقيقة. لا تضعي ثلجاً مباشرةً على الجلد.'),
    ]),
    FaqCategory(title: 'التغذية', icon: Icons.restaurant_outlined, items: [
      FaqItem(question: 'هل يؤثر المطعوم على شهية الطفل؟',
        answer: 'طبيعي أن تقل الشهية في أول 24–48 ساعة. الأهم الحفاظ على الترطيب عبر الرضاعة.'),
      FaqItem(question: 'متى يبدأ الطعام التكميلي؟',
        answer: 'عند عمر 6 أشهر مع الاستمرار بالرضاعة. ابدئي بخضروات مهروسة (جزر، بطاطا حلوة، كوسا) ثم فواكه. لا ملح ولا سكر مضافَين.'),
    ]),
  ];
}

// ============================================================