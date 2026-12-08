# Seikai

Japanese vocabulary flashcards for Indonesian speakers. Each word is reviewed as
multiple-choice questions, and the choice itself grades the card.

This is the insert flow: type a Japanese word, accept or edit the suggested
Reading, type an Indonesian gloss, and the Entry materialises six Cards (two
when it has no Reading). The deck lists what has been added; the review screen
still uses the walking-skeleton scheduler.

Decoy generation is the next slice, so newly inserted Cards stay out of the
review queue until they have a Decoy Set.

## Run

```sh
flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Test

```sh
flutter test
```

## Rebuild the dictionary pack

The bundled N5–N4 pack is generated, not hand-edited:

```sh
dart run tool/build_dictionary.dart \
  --jmdict jmdict-eng.json \
  --jlpt JLPT_vocab_ALL.json \
  --out assets/dictionary/core.sqlite
```

Inputs are the JMdict and JLPT sources credited below. The script keeps only
the levels passed with `--levels` (default `5,4`).

## Dictionary data and licences

The bundled `assets/dictionary/core.sqlite` is a modified, reduced subset of:

- **JMdict**, © Electronic Dictionary Research and Development Group (EDRDG),
  via [jmdict-simplified](https://github.com/scriptin/jmdict-simplified),
  licensed under
  [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
  Changes: reduced to the N5–N4 word list, English glosses dropped, readings
  and parts of speech normalised into the app's pack schema, and JLPT levels
  joined in.
- **JLPT vocabulary lists** by Jonathan Waller
  ([tanos.co.uk](https://www.tanos.co.uk/jlpt/)), licensed under
  [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), distributed as
  JSON by [Bluskyo/JLPT_Vocabulary](https://github.com/Bluskyo/JLPT_Vocabulary)
  (MIT).

The generated pack is distributed under the same CC BY-SA 4.0 terms as JMdict.
The app code is separate from that data licence.
