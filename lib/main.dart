import 'package:flutter/material.dart';

import 'app_state.dart';
import 'app_theme.dart';
import 'screens/splash_screen.dart';
import 'services/store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  gArabic.value = await Store.loadArabic();
  gScans.value = await Store.loadScans();
  runApp(const BoneScanApp());
}

class BoneScanApp extends StatelessWidget {
  const BoneScanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: gArabic,
      builder: (context, ar, _) {
        return MaterialApp(
          title: ar ? 'دنتاسكان' : 'DentaScan AI',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.theme(),
          locale: Locale(ar ? 'ar' : 'en'),
          builder: (context, child) {
            return Directionality(
              textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
              child: DefaultTextStyle(
                style: const TextStyle(
                  fontFamily: 'Tajawal',
                  color: AppTheme.text,
                  decoration: TextDecoration.none,
                ),
                child: child ?? const SizedBox.shrink(),
              ),
            );
          },
          home: const SplashScreen(),
        );
      },
    );
  }
}
