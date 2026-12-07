// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Seikai';

  @override
  String get deckTitle => 'Dek saya';

  @override
  String get answerPrompt => 'Pilih arti yang benar';

  @override
  String get next => 'Berikutnya';

  @override
  String get correct => 'Benar';

  @override
  String incorrect(String answer) {
    return 'Salah. Jawaban yang benar: $answer';
  }

  @override
  String get noCardsDue => 'Tidak ada kartu yang jatuh tempo.';

  @override
  String reviewCount(int count) {
    return 'Ulasan tersimpan: $count';
  }

  @override
  String get loadError => 'Kartu gagal dimuat.';

  @override
  String get retry => 'Coba lagi';
}
