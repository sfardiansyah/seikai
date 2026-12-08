import 'dart:io';

import 'package:sqlite3/sqlite3.dart';

import 'dictionary_builder.dart';

/// Builds the bundled core dictionary pack and its Indonesian Gloss pack.
///
/// ```sh
/// dart run tool/build_dictionary.dart \
///   --jmdict jmdict-eng.json \
///   --jlpt JLPT_vocab_ALL.json \
///   --glosses tool/glosses/id.json \
///   --out assets/dictionary/core.sqlite
/// ```
///
/// Sources:
/// - https://github.com/scriptin/jmdict-simplified (JMdict, CC BY-SA 4.0)
/// - https://github.com/Bluskyo/JLPT_Vocabulary (tanos JLPT lists, CC BY)
Future<void> main(List<String> arguments) async {
  String? jmdict;
  String? jlpt;
  String? glosses;
  var output = 'assets/dictionary/core.sqlite';
  Set<int>? levels;

  for (var i = 0; i < arguments.length; i++) {
    switch (arguments[i]) {
      case '--jmdict':
        jmdict = arguments[++i];
      case '--jlpt':
        jlpt = arguments[++i];
      case '--glosses':
        glosses = arguments[++i];
      case '--out':
        output = arguments[++i];
      case '--levels':
        levels = {
          for (final level in arguments[++i].split(','))
            int.parse(level.trim()),
        };
      default:
        stderr.writeln('Unknown argument: ${arguments[i]}');
        exit(64);
    }
  }

  if (jmdict == null || jlpt == null) {
    stderr.writeln(
      'Usage: dart run tool/build_dictionary.dart '
      '--jmdict <jmdict.json> --jlpt <jlpt.json> [--glosses <translations.json>] '
      '[--out <path>] [--levels 5,4]',
    );
    exit(64);
  }
  if (levels != null && levels.any((level) => level < 1 || level > 5)) {
    stderr.writeln('JLPT levels must be between 1 and 5.');
    exit(64);
  }

  final count = await const DictionaryBuilder().build(
    jmdictJson: File(jmdict),
    jlptJson: File(jlpt),
    output: File(output),
    levels: levels,
    glosses: glosses == null ? null : File(glosses),
  );
  stdout.writeln('Wrote $count words to $output');
  _printCoverage(output);
}

/// Reports reviewed versus translated Glosses for the most common words.
void _printCoverage(String path) {
  final db = sqlite3.open(path, mode: OpenMode.readOnly);
  try {
    final all = db.select('''
      SELECT count(*) AS total,
             sum(CASE WHEN g.headword IS NOT NULL THEN 1 ELSE 0 END) AS translated,
             sum(CASE WHEN g.reviewed = 1 THEN 1 ELSE 0 END) AS reviewed
      FROM words w
      LEFT JOIN glosses g ON g.headword = w.headword AND g.reading = w.reading
    ''').single;
    stdout.writeln(
      'Gloss coverage: ${all['reviewed']} reviewed / '
      '${all['translated']} translated / ${all['total']} words',
    );

    // The acceptance floor: coverage is reported for at least the top 2000
    // words, ordered by how common JMdict marks them.
    final top = db.select('''
      WITH top AS (
        SELECT headword, reading FROM words
        ORDER BY common DESC, jlpt_level DESC, headword, reading
        LIMIT 2000
      )
      SELECT count(*) AS total,
             sum(CASE WHEN g.headword IS NOT NULL THEN 1 ELSE 0 END) AS translated,
             sum(CASE WHEN g.reviewed = 1 THEN 1 ELSE 0 END) AS reviewed
      FROM top t
      LEFT JOIN glosses g ON g.headword = t.headword AND g.reading = t.reading
    ''').single;
    stdout.writeln(
      'Top 2000: ${top['reviewed']} reviewed / '
      '${top['translated']} translated / ${top['total']} words',
    );

    for (final row in db.select('''
      SELECT w.jlpt_level AS level,
             count(*) AS total,
             sum(CASE WHEN g.reviewed = 1 THEN 1 ELSE 0 END) AS reviewed
      FROM words w
      LEFT JOIN glosses g ON g.headword = w.headword AND g.reading = w.reading
      GROUP BY w.jlpt_level
      ORDER BY w.jlpt_level DESC
    ''')) {
      stdout.writeln(
        '  N${row['level']}: ${row['reviewed']}/${row['total']} reviewed',
      );
    }
  } finally {
    db.close();
  }
}
