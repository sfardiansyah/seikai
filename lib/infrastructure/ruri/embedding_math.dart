import 'dart:math';
import 'dart:typed_data';

/// Mean-pools token vectors and L2-normalises the result.
///
/// [hidden] is the flattened `[tokens, dimension]` model output.
Float32List meanPoolAndNormalise(
  List<num> hidden,
  List<int> attentionMask,
  int dimension,
) {
  if (hidden.length != attentionMask.length * dimension) {
    throw ArgumentError(
      'hidden size ${hidden.length} does not match '
      '${attentionMask.length} tokens x $dimension dimensions',
    );
  }

  final pooled = Float32List(dimension);
  var tokens = 0;
  for (var token = 0; token < attentionMask.length; token++) {
    if (attentionMask[token] == 0) continue;
    final offset = token * dimension;
    for (var i = 0; i < dimension; i++) {
      pooled[i] += hidden[offset + i];
    }
    tokens++;
  }
  if (tokens == 0) throw ArgumentError('attention mask selects no tokens');

  var sumSquares = 0.0;
  for (var i = 0; i < dimension; i++) {
    pooled[i] /= tokens;
    sumSquares += pooled[i] * pooled[i];
  }
  final norm = sqrt(sumSquares);
  if (norm > 0) {
    for (var i = 0; i < dimension; i++) {
      pooled[i] /= norm;
    }
  }
  return pooled;
}

double cosineSimilarity(List<double> a, List<double> b) {
  if (a.length != b.length) {
    throw ArgumentError('vector lengths differ: ${a.length} vs ${b.length}');
  }
  var dot = 0.0;
  var aSquares = 0.0;
  var bSquares = 0.0;
  for (var i = 0; i < a.length; i++) {
    dot += a[i] * b[i];
    aSquares += a[i] * a[i];
    bSquares += b[i] * b[i];
  }
  final norm = sqrt(aSquares) * sqrt(bSquares);
  return norm == 0 ? 0 : dot / norm;
}

typedef RankedCandidate = ({String word, double score});

List<RankedCandidate> rankCandidates(
  List<double> query,
  Map<String, List<double>> candidates, {
  String? exclude,
  int limit = 5,
}) {
  final ranked = [
    for (final entry in candidates.entries)
      if (entry.key != exclude)
        (word: entry.key, score: cosineSimilarity(query, entry.value)),
  ]..sort((a, b) => b.score.compareTo(a.score));
  return ranked.take(limit).toList();
}
