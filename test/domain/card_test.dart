import 'package:flutter_test/flutter_test.dart';
import 'package:seikai/domain/card.dart';
import 'package:seikai/domain/entry.dart';
import 'package:seikai/domain/face.dart';

void main() {
  test('an Entry with a Reading materialises six Cards in both directions', () {
    const entry = Entry(
      id: 1,
      kanji: '猫',
      reading: 'ねこ',
      gloss: 'kucing',
    );

    expect(materialiseCards(entry), const [
      CardFaces(Face.kanji, Face.reading),
      CardFaces(Face.kanji, Face.gloss),
      CardFaces(Face.reading, Face.kanji),
      CardFaces(Face.reading, Face.gloss),
      CardFaces(Face.gloss, Face.kanji),
      CardFaces(Face.gloss, Face.reading),
    ]);
  });

  test('an Entry without a Reading materialises only the two Cards it can answer', () {
    const entry = Entry(id: 1, kanji: 'ねこ', reading: '', gloss: 'kucing');

    expect(materialiseCards(entry), const [
      CardFaces(Face.kanji, Face.gloss),
      CardFaces(Face.gloss, Face.kanji),
    ]);
  });
}
