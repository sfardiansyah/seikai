import 'package:material_ui/material_ui.dart';

import 'l10n/app_localizations.dart';
import 'deck_screen.dart';

class SeikaiApp extends StatelessWidget {
  const SeikaiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: const [Locale('id'), Locale('en')],
      localeListResolutionCallback: (locales, supportedLocales) {
        for (final locale in locales ?? const <Locale>[]) {
          for (final supported in supportedLocales) {
            if (locale.languageCode == supported.languageCode) return supported;
          }
        }
        return const Locale('en');
      },
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3F6B4F)),
      ),
      home: const DeckScreen(),
    );
  }
}
