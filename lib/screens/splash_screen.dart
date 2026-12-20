import 'package:flutter/material.dart';

import '../app_state.dart';
import '../app_theme.dart';
import '../strings.dart';
import '../widgets/ui.dart';
import 'home_shell.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 900))
    ..forward();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 400),
          pageBuilder: (_, __, ___) => const HomeShell(),
          transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
        ),
      );
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S(gArabic.value);
    return GradientScaffold(
      child: Center(
        child: FadeTransition(
          opacity: _c,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 108,
                height: 108,
                decoration: BoxDecoration(
                  gradient: AppTheme.brand,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: const [
                    BoxShadow(
                        color: Color(0x552FBFA8), blurRadius: 40, spreadRadius: 2),
                  ],
                ),
                padding: const EdgeInsets.all(20),
                child: Image.asset('assets/images/logo_white.png'),
              ),
              const SizedBox(height: 26),
              Text(s.appName,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        letterSpacing: 0.5,
                      )),
              const SizedBox(height: 8),
              Text(s.tagline,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 15)),
              const SizedBox(height: 40),
              const SizedBox(
                width: 26,
                height: 26,
                child: CircularProgressIndicator(strokeWidth: 2.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
