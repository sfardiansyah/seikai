import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../application/build_session.dart';
import '../domain/review.dart';
import 'embedding_spike_screen.dart';
import 'insert_screen.dart';
import 'l10n/app_localizations.dart';
import 'providers.dart';

class DeckScreen extends ConsumerStatefulWidget {
  const DeckScreen({super.key});

  @override
  ConsumerState<DeckScreen> createState() => _DeckScreenState();
}

class _DeckScreenState extends ConsumerState<DeckScreen> {
  final Stopwatch _responseTime = Stopwatch();
  int? _shownCardId;
  Review? _review;
  String? _chosen;
  bool _submitting = false;

  @override
  void dispose() {
    _responseTime.stop();
    super.dispose();
  }

  Future<void> _select(SessionCard sessionCard, String option) async {
    if (_review != null || _submitting) return;

    _responseTime.stop();
    setState(() => _submitting = true);

    try {
      final review = await ref.read(submitAnswerProvider)(
        sessionCard: sessionCard,
        chosen: option,
        responseMs: _responseTime.elapsedMilliseconds,
        now: DateTime.now(),
      );
      if (!mounted) return;
      setState(() {
        _review = review;
        _chosen = option;
        _submitting = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).loadError)),
      );
    }
  }

  void _next() {
    setState(() {
      _review = null;
      _chosen = null;
      _shownCardId = null;
    });
    ref.invalidate(sessionProvider);
    ref.invalidate(reviewCountProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(sessionProvider);

    ref.listen(sessionProvider, (previous, next) {
      final card = next.value;
      if (card != null && card.card.id != _shownCardId) {
        setState(() {
          _shownCardId = card.card.id;
          _review = null;
          _chosen = null;
          _responseTime
            ..reset()
            ..start();
        });
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.deckTitle),
        actions: [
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
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: session.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) => _LoadError(onRetry: _next),
            data: (sessionCard) => sessionCard == null
                ? _EmptySession()
                : _CardView(
                    sessionCard: sessionCard,
                    review: _review,
                    chosen: _chosen,
                    submitting: _submitting,
                    onSelect: (option) => _select(sessionCard, option),
                    onNext: _next,
                  ),
          ),
        ),
      ),
    );
  }
}

class _CardView extends StatelessWidget {
  const _CardView({
    required this.sessionCard,
    required this.review,
    required this.chosen,
    required this.submitting,
    required this.onSelect,
    required this.onNext,
  });

  final SessionCard sessionCard;
  final Review? review;
  final String? chosen;
  final bool submitting;
  final ValueChanged<String> onSelect;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final answered = review != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Spacer(),
        Text(
          sessionCard.prompt,
          textAlign: TextAlign.center,
          style: theme.textTheme.displayLarge,
        ),
        const SizedBox(height: 8),
        Text(
          l10n.answerPrompt,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge,
        ),
        const Spacer(),
        for (final option in sessionCard.options) ...[
          _OptionButton(
            label: option,
            isAnswer: option == sessionCard.answer,
            isChosen: option == chosen,
            answered: answered,
            enabled: !answered && !submitting,
            onPressed: () => onSelect(option),
          ),
          const SizedBox(height: 12),
        ],
        if (answered) ...[
          const SizedBox(height: 4),
          Text(
            review!.correct ? l10n.correct : l10n.incorrect(sessionCard.answer),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              color: review!.correct
                  ? Colors.green.shade700
                  : theme.colorScheme.error,
            ),
          ),
          const SizedBox(height: 8),
          FilledButton(onPressed: onNext, child: Text(l10n.next)),
        ],
      ],
    );
  }
}

class _OptionButton extends StatelessWidget {
  const _OptionButton({
    required this.label,
    required this.isAnswer,
    required this.isChosen,
    required this.answered,
    required this.enabled,
    required this.onPressed,
  });

  final String label;
  final bool isAnswer;
  final bool isChosen;
  final bool answered;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Color? background;
    if (answered) {
      if (isAnswer) background = Colors.green.shade600;
      if (isChosen && !isAnswer) background = theme.colorScheme.error;
    }

    return SizedBox(
      height: 56,
      child: FilledButton(
        onPressed: enabled ? onPressed : null,
        style: FilledButton.styleFrom(
          backgroundColor: background,
          disabledBackgroundColor: background,
          textStyle: theme.textTheme.titleMedium,
        ),
        child: Text(label),
      ),
    );
  }
}

class _EmptySession extends ConsumerWidget {
  const _EmptySession();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final reviewCount = ref.watch(reviewCountProvider);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.noCardsDue, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          reviewCount.when(
            loading: () => const SizedBox.shrink(),
            error: (error, stackTrace) => const SizedBox.shrink(),
            data: (count) => Text(l10n.reviewCount(count)),
          ),
        ],
      ),
    );
  }
}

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
