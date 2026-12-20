import 'package:flutter/material.dart';

import '../app_state.dart';
import '../app_theme.dart';
import '../models/oral.dart';
import '../strings.dart';
import '../widgets/ui.dart';
import 'scan_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S(gArabic.value);
    return ValueListenableBuilder(
      valueListenable: gScans,
      builder: (context, scans, _) {
        return ListView(
          padding: const EdgeInsets.fromLTRB(18, 6, 18, 18),
          children: [
            GlassCard(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF14313A), Color(0xFF14232F)],
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Pill(text: 'AI · TensorFlow', icon: Icons.bolt_rounded),
                  const SizedBox(height: 14),
                  Text(s.heroTitle,
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  Text(s.heroBody,
                      style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 18),
                  PrimaryButton(
                    label: s.startScan,
                    icon: Icons.document_scanner_rounded,
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ScanScreen()),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _Stat(
                    value: '${scans.length}',
                    label: s.scans,
                    icon: Icons.folder_open_rounded,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: _Stat(
                    value: '5',
                    label: 'Classes',
                    icon: Icons.category_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            SectionTitle(s.recent),
            if (scans.isEmpty)
              GlassCard(
                child: Row(
                  children: [
                    const Icon(Icons.inbox_rounded, color: AppTheme.muted),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(s.emptyHistory,
                          style: Theme.of(context).textTheme.bodyMedium),
                    ),
                  ],
                ),
              )
            else
              ...scans.take(3).map((r) {
                final f = kOral[r.classIndex.clamp(0, kOral.length - 1)];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: GlassCard(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.broken_image_outlined,
                              color: AppTheme.primary, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(f.label(gArabic.value),
                                  style: const TextStyle(decoration: TextDecoration.none, 
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.text)),
                              Text(
                                '${(r.confidence * 100).toStringAsFixed(1)}% · ${_date(r.timestampMs)}',
                                style: const TextStyle(decoration: TextDecoration.none, 
                                    fontSize: 12, color: AppTheme.muted),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.lock_outline_rounded,
                    size: 14, color: AppTheme.muted),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(s.privacy,
                      style: const TextStyle(decoration: TextDecoration.none, fontSize: 12, color: AppTheme.muted)),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  static String _date(int ms) {
    final d = DateTime.fromMillisecondsSinceEpoch(ms);
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(d.day)}/${two(d.month)} ${two(d.hour)}:${two(d.minute)}';
  }
}

class _Stat extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  const _Stat({required this.value, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.accent, size: 20),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: const TextStyle(decoration: TextDecoration.none, 
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.text)),
              Text(label,
                  style: const TextStyle(decoration: TextDecoration.none, fontSize: 12, color: AppTheme.muted)),
            ],
          ),
        ],
      ),
    );
  }
}
