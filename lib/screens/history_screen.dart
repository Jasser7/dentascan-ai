import 'package:flutter/material.dart';

import '../app_state.dart';
import '../app_theme.dart';
import '../models/oral.dart';
import '../services/store.dart';
import '../strings.dart';
import '../widgets/ui.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S(gArabic.value);
    return ValueListenableBuilder(
      valueListenable: gScans,
      builder: (context, scans, _) {
        if (scans.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.inbox_rounded, size: 52, color: AppTheme.muted),
                  const SizedBox(height: 14),
                  Text(s.emptyHistory,
                      style: Theme.of(context).textTheme.titleLarge,
                      textAlign: TextAlign.center),
                  const SizedBox(height: 8),
                  Text(s.emptyHistoryBody,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
          );
        }
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 4),
              child: Row(
                children: [
                  Text('${scans.length} ${s.scans}',
                      style: Theme.of(context).textTheme.bodyMedium),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () async {
                      gScans.value = [];
                      await Store.saveScans([]);
                    },
                    icon: const Icon(Icons.delete_outline_rounded, size: 18),
                    label: Text(s.deleteAll),
                    style: TextButton.styleFrom(foregroundColor: AppTheme.danger),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(18, 4, 18, 18),
                itemCount: scans.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, i) {
                  final r = scans[i];
                  final f = kOral[r.classIndex.clamp(0, kOral.length - 1)];
                  return GlassCard(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: const Icon(Icons.broken_image_outlined,
                              color: AppTheme.primary, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(f.label(s.ar),
                                  style: const TextStyle(decoration: TextDecoration.none, 
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15,
                                      color: AppTheme.text)),
                              const SizedBox(height: 3),
                              Text(
                                '${(r.confidence * 100).toStringAsFixed(1)}% · ${_format(r.timestampMs)}',
                                style: const TextStyle(decoration: TextDecoration.none, 
                                    fontSize: 12, color: AppTheme.muted),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () async {
                            final next = [...gScans.value]..removeAt(i);
                            gScans.value = next;
                            await Store.saveScans(next);
                          },
                          icon: const Icon(Icons.close_rounded,
                              size: 18, color: AppTheme.muted),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  static String _format(int ms) {
    final d = DateTime.fromMillisecondsSinceEpoch(ms);
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(d.day)}/${two(d.month)}/${d.year} · ${two(d.hour)}:${two(d.minute)}';
  }
}
