import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'domain/dictionary.dart';
import 'infrastructure/database.dart';
import 'infrastructure/dictionary/dictionary_pack.dart';
import 'infrastructure/entry_repository.dart';
import 'infrastructure/review_repository.dart';
import 'infrastructure/study_repository.dart';
import 'presentation/app.dart';
import 'presentation/l10n/app_localizations.dart';
import 'presentation/load_error.dart';
import 'presentation/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const StartupApp());
}

typedef AppServices = ({
  AppDatabase db,
  ReadingSource reading,
  GlossSource gloss,
});

/// Opens the local database and the bundled dictionary pack.
Future<AppServices> openAppServices() async {
  final db = AppDatabase(driftDatabase(name: 'seikai'));
  try {
    final dictionary = await BundledDictionarySource.open();
    return (db: db, reading: dictionary, gloss: dictionary);
  } catch (_) {
    await db.close();
    rethrow;
  }
}

/// Shows a retry screen when startup fails instead of a blank app.
class StartupApp extends StatefulWidget {
  const StartupApp({super.key, this.open = openAppServices});

  final Future<AppServices> Function() open;

  @override
  State<StartupApp> createState() => _StartupAppState();
}

class _StartupAppState extends State<StartupApp> {
  late Future<AppServices> _services;

  @override
  void initState() {
    super.initState();
    _services = widget.open();
  }

  void _retry() {
    setState(() {
      _services = widget.open();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<AppServices>(
      future: _services,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final services = snapshot.requireData;
          return ProviderScope(
            overrides: [
              entryRepositoryProvider.overrideWithValue(
                DriftEntryRepository(services.db),
              ),
              studyRepositoryProvider.overrideWithValue(
                DriftStudyRepository(services.db),
              ),
              reviewRepositoryProvider.overrideWithValue(
                DriftReviewRepository(services.db),
              ),
              readingSourceProvider.overrideWithValue(services.reading),
              glossSourceProvider.overrideWithValue(services.gloss),
            ],
            child: const SeikaiApp(),
          );
        }
        return _StartupFrame(
          child: snapshot.hasError
              ? SafeArea(child: LoadError(onRetry: _retry))
              : const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}

class _StartupFrame extends StatelessWidget {
  const _StartupFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: const [Locale('id'), Locale('en')],
    home: Scaffold(body: child),
  );
}
