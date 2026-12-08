import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/face.dart';
import '../domain/repositories.dart';
import 'embedding_spike_screen.dart';
import 'insert_screen.dart';
import 'l10n/app_localizations.dart';
import 'providers.dart';
import 'review_screen.dart';

class DeckScreen extends ConsumerWidget {
  const DeckScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final entries = ref.watch(entriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.deckTitle),
        actions: [
          IconButton(
            tooltip: l10n.startReview,
            icon: const Icon(Icons.play_arrow),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ReviewScreen()),
            ),
          ),
          IconButton(
            tooltip: l10n.addEntry,
            icon: const Icon(Icons.add),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const InsertScreen()),
            ),
          ),
          if (kDebugMode)
            IconButton(
              tooltip: 'Ruri embedding spike',
              icon: const Icon(Icons.science_outlined),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const EmbeddingSpikeScreen(),
                ),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: entries.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => _LoadError(
            onRetry: () => ref.invalidate(entriesProvider),
          ),
          data: (entries) => entries.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(l10n.noEntries, textAlign: TextAlign.center),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: entries.length,
                  itemBuilder: (context, index) =>
                      _EntryTile(entry: entries[index]),
                ),
        ),
      ),
    );
  }
}

class _EntryTile extends StatelessWidget {
  const _EntryTile({required this.entry});

  final EntryWithCards entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final directions = [
      for (final card in entry.cards)
        '${_faceLabel(card.promptFace, l10n)} → '
            '${_faceLabel(card.answerFace, l10n)}',
    ].join(' · ');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    entry.entry.kanji,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                Text(
                  l10n.cardsCount(entry.cards.length),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            if (entry.entry.hasReading)
              Text(entry.entry.reading, style: theme.textTheme.bodyMedium),
            Text(entry.entry.gloss),
            if (directions.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(directions, style: theme.textTheme.bodySmall),
            ],
          ],
        ),
      ),
    );
  }
}

String _faceLabel(Face face, AppLocalizations l10n) => switch (face) {
  Face.kanji => l10n.faceKanji,
  Face.reading => l10n.faceReading,
  Face.gloss => l10n.faceGloss,
};

class _LoadError extends StatelessWidget {
  const _LoadError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.loadError, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          FilledButton(onPressed: onRetry, child: Text(l10n.retry)),
        ],
      ),
    );
  }
}
