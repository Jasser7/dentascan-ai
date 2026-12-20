import 'package:flutter/material.dart';

import '../app_state.dart';
import '../app_theme.dart';
import '../strings.dart';
import '../widgets/ui.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S(gArabic.value);
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 6, 18, 18),
      children: [
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: AppTheme.brand,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.all(10),
                    child: Image.asset('assets/images/logo_white.png'),
                  ),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.appName,
                          style: Theme.of(context).textTheme.titleLarge),
                      Text('v1.0.0',
                          style: const TextStyle(decoration: TextDecoration.none, 
                              fontSize: 12, color: AppTheme.muted)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(s.aboutBody, style: Theme.of(context).textTheme.bodyLarge),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SectionTitle(s.modelInfo),
        GlassCard(
          child: Column(
            children: const [
              _Row(label: 'Model', value: 'EfficientNet-B0 · 5 classes'),
              _Row(label: 'Input', value: '224 × 224 RGB'),
              _Row(label: 'Classes', value: '5 oral conditions'),
              _Row(label: 'Runtime', value: 'ONNX Runtime Web'),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SectionTitle(s.techStack),
        GlassCard(
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              Pill(text: 'Flutter'),
              Pill(text: 'Dart'),
              Pill(text: 'ONNX Runtime', color: AppTheme.accent),
              Pill(text: 'FastAPI', color: AppTheme.accent),
              Pill(text: 'PyTorch', color: AppTheme.accent),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GlassCard(
          color: const Color(0xFF241E14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.warning_amber_rounded,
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
      ],
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  const _Row({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Text(label, style: const TextStyle(decoration: TextDecoration.none, fontSize: 13, color: AppTheme.muted)),
          const Spacer(),
          Text(value,
              style: const TextStyle(decoration: TextDecoration.none, 
                  fontSize: 13, color: AppTheme.text, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
