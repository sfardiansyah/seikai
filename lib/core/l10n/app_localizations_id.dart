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

  @override
  String get addEntry => 'Tambah entri';

  @override
  String get japaneseSpelling => 'Tulisan Jepang';

  @override
  String get reading => 'Bacaan';

  @override
  String get gloss => 'Arti';

  @override
  String get save => 'Simpan';

  @override
  String get saveError => 'Entri gagal disimpan.';

  @override
  String get duplicateEntry => 'Kata ini sudah ada di dek.';

  @override
  String get noEntries => 'Belum ada entri. Tambahkan kata untuk mulai.';

  @override
  String get review => 'Ulasan';

  @override
  String get startReview => 'Mulai ulasan';

  @override
  String cardsCount(int count) {
    return '$count kartu';
  }

  @override
  String get faceKanji => 'kanji';

  @override
  String get faceReading => 'bacaan';

  @override
  String get faceGloss => 'arti';

  @override
  String get dictionaryNoMatch => 'Tidak ada di kamus.';

  @override
  String get lookupError => 'Kamus gagal dimuat.';

  @override
  String jlptLevel(int level) {
    return 'JLPT N$level';
  }

  @override
  String get posNoun => 'kata benda';

  @override
  String get posVerb => 'kata kerja';

  @override
  String get posAdjective => 'kata sifat';

  @override
  String get posAdverb => 'kata keterangan';

  @override
  String get posExpression => 'ungkapan';

  @override
  String get posConjunction => 'konjungsi';

  @override
  String get posParticle => 'partikel';

  @override
  String get posCounter => 'kata bantu bilangan';

  @override
  String get posPrefix => 'awalan';

  @override
  String get posSuffix => 'akhiran';

  @override
  String get posOther => 'lainnya';
}
