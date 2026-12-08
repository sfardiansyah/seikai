import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seikai/domain/dictionary.dart';
import 'package:seikai/presentation/insert_screen.dart';
import 'package:seikai/presentation/l10n/app_localizations.dart';
import 'package:seikai/presentation/providers.dart';

void main() {
  Widget app(ReadingSource source) => ProviderScope(
    overrides: [readingSourceProvider.overrideWithValue(source)],
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('id'),
      home: const InsertScreen(),
    ),
  );

  testWidgets('typing a kanji word suggests its Reading and part of speech', (
    tester,
  ) async {
    await tester.pumpWidget(app(const FakeReadingSource()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '猫');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('ねこ · kata benda · JLPT N5'), findsOneWidget);
  });

  testWidgets('a word absent from the dictionary shows a clear empty result', (
    tester,
  ) async {
    await tester.pumpWidget(app(const FakeReadingSource()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '犬');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('Tidak ada di kamus.'), findsOneWidget);
  });

  testWidgets('part-of-speech tags are grouped into a learner category', (
    tester,
  ) async {
    await tester.pumpWidget(app(const FakeReadingSource()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '食べる');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('たべる · kata kerja · JLPT N5'), findsOneWidget);
  });

  testWidgets('a dictionary read failure shows an error instead of crashing', (
    tester,
  ) async {
    await tester.pumpWidget(app(const FailingReadingSource()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '猫');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('Kamus gagal dimuat.'), findsOneWidget);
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
    '食べる' => const [_eat],
    _ => const [],
  };

  @override
  Future<List<DictionaryWord>> homophones(String reading) async => const [];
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
