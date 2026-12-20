import 'dart:convert';

/// One saved analysis.
class ScanRecord {
  final String id;
  final int timestampMs;
  final int classIndex;
  final double confidence;
  final List<double> probabilities;

  ScanRecord({
    required this.id,
    required this.timestampMs,
    required this.classIndex,
    required this.confidence,
    required this.probabilities,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'ts': timestampMs,
        'classIndex': classIndex,
        'confidence': confidence,
        'probs': probabilities,
      };

  factory ScanRecord.fromJson(Map<String, dynamic> json) => ScanRecord(
        id: json['id'] as String,
        timestampMs: json['ts'] as int,
        classIndex: json['classIndex'] as int,
        confidence: (json['confidence'] as num).toDouble(),
        probabilities: (json['probs'] as List)
            .map((e) => (e as num).toDouble())
            .toList(growable: false),
      );

  static String encodeList(List<ScanRecord> records) =>
      jsonEncode(records.map((r) => r.toJson()).toList());

  static List<ScanRecord> decodeList(String? raw) {
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List;
      return list
          .map((e) => ScanRecord.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }
}
