import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../models/oral.dart';
import '../models/prediction.dart';

const bool onDevice = false;

/// Base URL of the FastAPI server (see `server/`). Set at build time:
///   flutter build apk --dart-define=DENTAL_API=http://10.0.2.2:8000
const String _apiBase = String.fromEnvironment('DENTAL_API');

Future<Prediction> predictOral(Uint8List bytes, String mimeType) async {
  if (_apiBase.isEmpty) {
    throw Exception(
        'No inference server configured. Build with --dart-define=DENTAL_API=http://<host>:8000');
  }
  final request = http.MultipartRequest('POST', Uri.parse('$_apiBase/predict'))
    ..files.add(http.MultipartFile.fromBytes('file', bytes, filename: 'xray.jpg'));
  final streamed = await request.send();
  final body = await streamed.stream.bytesToString();
  if (streamed.statusCode != 200) {
    throw Exception('Server error ${streamed.statusCode}: $body');
  }
  final data = jsonDecode(body) as Map<String, dynamic>;
  final label = (data['class'] ?? data['prediction'] ?? '').toString();
  final confidence = ((data['confidence'] ?? 0) as num).toDouble() / 100.0;
  var index = kOral.indexWhere(
      (f) => f.en.toLowerCase() == label.toLowerCase());
  if (index < 0) index = 0;
  return Prediction(classIndex: index, confidence: confidence);
}
