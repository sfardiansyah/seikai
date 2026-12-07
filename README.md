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
