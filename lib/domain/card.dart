import 'face.dart';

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
