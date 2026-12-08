/// A word looked up in the bundled dictionary pack.
class DictionaryWord {
  const DictionaryWord({
    required this.headword,
    required this.reading,
    required this.partOfSpeech,
    this.jlptLevel,
    this.common = false,
  });

  /// The Japanese spelling, or the Reading when the word has no kanji form.
  final String headword;

  /// The kana spelling.
  final String reading;

  /// JMdict part-of-speech tags, e.g. `n`, `v1`, `adj-i`.
  final List<String> partOfSpeech;

  /// JLPT level as its number (5 = N5 … 1 = N1), or null when unlisted.
  final int? jlptLevel;

  /// Whether JMdict marks the word as common.
  final bool common;
}

/// The dictionary pack used to suggest a Reading at insert and to find
/// homophones for Decoy generation.
abstract interface class ReadingSource {
  /// Words whose spelling or Reading exactly matches [text].
  Future<List<DictionaryWord>> search(String text);

  /// Words read as [reading], the homophone candidates for Reading Decoys.
  Future<List<DictionaryWord>> homophones(String reading);
}

/// Reviewed Indonesian Glosses from the bundled gloss pack.
abstract interface class GlossSource {
  /// The reviewed Indonesian Gloss for [headword] read as [reading], or null
  /// when the pack has no reviewed Gloss for that word. Unreviewed
  /// translations are never returned.
  Future<String?> gloss(String headword, String reading);
}
