/// Result of one analysis.
class Prediction {
  final int classIndex;
  final double confidence;

  /// Full per-class probabilities when the model runs on device.
  final List<double>? probs;

  const Prediction({
    required this.classIndex,
    required this.confidence,
    this.probs,
  });
}
