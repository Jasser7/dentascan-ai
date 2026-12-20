import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';

import '../models/prediction.dart';

const bool onDevice = true;

@JS('dentalPredict')
external JSPromise<JSString> _dentalPredict(JSString dataUrl);

/// Calls the TensorFlow.js bridge declared in web/inference.js.
Future<Prediction> predictOral(Uint8List bytes, String mimeType) async {
  final dataUrl = 'data:$mimeType;base64,${base64Encode(bytes)}';
  final JSString raw;
  try {
    raw = await _dentalPredict(dataUrl.toJS).toDart;
  } catch (e) {
    throw Exception('inference bridge unavailable: $e');
  }
  final decoded = jsonDecode(raw.toDart) as Map<String, dynamic>;
  if (decoded['error'] != null) {
    throw Exception(decoded['error'].toString());
  }
  final probs = (decoded['probs'] as List)
      .map((e) => (e as num).toDouble())
      .toList(growable: false);
  var best = 0;
  for (var i = 1; i < probs.length; i++) {
    if (probs[i] > probs[best]) best = i;
  }
  return Prediction(classIndex: best, confidence: probs[best], probs: probs);
}
