import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seikai/domain/dictionary.dart';
import 'package:seikai/domain/entry.dart';
import 'package:seikai/presentation/insert_screen.dart';
import 'package:seikai/presentation/l10n/app_localizations.dart';
import 'package:seikai/presentation/providers.dart';

import '../support/fake_entry_repository.dart';

const _kanjiField = Key('entry.kanji');
const _readingField = Key('entry.reading');
const _glossField = Key('entry.gloss');
const _saveButton = Key('entry.save');

void main() {
  Widget app({
    ReadingSource source = const FakeReadingSource(),
    GlossSource gloss = const FakeGlossSource(),
    FakeEntryRepository? entries,
  }) => ProviderScope(
    overrides: [
      readingSourceProvider.overrideWithValue(source),
      glossSourceProvider.overrideWithValue(gloss),
      entryRepositoryProvider.overrideWithValue(
        entries ?? FakeEntryRepository(),
      ),
    ],
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('id'),
      home: const InsertScreen(),
    ),
  );

  String textOf(WidgetTester tester, Key key) =>
      tester.widget<TextField>(find.byKey(key)).controller!.text;

  testWidgets('typing a kanji word suggests its Reading and part of speech', (
    tester,
  ) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), '猫');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('ねこ · kata benda · JLPT N5'), findsOneWidget);
  });

  testWidgets('a word absent from the dictionary shows a clear empty result', (
    tester,
  ) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), '犬');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('Tidak ada di kamus.'), findsOneWidget);
  });

  testWidgets('part-of-speech tags are grouped into a learner category', (
    tester,
  ) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), '食べる');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('たべる · kata kerja · JLPT N5'), findsOneWidget);
  });

  testWidgets('a dictionary read failure shows an error instead of crashing', (
    tester,
  ) async {
    await tester.pumpWidget(app(source: const FailingReadingSource()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), '猫');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('Kamus gagal dimuat.'), findsOneWidget);
  });

  testWidgets('a dictionary word prefills an editable Reading', (tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), '猫');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(textOf(tester, _readingField), 'ねこ');

    await tester.enterText(find.byKey(_readingField), 'ねこちゃん');
    expect(textOf(tester, _readingField), 'ねこちゃん');
  });

  testWidgets('a reviewed dictionary word prefills an editable Gloss', (
    tester,
  ) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), '猫');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(textOf(tester, _glossField), 'kucing');

    await tester.enterText(find.byKey(_glossField), 'kucing rumahan');
    expect(textOf(tester, _glossField), 'kucing rumahan');
  });

  testWidgets('a word without a reviewed Gloss leaves the field empty', (
    tester,
  ) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), '食べる');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(textOf(tester, _glossField), isEmpty);
  });

  testWidgets('tapping a suggestion fills the spelling, Reading and Gloss', (
    tester,
  ) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), 'ねこ');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    await tester.tap(find.text('猫'));
    await tester.pumpAndSettle();

    expect(textOf(tester, _kanjiField), '猫');
    expect(textOf(tester, _readingField), 'ねこ');
    expect(textOf(tester, _glossField), 'kucing');
  });

  testWidgets('saving a dictionary word creates six Cards', (tester) async {
    final entries = FakeEntryRepository();
    await tester.pumpWidget(app(entries: entries));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), '猫');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(_glossField), 'kucing');
    await tester.pump();
    await tester.tap(find.byKey(_saveButton));
    await tester.pumpAndSettle();

    expect(entries.entries, hasLength(1));
    expect(entries.entries.single.kanji, '猫');
    expect(entries.entries.single.reading, 'ねこ');
    expect(entries.entries.single.gloss, 'kucing');
    expect(entries.cardsFor(entries.entries.single.id), hasLength(6));
  });

  testWidgets('a word missing from the dictionary saves without a Reading', (
    tester,
  ) async {
    final entries = FakeEntryRepository();
    await tester.pumpWidget(app(entries: entries));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), '犬');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(_glossField), 'anjing');
    await tester.pump();
    await tester.tap(find.byKey(_saveButton));
    await tester.pumpAndSettle();

    expect(entries.entries.single.kanji, '犬');
    expect(entries.entries.single.reading, '');
    expect(entries.cardsFor(entries.entries.single.id), hasLength(2));
  });

  testWidgets('a new dictionary word replaces a manual Reading edit', (
    tester,
  ) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), '猫');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(_readingField), 'ねこちゃん');

    await tester.enterText(find.byKey(_kanjiField), '食べる');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(textOf(tester, _readingField), 'たべる');
  });

  testWidgets('typing a kana Reading prefills the Reading field', (
    tester,
  ) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), 'ねこ');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(textOf(tester, _readingField), 'ねこ');
  });

  testWidgets('a pending lookup cannot overwrite a tapped suggestion', (
    tester,
  ) async {
    final source = PendingReadingSource();
    await tester.pumpWidget(app(source: source));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), '猫');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), '食べる');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('猫'));
    await tester.pump();

    source.release();
    await tester.pumpAndSettle();

    expect(textOf(tester, _kanjiField), '猫');
    expect(textOf(tester, _readingField), 'ねこ');
  });

  testWidgets('a duplicate word shows a message and is not saved', (
    tester,
  ) async {
    final entries = FakeEntryRepository();
    await entries.add(
      const Entry(id: 0, kanji: '猫', reading: 'ねこ', gloss: 'kucing'),
      const [],
      DateTime.now(),
    );
    await tester.pumpWidget(app(entries: entries));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(_kanjiField), '猫');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(_glossField), 'kucing');
    await tester.pump();
    await tester.tap(find.byKey(_saveButton));
    await tester.pumpAndSettle();

    expect(find.text('Kata ini sudah ada di dek.'), findsOneWidget);
    expect(entries.entries, hasLength(1));
  });
}

class FakeReadingSource implements ReadingSource {
  const FakeReadingSource();

  static const _cat = DictionaryWord(
    headword: '猫',
    reading: 'ねこ',
    partOfSpeech: ['n'],
    jlptLevel: 5,
    common: true,
  );

  static const _eat = DictionaryWord(
    headword: '食べる',
    reading: 'たべる',
    partOfSpeech: ['v1', 'vt'],
    jlptLevel: 5,
    common: true,
  );

  @override
  Future<List<DictionaryWord>> search(String text) async => switch (text) {
    '猫' => const [_cat],
    'ねこ' => const [_cat],
    '食べる' => const [_eat],
    _ => const [],
  };

  @override
  Future<List<DictionaryWord>> homophones(String reading) async => const [];
}

class FakeGlossSource implements GlossSource {
  const FakeGlossSource();

  @override
  Future<String?> gloss(String headword, String reading) async =>
      headword == '猫' && reading == 'ねこ' ? 'kucing' : null;
}

class FailingReadingSource implements ReadingSource {
  const FailingReadingSource();

  @override
  Future<List<DictionaryWord>> search(String text) async =>
      throw StateError('unreadable');

  @override
  Future<List<DictionaryWord>> homophones(String reading) async =>
      throw StateError('unreadable');
}

class PendingReadingSource implements ReadingSource {
  final _pending = Completer<void>();

  static const _cat = DictionaryWord(
    headword: '猫',
    reading: 'ねこ',
    partOfSpeech: ['n'],
    jlptLevel: 5,
    common: true,
  );

  static const _eat = DictionaryWord(
    headword: '食べる',
    reading: 'たべる',
    partOfSpeech: ['v1', 'vt'],
    jlptLevel: 5,
    common: true,
  );

  void release() => _pending.complete();

  @override
  Future<List<DictionaryWord>> search(String text) async {
    if (text == '食べる') {
      await _pending.future;
      return const [_eat];
    }
    return text == '猫' ? const [_cat] : const [];
  }

  @override
  Future<List<DictionaryWord>> homophones(String reading) async => const [];
}
