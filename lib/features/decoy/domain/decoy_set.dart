import '../../note/domain/face.dart';

/// The three wrong options stored for one Answer Face. Every Card with that
/// Answer Face shares the set.
class DecoySet {
  const DecoySet({
    required this.id,
    required this.entryId,
    required this.answerFace,
    required this.decoys,
  });

  final int id;
  final int entryId;
  final Face answerFace;
  final List<String> decoys;
}
