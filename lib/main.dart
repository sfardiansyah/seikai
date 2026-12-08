import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'infrastructure/database.dart';
import 'infrastructure/dictionary/dictionary_pack.dart';
import 'infrastructure/review_repository.dart';
import 'infrastructure/seeder.dart';
import 'infrastructure/study_repository.dart';
import 'presentation/app.dart';
import 'presentation/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final db = AppDatabase(driftDatabase(name: 'seikai'));
  await WalkingSkeletonSeeder(db).seedIfEmpty();
  final dictionary = await BundledReadingSource.open();

  runApp(
    ProviderScope(
      overrides: [
        studyRepositoryProvider.overrideWithValue(DriftStudyRepository(db)),
        reviewRepositoryProvider.overrideWithValue(DriftReviewRepository(db)),
        readingSourceProvider.overrideWithValue(dictionary),
      ],
      child: const SeikaiApp(),
    ),
  );
}
