import 'package:flutter/material.dart';

import '../app_state.dart';
import '../app_theme.dart';
import '../strings.dart';
import '../widgets/ui.dart';
import 'about_screen.dart';
import 'history_screen.dart';
import 'home_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final s = S(gArabic.value);
    return GradientScaffold(
      child: Column(
        children: [
          _TopBar(s: s),
          Expanded(
            child: IndexedStack(
              index: _index,
              children: const [
                HomeScreen(),
                HistoryScreen(),
                AboutScreen(),
              ],
            ),
          ),
          BottomNav(index: _index, onChanged: (i) => setState(() => _index = i)),
        ],
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final S s;
  const _TopBar({required this.s});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 6),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              gradient: AppTheme.brand,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(7),
            child: Image.asset('assets/images/logo_white.png'),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.appName,
                  style: const TextStyle(decoration: TextDecoration.none, 
                      fontSize: 17, fontWeight: FontWeight.w700, color: AppTheme.text)),
              Text(s.appLatin,
                  style: const TextStyle(decoration: TextDecoration.none, fontSize: 11, color: AppTheme.muted)),
            ],
          ),
          const Spacer(),
          TextButton(
            onPressed: () => gArabic.value = !gArabic.value,
            style: TextButton.styleFrom(
              foregroundColor: AppTheme.text,
              backgroundColor: AppTheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: AppTheme.line),
              ),
            ),
            child: Text(s.language, style: const TextStyle(decoration: TextDecoration.none, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

/// Bottom navigation shared by the three tabs.
class BottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onChanged;
  const BottomNav({super.key, required this.index, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final s = S(gArabic.value);
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 8, 18, 12),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.line),
      ),
      child: Row(
        children: [
          _item(0, Icons.home_rounded, s.home),
          _item(1, Icons.history_rounded, s.history),
          _item(2, Icons.info_outline_rounded, s.about),
        ],
      ),
    );
  }

  Widget _item(int i, IconData icon, String label) {
    final active = index == i;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => onChanged(i),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? AppTheme.primary.withValues(alpha: 0.14) : null,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon,
                  size: 20, color: active ? AppTheme.primary : AppTheme.muted),
              const SizedBox(height: 4),
              Text(label,
                  style: TextStyle(decoration: TextDecoration.none, 
                    fontSize: 12,
                    color: active ? AppTheme.primary : AppTheme.muted,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
