import 'package:flutter/material.dart';

// Palette
const Color cPrimary = Color(0xFF9B5FA0);
const Color cPrimaryDark = Color(0xFF6B3570);
const Color cPrimaryLight = Color(0xFFF2E4F3);
const Color cPrimaryMed = Color(0xFFD8AEDA);
const Color cSecondary = Color(0xFF5FA8D3);
const Color cSecLight = Color(0xFFD6EEF9);
const Color cInk = Color(0xFF3D2640);
const Color cInkMid = Color(0xFF7A7A7A);
const Color cInkLight = Color(0xFFBBAABB);
const Color cLine = Color(0xFFE5DCE6);
const Color cBg = Color(0xFFF7F2F8);
const Color cCard = Color(0xFFFFFFFF);
const Color cSuccess = Color(0xFF4C9159);
const Color cSuccessBg = Color(0xFFE7F5EA);
const Color cWarning = Color(0xFFC97B3D);
const Color cWarningBg = Color(0xFFFDEEE2);
const Color cError = Color(0xFFD9534F);
const Color cErrorBg = Color(0xFFFDECEC);

const LinearGradient gBrand = LinearGradient(
  colors: [Color(0xFF6B3570), Color(0xFF9B5FA0)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const LinearGradient gBrandSoft = LinearGradient(
  colors: [Color(0xFFF2E4F3), Color(0xFFF7F2F8)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const LinearGradient gBrandWarm = LinearGradient(
  colors: [Color(0xFF9B5FA0), Color(0xFF5FA8D3)],
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
);

BoxDecoration cardDecoration({Color? borderColor, bool elevated = false}) =>
    BoxDecoration(
      color: cCard,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(
        color: borderColor ?? cLine,
        width: borderColor != null ? 1.5 : 1,
      ),
      boxShadow: elevated
          ? [
              BoxShadow(
                color: cPrimary.withValues(alpha: 0.08),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ]
          : [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
    );

ThemeData buildAppTheme() => ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: cBg,
      colorScheme: ColorScheme.fromSeed(seedColor: cPrimary),
      fontFamily: 'Tahoma',
      cardTheme: CardThemeData(
        color: cCard,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    );
