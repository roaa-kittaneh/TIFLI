import 'package:flutter/material.dart';

// RESPONSIVE WRAPPER
// ============================================================
class ResponsiveWrapper extends StatelessWidget {
  final Widget child;
  const ResponsiveWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final w = c.maxWidth;
      final scale = w < 340 ? 0.9 : w < 600 ? 1.0 : w < 900 ? 1.1 : 1.15;
      final maxW  = w < 600 ? w : w < 900 ? 480.0 : 520.0;
      Widget content = ConstrainedBox(constraints: BoxConstraints(maxWidth: maxW), child: child);
      if (w >= 600) content = Container(
        decoration: BoxDecoration(boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 30, offset: const Offset(0, 12))]),
        child: content,
      );
      return MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
        child: Center(child: content),
      );
    });
  }
}

// ============================================================