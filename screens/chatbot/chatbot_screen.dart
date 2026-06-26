import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../services/api_service.dart';
import '../../widgets/shared_widgets.dart';
import '../booklet/booklet_screen.dart';
import '../faq/faq_screen.dart';
import '../vaccines/vaccines_screen.dart';

// CHATBOT SCREEN — FULLY CONNECTED TO BACKEND
// ============================================================
class ChatMsg {
  final bool isBot;
  final String text;
  final String? intent, urgency, recommendation, disclaimer;
  final bool isLoading;
  const ChatMsg({
    required this.isBot,
    required this.text,
    this.intent,
    this.urgency,
    this.recommendation,
    this.disclaimer,
    this.isLoading = false,
  });
}

class ChatbotScreen extends StatefulWidget {
  final String? initialMessage;
  const ChatbotScreen({super.key, this.initialMessage});
  @override State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final List<ChatMsg> _msgs = [];
  final _ctrl   = TextEditingController();
  final _scroll = ScrollController();
  bool _busy    = false;
  bool _aiOnline = true;

  static const _quickChips = [
    (Icons.schedule_rounded,                    'متى موعد التطعيم القادم؟'),
    (Icons.thermostat_outlined,                  'أعراض بعد التطعيم'),
    (Icons.warning_amber_rounded,                'فاتنا موعد التطعيم'),
    (Icons.attach_money_rounded,                 'هل التطعيم مجاني؟'),
    (Icons.sentiment_very_dissatisfied_outlined, 'بكاء شديد بعد المطعوم'),
  ];

  @override
  void initState() {
    super.initState();
    _msgs.add(const ChatMsg(isBot: true, text:
      'أهلاً وسهلاً! 👋\n\n'
      'أنا د. لينا، مساعدتك الذكية في SmartCare Jordan.\n\n'
      'أستطيع مساعدتك في:\n'
      '• 📅 جداول التطعيم الأردنية\n'
      '• 💉 الجرعات الفائتة والمتأخرة\n'
      '• 🤒 الأعراض الجانبية وكيفية التعامل معها\n'
      '• 🏥 معلومات المراكز الصحية القريبة\n\n'
      'كيف يمكنني مساعدتك اليوم؟ 😊',
      urgency: 'low'));
    _checkAiStatus();
      
    if (widget.initialMessage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _send(widget.initialMessage!));
    }
  }

  Future<void> _checkAiStatus() async {
    final health = await ApiService.getHealth();
    if (!mounted) return;
    setState(() => _aiOnline = health?['ai_enabled'] == true);
  }

  void _scrollDown() => Future.delayed(const Duration(milliseconds: 120), () {
    if (_scroll.hasClients) _scroll.animateTo(_scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
  });

  Future<void> _send(String text) async {
    if (text.trim().isEmpty || _busy) return;
    _ctrl.clear();

    setState(() {
      _msgs.add(ChatMsg(isBot: false, text: text.trim()));
      _msgs.add(const ChatMsg(isBot: true, text: '', isLoading: true));
      _busy = true;
    });

    _scrollDown();
    try {
      final data = await ApiService.sendChat(text.trim());
      setState(() {
        _msgs.removeLast();
        _msgs.add(ChatMsg(
          isBot: true,
          text: data['message']?.toString() ?? '',
          intent: data['intent']?.toString(),
          urgency: data['urgency']?.toString(),
          recommendation: data['recommendation']?.toString(),
          disclaimer: data['disclaimer']?.toString(),
        ));
        _busy = false;
      });
    } on ApiException catch (e) {
      setState(() {
        _msgs.removeLast();
        _msgs.add(ChatMsg(
          isBot: true,
          text: e.message.contains('GROQ') || e.message.contains('AI service')
              ? 'المساعد الذكي غير متاح حالياً.\nيمكنك مراجعة جدول التطعيمات أو التواصل مع مركز صحي MOH.'
              : 'عذراً، تعذّر الاتصال بالخادم.\nتأكد من تشغيل السيرفر وحاول مجدداً 🙏',
          urgency: 'low',
        ));
        _busy = false;
      });
    } catch (_) {
      setState(() {
        _msgs.removeLast();
        _msgs.add(const ChatMsg(isBot: true, text: 'عذراً، تعذّر الاتصال بالخادم.\nتأكد من تشغيل السيرفر وحاول مجدداً 🙏', urgency: 'low'));
        _busy = false;
      });
    }
    _scrollDown();
  }

  void _navigate(int i) {
    switch (i) {
      case 0: Navigator.popUntil(context, (r) => r.isFirst);
      case 1: Navigator.push(context, MaterialPageRoute(builder: (_) => const VaccinesScreen()));
      case 2: Navigator.push(context, MaterialPageRoute(builder: (_) => const BookletScreen()));
      case 3: Navigator.push(context, MaterialPageRoute(builder: (_) => const FAQScreen()));
    }
  }

  @override void dispose() { _ctrl.dispose(); _scroll.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: cBg,
    resizeToAvoidBottomInset: true,
    body: SafeArea(child: Column(children: [
      // Header
      Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: const BoxDecoration(gradient: gBrand),
        child: Row(children: [
          GestureDetector(onTap: () => Navigator.maybePop(context),
            child: Container(width: 34, height: 34, decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.22), borderRadius: BorderRadius.circular(10)),
              alignment: Alignment.center, child: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14))),
          const SizedBox(width: 10),
          GradientCircle(size: 42, gradient: LinearGradient(colors: [Colors.white.withValues(alpha: 0.25), Colors.white.withValues(alpha: 0.1)]),
            child: const Text('👩‍⚕️', style: TextStyle(fontSize: 22))),
          const SizedBox(width: 10),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('د. لينا', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
            Text('مساعدة التطعيمات الذكية', style: TextStyle(fontSize: 10, color: Colors.white70)),
          ])),
          Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: _aiOnline ? cSuccessBg : cWarningBg, borderRadius: BorderRadius.circular(10)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Container(width: 6, height: 6, decoration: BoxDecoration(color: _aiOnline ? cSuccess : cWarning, shape: BoxShape.circle)),
              const SizedBox(width: 5),
              Text(_aiOnline ? 'متصلة' : 'غير متصلة', style: TextStyle(fontSize: 10, color: _aiOnline ? cSuccess : cWarning, fontWeight: FontWeight.bold)),
            ])),
        ])),

    // Quick chips
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        color: Colors.white,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              // Clean Collection-For Loop instead of .map().toList()
              for (final c in _quickChips)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: GestureDetector(
                    onTap: () => _send(c.$2),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: cPrimaryLight, 
                        borderRadius: BorderRadius.circular(20), 
                        border: Border.all(color: cPrimaryMed)
                      ),
                      child: Row(
                        children: [
                          Icon(c.$1, size: 12, color: cPrimary), 
                          const SizedBox(width: 5),
                          Text(c.$2, style: const TextStyle(fontSize: 10.5, color: cPrimary, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),

      // Messages
      Expanded(
        child: ListView.builder(
          controller: _scroll, 
          padding: const EdgeInsets.all(14),
          itemCount: _msgs.length,
          itemBuilder: (_, i) {
            final m = _msgs[i];
            return m.isLoading ? _typingIndicator() : _bubble(m);
          },
        ),
      ),

      // Input
      Container(padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
        decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: cLine))),
        child: Row(children: [
          Expanded(child: Container(
            decoration: BoxDecoration(color: cBg, borderRadius: BorderRadius.circular(24), border: Border.all(color: cLine)),
            child: TextField(controller: _ctrl, textAlign: TextAlign.right, onSubmitted: _busy ? null : _send, maxLines: null,
              textInputAction: TextInputAction.send,
              decoration: const InputDecoration(hintText: 'اكتبي سؤالك هنا...', hintStyle: TextStyle(fontSize: 12, color: cInkLight),
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10), border: InputBorder.none)))),
          const SizedBox(width: 8),
          GestureDetector(onTap: _busy ? null : () => _send(_ctrl.text),
            child: AnimatedContainer(duration: const Duration(milliseconds: 200), width: 46, height: 46,
              decoration: BoxDecoration(gradient: _busy ? null : gBrand, color: _busy ? cLine : null, shape: BoxShape.circle,
                boxShadow: _busy ? [] : [BoxShadow(color: cPrimary.withValues(alpha: 0.35), blurRadius: 10, offset: const Offset(0, 4))]),
              alignment: Alignment.center,
              child: _busy
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: cPrimary, strokeWidth: 2))
                : const Icon(Icons.send, color: Colors.white, size: 20))),
        ])),
    ])),
    bottomNavigationBar: BottomNav(activeIndex: 4, onTap: _navigate),
  );

  Widget _bubble(ChatMsg m) {
    final isBot = m.isBot;
    return Padding(padding: const EdgeInsets.only(bottom: 12),
      child: Column(crossAxisAlignment: isBot ? CrossAxisAlignment.start : CrossAxisAlignment.end, children: [
        // Urgency badge
        if (isBot && m.urgency != null && m.urgency != 'low')
          Padding(padding: const EdgeInsets.only(bottom: 5),
            child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: m.urgency == 'high' ? cErrorBg : cWarningBg, borderRadius: BorderRadius.circular(8)),
              child: Text(m.urgency == 'high' ? '🚨 عاجل — تواصل مع الطبيب اليوم' : '⚠️ يُنصح بحجز موعد قريباً',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: m.urgency == 'high' ? cError : cWarning)))),
        // Bubble
        Align(alignment: isBot ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.80),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isBot ? Colors.white : null,
              gradient: isBot ? null : gBrand,
              borderRadius: BorderRadius.only(
                topRight: const Radius.circular(20), topLeft: const Radius.circular(20),
                bottomRight: isBot ? const Radius.circular(20) : const Radius.circular(4),
                bottomLeft:  isBot ? const Radius.circular(4)  : const Radius.circular(20)),
              border: isBot ? Border.all(color: cLine) : null,
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 3))]),
            child: Text(m.text, style: TextStyle(fontSize: 13, height: 1.7, color: isBot ? cInk : Colors.white)))),
        // Recommendation card
        if (isBot && (m.recommendation ?? '').isNotEmpty)
          Container(margin: const EdgeInsets.only(top: 6),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(color: cPrimaryLight, borderRadius: BorderRadius.circular(12), border: const Border(right: BorderSide(color: cPrimary, width: 3))),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Text('💡 ', style: TextStyle(fontSize: 14)),
              Flexible(child: Text(m.recommendation!, style: const TextStyle(fontSize: 11, color: cInk, fontWeight: FontWeight.w600, height: 1.5))),
            ])),
        // Disclaimer
        if (isBot)
          if ((m.disclaimer ?? '').isNotEmpty)
            Padding(padding: const EdgeInsets.only(top: 4),
              child: Text(m.disclaimer!, style: TextStyle(fontSize: 9, color: cInkLight.withValues(alpha: 0.7))))
          else if (m.urgency != null)
            Padding(padding: const EdgeInsets.only(top: 4),
              child: Text('هذا المساعد لا يغني عن استشارة الطبيب', style: TextStyle(fontSize: 9, color: cInkLight.withValues(alpha: 0.7)))),
      ]));
  }

  Widget _typingIndicator() => Align(alignment: Alignment.centerRight,
    child: Container(margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: cLine)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        const Text('👩‍⚕️ د. لينا تكتب', style: TextStyle(fontSize: 11, color: cInkMid)),
        const SizedBox(width: 10),
        ...List.generate(3, (_) => Container(margin: const EdgeInsets.symmetric(horizontal: 2), width: 7, height: 7, decoration: BoxDecoration(color: cPrimaryMed, shape: BoxShape.circle))),
      ])));
}