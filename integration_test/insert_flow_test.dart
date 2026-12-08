import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:seikai/infrastructure/database.dart';
import 'package:seikai/infrastructure/dictionary/dictionary_pack.dart';
import 'package:seikai/infrastructure/entry_repository.dart';
import 'package:seikai/infrastructure/review_repository.dart';
import 'package:seikai/infrastructure/study_repository.dart';
import 'package:seikai/presentation/app.dart';
import 'package:seikai/presentation/providers.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('inserts a word offline and lists its six cards', (tester) async {
    tester.binding.platformDispatcher.localesTestValue = const [Locale('en')];
    addTearDown(tester.binding.platformDispatcher.clearLocalesTestValue);

    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final dictionary = await BundledDictionarySource.open();
    addTearDown(dictionary.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          entryRepositoryProvider.overrideWithValue(DriftEntryRepository(db)),
          studyRepositoryProvider.overrideWithValue(DriftStudyRepository(db)),
          reviewRepositoryProvider.overrideWithValue(DriftReviewRepository(db)),
          readingSourceProvider.overrideWithValue(dictionary),
          glossSourceProvider.overrideWithValue(dictionary),
        ],
        child: const SeikaiApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('My deck'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('entry.kanji')), '猫');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    final reading = tester.widget<TextField>(
      find.byKey(const Key('entry.reading')),
    );
    expect(reading.controller!.text, 'ねこ');
    final gloss = tester.widget<TextField>(
      find.byKey(const Key('entry.gloss')),
    );
    expect(gloss.controller!.text, 'kucing');

    await tester.enterText(find.byKey(const Key('entry.gloss')), 'kucing');
    await tester.pump();
    await tester.tap(find.byKey(const Key('entry.save')));
    await tester.pumpAndSettle();

    expect(find.text('猫'), findsOneWidget);
    expect(find.text('6 cards'), findsOneWidget);
  });
}
