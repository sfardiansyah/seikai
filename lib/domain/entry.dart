import 'face.dart';

/// A vocabulary item the user inserts: one Japanese word with its reading and
/// an Indonesian gloss.
class Entry {
  const Entry({
    required this.id,
    required this.kanji,
    required this.reading,
    required this.gloss,
    this.glossLanguage = 'id',
  });

  final int id;
  final String kanji;
  final String reading;
  final String gloss;
  final String glossLanguage;

  String valueFor(Face face) => switch (face) {
    Face.kanji => kanji,
    Face.reading => reading,
    Face.gloss => gloss,
  };
}
