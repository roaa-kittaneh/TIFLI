import 'package:flutter/material.dart';

import 'core/theme.dart';
import 'screens/splash_screen.dart';
import 'widgets/responsive_wrapper.dart';

// APP ROOT
// ============================================================
class SmartCareApp extends StatelessWidget {
  const SmartCareApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'SmartCare Jordan',
    debugShowCheckedModeBanner: false,
    locale: const Locale('ar'),
    theme: buildAppTheme(),
    builder: (ctx, child) => Directionality(
      textDirection: TextDirection.rtl,
      child: ResponsiveWrapper(child: child!),
    ),
    home: const SplashScreen(),
  );
}

// ============================================================