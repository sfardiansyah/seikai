# Seikai

Japanese vocabulary flashcards for Indonesian speakers. Each word is reviewed as
multiple-choice questions, and the choice itself grades the card.

This is the walking skeleton: one hardcoded Entry, one Card, four options, a
persisted Review, and a fixed one-day schedule.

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

Inputs:

- JMdict via [jmdict-simplified](https://github.com/scriptin/jmdict-simplified)
  (`jmdict-eng-*.json`, CC BY-SA 4.0).
- JLPT levels via [Bluskyo/JLPT_Vocabulary](https://github.com/Bluskyo/JLPT_Vocabulary)
  (`JLPT_vocab_ALL.json`, tanos lists, CC BY).

The script keeps only the levels passed with `--levels` (default `5,4`).
