import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/dictionary.dart';
import 'l10n/app_localizations.dart';
import 'providers.dart';

/// Looks words up in the bundled dictionary while the user types.
class InsertScreen extends ConsumerStatefulWidget {
  const InsertScreen({super.key});

  @override
  ConsumerState<InsertScreen> createState() => _InsertScreenState();
}

class _InsertScreenState extends ConsumerState<InsertScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;
  int _request = 0;
  List<DictionaryWord>? _matches;
  bool _failed = false;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String text) {
    _debounce?.cancel();
    final request = ++_request;
    final query = text.trim();
    if (query.isEmpty) {
      setState(() {
        _matches = null;
        _failed = false;
      });
      return;
    }
    _debounce = Timer(
      const Duration(milliseconds: 250),
      () => _lookup(query, request),
    );
  }

  Future<void> _lookup(String query, int request) async {
    try {
      final matches = await ref.read(readingSourceProvider).search(query);
      if (!mounted || request != _request) return;
      setState(() {
        _matches = matches;
        _failed = false;
      });
    } catch (_) {
      if (!mounted || request != _request) return;
      setState(() {
        _matches = null;
        _failed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.addEntry)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              onChanged: _onChanged,
              decoration: InputDecoration(
                labelText: l10n.japaneseSpelling,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            if (_failed)
              Text(
                l10n.lookupError,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              )
            else if (_matches case final matches? when matches.isEmpty)
              Text(l10n.dictionaryNoMatch)
            else if (_matches case final matches?)
              for (final word in matches) _Suggestion(word: word),
          ],
        ),
      ),
    );
  }
}

class _Suggestion extends StatelessWidget {
  const _Suggestion({required this.word});

  final DictionaryWord word;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final details = [
      if (word.headword != word.reading) word.reading,
      _partOfSpeech(word.partOfSpeech, l10n),
      if (word.jlptLevel case final level?) l10n.jlptLevel(level),
    ].join(' · ');

    return Card(
      child: ListTile(title: Text(word.headword), subtitle: Text(details)),
    );
  }
}

/// Groups JMdict tags into the vocabulary categories a learner recognises.
String _partOfSpeech(List<String> tags, AppLocalizations l10n) {
  final labels = <String>{};
  for (final tag in tags) {
    if (tag == 'n' || tag.startsWith('n-') || tag == 'pn') {
      labels.add(l10n.posNoun);
    } else if (tag.startsWith('v') || tag.startsWith('aux-v')) {
      labels.add(l10n.posVerb);
    } else if (tag.startsWith('adj')) {
      labels.add(l10n.posAdjective);
    } else if (tag.startsWith('adv')) {
      labels.add(l10n.posAdverb);
    } else if (tag == 'exp') {
      labels.add(l10n.posExpression);
    } else if (tag == 'conj') {
      labels.add(l10n.posConjunction);
    } else if (tag == 'prt') {
      labels.add(l10n.posParticle);
    } else if (tag == 'ctr') {
      labels.add(l10n.posCounter);
    } else if (tag == 'pref') {
      labels.add(l10n.posPrefix);
    } else if (tag == 'suf') {
      labels.add(l10n.posSuffix);
    }
  }
  return labels.isEmpty ? l10n.posOther : labels.join(', ');
}
