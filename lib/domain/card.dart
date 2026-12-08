import 'entry.dart';
import 'face.dart';

/// The Faces of one Card before it is persisted and given an id.
class CardFaces {
  const CardFaces(this.prompt, this.answer);

  final Face prompt;
  final Face answer;

  @override
  bool operator ==(Object other) =>
      other is CardFaces && other.prompt == prompt && other.answer == answer;

  @override
  int get hashCode => Object.hash(prompt, answer);

  @override
  String toString() => 'CardFaces($prompt, $answer)';
}

/// Every direction between distinct Faces: six Cards, or two when the Entry
/// has no Reading, so no Card asks about a Face that does not exist.
List<CardFaces> materialiseCards(Entry entry) {
  final faces = entry.hasReading
      ? Face.values
      : const [Face.kanji, Face.gloss];
  return [
    for (final prompt in faces)
      for (final answer in faces)
        if (prompt != answer) CardFaces(prompt, answer),
  ];
}

/// One review direction over an Entry, pairing a Prompt Face with an Answer
/// Face.
class Card {
  const Card({
    required this.id,
    required this.entryId,
    required this.promptFace,
    required this.answerFace,
  });

  final int id;
  final int entryId;
  final Face promptFace;
  final Face answerFace;
}
