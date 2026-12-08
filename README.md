# Seikai

Japanese vocabulary flashcards for Indonesian speakers. Each word is reviewed as
multiple-choice questions, and the choice itself grades the card.

This is the insert flow: type a Japanese word, accept or edit the suggested
Reading and the prefilled Indonesian Gloss, and the Entry materialises six
Cards (two when it has no Reading). Only Glosses marked reviewed in the Gloss
pack are prefilled. The deck lists what has been added; the review screen still
uses the walking-skeleton scheduler.

Decoy generation is the next slice, so newly inserted Cards stay out of the
review queue until they have a Decoy Set. The on-device plan for that slice is
in [docs/plans/on-device-decoy-pipeline.md](docs/plans/on-device-decoy-pipeline.md);
the first model bake-off is in
[docs/experiments/2026-12-08-on-device-model-bake-off.md](docs/experiments/2026-12-08-on-device-model-bake-off.md).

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
  --glosses tool/glosses/id.json \
  --out assets/dictionary/core.sqlite
```

Inputs are the JMdict, JLPT and Gloss sources credited below. The script keeps
only the levels passed with `--levels` (default `5,4`) and prints reviewed
versus translated coverage for the top 2000 words.

## Translate and review Glosses

`tool/glosses/id.json` holds the Indonesian Gloss for every core word with its
`reviewed` flag. `tool/translate_glosses.dart` fills missing or changed entries
from JMdict English glosses and preserves review decisions:

```sh
dart run tool/translate_glosses.dart \
  --jmdict jmdict-eng.json \
  --dictionary assets/dictionary/core.sqlite
```

Machine translations start unreviewed. To review them, export a spreadsheet,
correct the Glosses and set `reviewed` to `1`, then import it:

```sh
dart run tool/review_glosses.dart --export
# edit tool/glosses/id.tsv
dart run tool/review_glosses.dart --import
```

Re-run `build_dictionary.dart` afterwards. Unreviewed Glosses are stored but
never served to the app.

## Dictionary data and licences

The bundled `assets/dictionary/core.sqlite` is a modified, reduced subset of:

- **JMdict**, © Electronic Dictionary Research and Development Group (EDRDG),
  via [jmdict-simplified](https://github.com/scriptin/jmdict-simplified),
  licensed under
  [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
  Changes: reduced to the N5–N4 word list, readings and parts of speech
  normalised into the app's pack schema, JLPT levels joined in, and the English
  glosses machine-translated into Indonesian (`tool/glosses/id.json`). The
  translation output is a derivative of JMdict and carries the same licence.
- **JLPT vocabulary lists** by Jonathan Waller
  ([tanos.co.uk](https://www.tanos.co.uk/jlpt/)), licensed under
  [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), distributed as
  JSON by [Bluskyo/JLPT_Vocabulary](https://github.com/Bluskyo/JLPT_Vocabulary)
  (MIT).

The generated pack is distributed under the same CC BY-SA 4.0 terms as JMdict.
The app code is separate from that data licence.
