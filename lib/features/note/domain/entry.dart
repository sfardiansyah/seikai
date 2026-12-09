import 'face.dart';

/// A vocabulary item the user inserts: one Japanese word with its reading and
/// an Indonesian gloss.
class Entry {
  const Entry({
    required this.id,
    required this.kanji,
    required this.reading,
    required this.gloss,
  });

  final int id;
  final String kanji;
  final String reading;
  final String gloss;

  /// A word the dictionary or the user left without kana, or a kana-only word
  /// whose spelling is already its Reading, has no separate Reading Face.
  bool get hasReading => reading.isNotEmpty && reading != kanji;

  /// A stored Entry's copy of [entry] with its new [id].
  Entry withId(int id) =>
      Entry(id: id, kanji: kanji, reading: reading, gloss: gloss);

  String valueFor(Face face) => switch (face) {
    Face.kanji => kanji,
    Face.reading => reading,
    Face.gloss => gloss,
  };
}
