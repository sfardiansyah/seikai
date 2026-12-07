// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Seikai';

  @override
  String get deckTitle => 'My deck';

  @override
  String get answerPrompt => 'Choose the correct meaning';

  @override
  String get next => 'Next';

  @override
  String get correct => 'Correct';

  @override
  String incorrect(String answer) {
    return 'Wrong. The correct answer is: $answer';
  }

  @override
  String get noCardsDue => 'No cards are due.';

  @override
  String reviewCount(int count) {
    return 'Reviews saved: $count';
  }

  @override
  String get loadError => 'Could not load the card.';

  @override
  String get retry => 'Try again';
}
