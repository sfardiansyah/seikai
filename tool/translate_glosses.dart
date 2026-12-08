import 'dart:convert';
import 'dart:io';

import 'package:sqlite3/sqlite3.dart';

/// Translates the core pack's JMdict English glosses to Indonesian and writes
/// the review worksheet the dictionary builder consumes.
///
/// ```sh
/// dart run tool/translate_glosses.dart \
///   --jmdict jmdict-eng.json \
///   --dictionary assets/dictionary/core.sqlite \
///   --out tool/glosses/id.json
/// ```
///
/// Machine translations start unreviewed. A human flips `reviewed` to true
/// for entries they have checked; rerunning preserves the flag while the
/// English source is unchanged.
Future<void> main(List<String> arguments) async {
  String? jmdictPath;
  String? dictionaryPath;
  var outputPath = 'tool/glosses/id.json';
  var batchSize = 40;

  for (var i = 0; i < arguments.length; i++) {
    switch (arguments[i]) {
      case '--jmdict':
        jmdictPath = arguments[++i];
      case '--dictionary':
        dictionaryPath = arguments[++i];
      case '--out':
        outputPath = arguments[++i];
      case '--batch':
        batchSize = int.parse(arguments[++i]);
      default:
        stderr.writeln('Unknown argument: ${arguments[i]}');
        exit(64);
    }
  }

  if (jmdictPath == null || dictionaryPath == null) {
    stderr.writeln(
      'Usage: dart run tool/translate_glosses.dart '
      '--jmdict <jmdict.json> --dictionary <core.sqlite> '
      '[--out <id.json>] [--batch 40]',
    );
    exit(64);
  }
  if (batchSize < 1) {
    stderr.writeln('--batch must be at least 1.');
    exit(64);
  }

  final words = _readWords(dictionaryPath);
  final jmdict = jsonDecode(await File(jmdictPath).readAsString()) as Map;
  final byId = <String, Map>{};
  final byReading = <String, Map>{};
  for (final word in (jmdict['words'] as List).cast<Map>()) {
    final english = _firstEnglish(word);
    if (english == null) continue;
    byId[word['id'] as String] = word;
    for (final kana in (word['kana'] as List? ?? const []).cast<Map>()) {
      byReading.putIfAbsent(kana['text'] as String, () => word);
    }
  }

  final existing = await _readExisting(outputPath);
  final entries = <String, Map<String, Object?>>{};
  final pending = <_Pending>[];
  for (final word in words) {
    final headword = word['headword'] as String;
    final reading = word['reading'] as String;
    final id = word['jmdict_id'] as int?;
    var source = id == null ? byReading[reading] : byId['$id'];
    // The JLPT list keeps some kana compounds; the dictionary stores the base
    // word (コピーする → コピー, ゆっくりと → ゆっくり).
    source ??= byReading[reading.replaceFirst(RegExp(r'(する|と)$'), '')];
    final english = source == null ? null : _firstEnglish(source);
    if (english == null) {
      stderr.writeln('No English source for $headword ($reading)');
      continue;
    }

    final key = _key(headword, reading);
    final previous = existing[key];
    if (previous != null && previous['english'] == english) {
      entries[key] = previous;
      continue;
    }
    pending.add(
      _Pending(
        key: key,
        headword: headword,
        reading: reading,
        english: english,
        source: 'jmdict:${source!['id']}',
      ),
    );
  }

  stdout.writeln(
    '${words.length} words, ${entries.length} reused, ${pending.length} to translate',
  );
  for (var start = 0; start < pending.length; start += batchSize) {
    final end = start + batchSize < pending.length
        ? start + batchSize
        : pending.length;
    final batch = pending.sublist(start, end);
    final translations = await _translate([
      for (final item in batch) _translationInput(item.english),
    ]);
    for (var i = 0; i < batch.length; i++) {
      final item = batch[i];
      final gloss = _cleanTranslation(translations[i], item.english);
      if (gloss.isEmpty) {
        stderr.writeln('Empty translation for ${item.headword}');
        continue;
      }
      entries[item.key] = {
        'headword': item.headword,
        'reading': item.reading,
        'english': item.english,
        'gloss': gloss,
        'source': item.source,
        'reviewed': false,
      };
    }
    stdout.writeln('Translated $end/${pending.length}');
  }

  final sorted = entries.values.toList()
    ..sort((a, b) {
      final byWord = (a['headword'] as String).compareTo(
        b['headword'] as String,
      );
      return byWord != 0
          ? byWord
          : (a['reading'] as String).compareTo(b['reading'] as String);
    });
  final output = File(outputPath);
  await output.parent.create(recursive: true);
  await output.writeAsString(
    '${const JsonEncoder.withIndent('  ').convert({'source': 'Machine-translated from JMdict English glosses', 'entries': sorted})}\n',
  );

  final reviewed = sorted.where((entry) => entry['reviewed'] == true).length;
  stdout.writeln(
    'Wrote ${sorted.length} glosses to $outputPath ($reviewed reviewed)',
  );
}

List<Row> _readWords(String path) {
  final db = sqlite3.open(path, mode: OpenMode.readOnly);
  try {
    return db.select('''
      SELECT headword, reading, jmdict_id FROM words
      ORDER BY common DESC, jlpt_level DESC, headword, reading
    ''');
  } finally {
    db.close();
  }
}

String? _firstEnglish(Map word) {
  for (final sense in (word['sense'] as List? ?? const []).cast<Map>()) {
    for (final gloss in (sense['gloss'] as List? ?? const []).cast<Map>()) {
      if ((gloss['lang'] as String? ?? 'eng') == 'eng') {
        return gloss['text'] as String;
      }
    }
  }
  return null;
}

Future<Map<String, Map<String, Object?>>> _readExisting(String path) async {
  final file = File(path);
  if (!await file.exists()) return {};
  final json = jsonDecode(await file.readAsString()) as Map;
  return {
    for (final entry in (json['entries'] as List? ?? const []).cast<Map>())
      _key(entry['headword'] as String, entry['reading'] as String): entry
          .cast<String, Object?>(),
  };
}

Future<List<String>> _translate(List<String> texts) async {
  final client = HttpClient();
  try {
    final query = [
      for (final text in texts) 'q=${Uri.encodeQueryComponent(text)}',
    ].join('&');
    final uri = Uri.parse(
      'https://translate.googleapis.com/translate_a/t'
      '?client=gtx&sl=en&tl=id&$query',
    );
    Object? error;
    for (var attempt = 0; attempt < 3; attempt++) {
      try {
        final request = await client.getUrl(uri);
        final response = await request.close();
        final body = await response.transform(utf8.decoder).join();
        if (response.statusCode != HttpStatus.ok) {
          throw HttpException(body, uri: uri);
        }
        final decoded = jsonDecode(body);
        final translated = switch (decoded) {
          final List list => list.cast<String>(),
          final String text => [text],
          _ => throw const FormatException('Unexpected translation response'),
        };
        if (translated.length != texts.length) {
          throw FormatException(
            'Expected ${texts.length} translations, got ${translated.length}',
          );
        }
        return translated;
      } catch (exception) {
        error = exception;
        await Future<void>.delayed(Duration(seconds: 1 << attempt));
      }
    }
    throw StateError('Translation failed: $error');
  } finally {
    client.close(force: true);
  }
}

/// JMdict glosses carry dictionary notes that make the machine translation
/// wordy or wrong: `to buy` becomes "untuk membeli" and `class (group of
/// students)` becomes a sentence. Translate the core gloss instead.
String _translationInput(String english) {
  final core = english
      .replaceAll(RegExp(r'\s*\([^)]*\)'), '')
      .replaceFirst(RegExp(r'^to\s+'), '')
      .replaceFirst(RegExp(r'\.+\s*$'), '')
      .trim();
  return core.isEmpty ? english : core;
}

String _cleanTranslation(String translation, String english) {
  var gloss = translation
      .replaceFirst(RegExp(r'^untuk\s+', caseSensitive: false), '')
      .replaceFirst(RegExp(r'\.+\s*$'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  final englishIsAcronym =
      english.length > 1 && english == english.toUpperCase();
  if (gloss.length > 1 && gloss == gloss.toUpperCase() && !englishIsAcronym) {
    gloss = gloss.toLowerCase();
  }
  return gloss;
}

String _key(String headword, String reading) => '$headword\u0000$reading';

class _Pending {
  const _Pending({
    required this.key,
    required this.headword,
    required this.reading,
    required this.english,
    required this.source,
  });

  final String key;
  final String headword;
  final String reading;
  final String english;
  final String source;
}
