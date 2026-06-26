import 'package:flutter/material.dart';

import '../core/theme.dart';

// SHARED WIDGETS
// ============================================================

/// Gradient circle avatar
class GradientCircle extends StatelessWidget {
  final double size; final Widget child;
  final Gradient gradient;
  const GradientCircle({super.key, required this.size, required this.child, required this.gradient});

  @override
  Widget build(BuildContext context) => Container(
    width: size, height: size,
    decoration: BoxDecoration(gradient: gradient, shape: BoxShape.circle),
    alignment: Alignment.center, child: child,
  );
}

/// Colored icon box
class IconBox extends StatelessWidget {
  final IconData icon; final Color iconColor, bgColor;
  final double size, iconSize;
  final BorderRadius? borderRadius;
  const IconBox({super.key, required this.icon, required this.iconColor, required this.bgColor,
    this.size = 44, this.iconSize = 20, this.borderRadius});

  @override
  Widget build(BuildContext context) => Container(
    width: size, height: size,
    decoration: BoxDecoration(color: bgColor, borderRadius: borderRadius ?? BorderRadius.circular(12)),
    alignment: Alignment.center,
    child: Icon(icon, color: iconColor, size: iconSize),
  );
}

/// Full-width gradient button
class GradientButton extends StatelessWidget {
  final String label; final VoidCallback onTap; final bool loading; final IconData? icon;
  const GradientButton({super.key, required this.label, required this.onTap, this.loading = false, this.icon});

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.circular(14),
      boxShadow: [BoxShadow(color: cPrimary.withValues(alpha: 0.35), blurRadius: 14, offset: const Offset(0, 5))]),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: loading ? null : onTap, 
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: double.infinity, height: 50, alignment: Alignment.center,
          child: loading
            ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
            : Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                if (icon != null) ...[Icon(icon, color: Colors.white, size: 16), const SizedBox(width: 6)],
                Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
              ]),
        ),
      ),
    ),
  );
}

/// Outlined secondary button
class OutlinedAppButton extends StatelessWidget {
  final String label; final VoidCallback onTap; final IconData? icon;
  const OutlinedAppButton({super.key, required this.label, required this.onTap, this.icon});
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap, borderRadius: BorderRadius.circular(14),
    child: Container(
      width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(border: Border.all(color: cPrimary, width: 1.5), borderRadius: BorderRadius.circular(14)),
      alignment: Alignment.center,
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        if (icon != null) ...[Icon(icon, color: cPrimary, size: 16), const SizedBox(width: 7)],
        Text(label, style: const TextStyle(color: cPrimary, fontWeight: FontWeight.bold, fontSize: 14)),
      ]),
    ),
  );
}

/// Status badge
class StatusBadge extends StatelessWidget {
  final String label; final Color color, bg;
  const StatusBadge({super.key, required this.label, required this.color, required this.bg});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
    child: Text(label, style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.bold, color: color)),
  );
}

/// Section header with optional action
class SectionHeader extends StatelessWidget {
  final String title; final String? actionLabel; final VoidCallback? onAction;
  const SectionHeader({super.key, required this.title, this.actionLabel, this.onAction});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12, top: 4),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: cInk)),
      if (actionLabel != null)
        GestureDetector(onTap: onAction, child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: cPrimaryLight, borderRadius: BorderRadius.circular(8)),
          child: Text(actionLabel!, style: const TextStyle(fontSize: 10, color: cPrimary, fontWeight: FontWeight.bold)),
        )),
    ]),
  );
}

/// Text field
class AppTextField extends StatelessWidget {
  final String label, hint; final bool obscure;
  final TextInputType? keyboardType; final IconData? prefixIcon;
  final TextEditingController? controller; final ValueChanged<String>? onSubmitted;
  const AppTextField({super.key, required this.label, required this.hint,
    this.obscure = false, this.keyboardType, this.prefixIcon, this.controller, this.onSubmitted});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
      Text(label, style: const TextStyle(fontSize: 11.5, color: cInk, fontWeight: FontWeight.w600)),
      const SizedBox(height: 7),
      Container(
        decoration: BoxDecoration(color: cCard, borderRadius: BorderRadius.circular(13),
          border: Border.all(color: cLine),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 6)]),
        child: TextField(
          controller: controller, obscureText: obscure,
          keyboardType: keyboardType, textAlign: TextAlign.right,
          onSubmitted: onSubmitted,
          style: const TextStyle(fontSize: 13, color: cInk),
          decoration: InputDecoration(
            hintText: hint, hintStyle: const TextStyle(color: cInkLight, fontSize: 12),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            border: InputBorder.none,
            prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: cInkLight, size: 18) : null,
          ),
        ),
      ),
    ]),
  );
}

/// App bar with gradient
class CustomAppBar extends StatelessWidget {
  final String title; final bool showBack; final List<Widget>? actions;
  const CustomAppBar({super.key, required this.title, this.showBack = false, this.actions});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
    decoration: const BoxDecoration(gradient: gBrand),
    child: Row(children: [
      if (showBack) ...[
        GestureDetector(onTap: () => Navigator.maybePop(context),
          child: Container(width: 34, height: 34,
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.22), borderRadius: BorderRadius.circular(10)),
            alignment: Alignment.center,
            child: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14))),
        const SizedBox(width: 10),
      ],
      Expanded(child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white))),
      if (actions != null) ...actions!,
    ]),
  );
}

/// Bottom navigation bar
class BottomNav extends StatelessWidget {
  final int activeIndex; final ValueChanged<int> onTap;
  const BottomNav({super.key, required this.activeIndex, required this.onTap});

  static const _items = [
    (Icons.home_rounded,        'الرئيسية'),
    (Icons.vaccines_rounded,    'المطاعيم'),
    (Icons.menu_book_rounded,   'الدفتر'),
    (Icons.quiz_rounded,        'الأسئلة'),
    (Icons.smart_toy_rounded,   'المساعد'),
  ];

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 8),
    decoration: BoxDecoration(
      color: cCard, border: const Border(top: BorderSide(color: cLine)),
      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12, offset: const Offset(0, -3))],
    ),
    child: Row(children: List.generate(_items.length, (i) {
      final active = i == activeIndex;
      return Expanded(child: InkWell(
        onTap: () => onTap(i), borderRadius: BorderRadius.circular(12),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          AnimatedContainer(duration: const Duration(milliseconds: 200),
            width: active ? 40 : 32, height: active ? 40 : 32,
            decoration: active ? const BoxDecoration(gradient: gBrand, borderRadius: BorderRadius.all(Radius.circular(11))) : null,
            alignment: Alignment.center,
            child: Icon(_items[i].$1, size: active ? 20 : 18, color: active ? Colors.white : cInkLight)),
          const SizedBox(height: 2),
          Text(_items[i].$2, style: TextStyle(fontSize: 9, color: active ? cPrimary : cInkLight, fontWeight: active ? FontWeight.bold : FontWeight.normal)),
        ]),
      ));
    })),
  );
}

// ============================================================