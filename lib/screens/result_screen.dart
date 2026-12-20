import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../app_state.dart';
import '../app_theme.dart';
import '../models/oral.dart';
import '../models/prediction.dart';
import '../models/scan_record.dart';
import '../services/store.dart';
import '../strings.dart';
import '../widgets/ui.dart';

class ResultScreen extends StatefulWidget {
  final Prediction prediction;
  final Uint8List imageBytes;
  final int elapsedMs;

  const ResultScreen({
    super.key,
    required this.prediction,
    required this.imageBytes,
    required this.elapsedMs,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  bool _saved = false;

  Future<void> _save() async {
    final record = ScanRecord(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      timestampMs: DateTime.now().millisecondsSinceEpoch,
      classIndex: widget.prediction.classIndex,
      confidence: widget.prediction.confidence,
      probabilities: widget.prediction.probs ?? const [],
    );
    final next = [record, ...gScans.value];
    gScans.value = next;
    await Store.saveScans(next);
    if (mounted) setState(() => _saved = true);
  }

  @override
  Widget build(BuildContext context) {
    final s = S(gArabic.value);
    final p = widget.prediction;
    final condition = kOral[p.classIndex.clamp(0, kOral.length - 1)];
    final percent = (p.confidence * 100).toStringAsFixed(1);

    final ranked = <MapEntry<int, double>>[];
    if (p.probs != null) {
      for (var i = 0; i < p.probs!.length; i++) {
        ranked.add(MapEntry(i, p.probs![i]));
      }
      ranked.sort((a, b) => b.value.compareTo(a.value));
    }

    return GradientScaffold(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 18, 0),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
                Text(s.result, style: Theme.of(context).textTheme.titleLarge),
                const Spacer(),
                Pill(
                  text: '${(widget.elapsedMs / 1000).toStringAsFixed(1)}s',
                  icon: Icons.timer_outlined,
                  color: AppTheme.accent,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
              children: [
                GlassCard(
                  padding: const EdgeInsets.all(12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      height: 190,
                      width: double.infinity,
                      child: Image.memory(widget.imageBytes, fit: BoxFit.cover),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                GlassCard(
                  gradient: const LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [Color(0xFF15343B), Color(0xFF14232F)],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.confidence,
                          style: const TextStyle(decoration: TextDecoration.none, 
                              fontSize: 13, color: AppTheme.muted)),
                      const SizedBox(height: 6),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(condition.label(s.ar),
                              style: Theme.of(context).textTheme.headlineMedium),
                          const Spacer(),
                          Text('$percent%',
                              style: const TextStyle(decoration: TextDecoration.none, 
                                fontSize: 26,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.primary,
                              )),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ConfidenceBar(value: p.confidence),
                    ],
                  ),
                ),
                if (ranked.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  SectionTitle(s.topClasses),
                  GlassCard(
                    child: Column(
                      children: ranked.take(4).map((e) {
                        final f = kOral[e.key.clamp(0, kOral.length - 1)];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 118,
                                child: Text(f.label(s.ar),
                                    style: const TextStyle(decoration: TextDecoration.none, 
                                        fontSize: 13, color: AppTheme.text)),
                              ),
                              Expanded(child: ConfidenceBar(value: e.value)),
                              const SizedBox(width: 10),
                              SizedBox(
                                width: 48,
                                child: Text(
                                  '${(e.value * 100).toStringAsFixed(1)}%',
                                  textAlign: TextAlign.end,
                                  style: const TextStyle(decoration: TextDecoration.none, 
                                      fontSize: 12, color: AppTheme.muted),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                SectionTitle(s.treatment),
                _InfoTile(
                  icon: Icons.healing_rounded,
                  title: s.treatment,
                  body: condition.treatment(s.ar),
                ),
                const SizedBox(height: 10),
                _InfoTile(
                  icon: Icons.medical_services_outlined,
                  title: s.surgery,
                  body: condition.medication(s.ar),
                ),
                const SizedBox(height: 10),
                _InfoTile(
                  icon: Icons.schedule_rounded,
                  title: s.recovery,
                  body: condition.advice(s.ar),
                ),
                const SizedBox(height: 18),
                GlassCard(
                  color: const Color(0xFF241E14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.info_outline_rounded,
                          color: AppTheme.amber, size: 18),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(s.disclaimer,
                            style: const TextStyle(decoration: TextDecoration.none, 
                                fontSize: 12.5, color: AppTheme.amber, height: 1.5)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                PrimaryButton(
                  label: _saved ? s.saved : s.saveResult,
                  icon: _saved ? Icons.check_rounded : Icons.bookmark_add_outlined,
                  onPressed: _saved ? null : _save,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  const _InfoTile({required this.icon, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppTheme.primary, size: 19),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(decoration: TextDecoration.none, 
                        fontSize: 13, color: AppTheme.muted)),
                const SizedBox(height: 4),
                Text(body,
                    style: const TextStyle(decoration: TextDecoration.none, 
                        fontSize: 14.5, color: AppTheme.text, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
