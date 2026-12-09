import 'dart:io';

import 'dictionary_builder.dart';

/// Builds the dictionary pack from JMdict and the JLPT vocabulary list.
///
/// ```sh
/// dart run tool/build_dictionary.dart \
///   --jmdict jmdict-eng.json \
///   --jlpt JLPT_vocab_ALL.json \
///   --out assets/dictionary/core.sqlite
/// ```
///
/// Sources:
/// - https://github.com/scriptin/jmdict-simplified (JMdict, CC BY-SA 4.0)
/// - https://github.com/Bluskyo/JLPT_Vocabulary (tanos JLPT lists, CC BY)
Future<void> main(List<String> arguments) async {
  String? jmdict;
  String? jlpt;
  var output = 'assets/dictionary/core.sqlite';
  Set<int>? levels;

  for (var i = 0; i < arguments.length; i++) {
    switch (arguments[i]) {
      case '--jmdict':
        jmdict = arguments[++i];
      case '--jlpt':
        jlpt = arguments[++i];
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
      '--jmdict <jmdict.json> --jlpt <jlpt.json> '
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
  );
  stdout.writeln('Wrote $count words to $output');
}
