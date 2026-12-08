import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../domain/dictionary.dart';

/// Reads the dictionary pack, a read-only SQLite file.
class SqliteDictionarySource implements ReadingSource, GlossSource {
  SqliteDictionarySource(this._db);

  factory SqliteDictionarySource.open(File file) =>
      SqliteDictionarySource(sqlite3.open(file.path, mode: OpenMode.readOnly));

  final Database _db;

  @override
  Future<List<DictionaryWord>> search(String text) async => _query(
    'SELECT headword, reading, part_of_speech, jlpt_level, common '
    'FROM words WHERE headword = ? OR reading = ? '
    'ORDER BY CASE WHEN headword = ? THEN 0 ELSE 1 END, '
    'common DESC, jlpt_level DESC, headword',
    [text, text, text],
  );

  @override
  Future<List<DictionaryWord>> homophones(String reading) async => _query(
    'SELECT headword, reading, part_of_speech, jlpt_level, common '
    'FROM words WHERE reading = ? '
    'ORDER BY common DESC, jlpt_level DESC, headword',
    [reading],
  );

  @override
  Future<String?> gloss(String headword, String reading) async {
    final spelling = headword.trim();
    final kana = reading.trim();
    if (spelling.isEmpty || kana.isEmpty) return null;
    final rows = _db.select(
      'SELECT gloss FROM glosses '
      'WHERE headword = ? AND reading = ? AND reviewed = 1',
      [spelling, kana],
    );
    return rows.isEmpty ? null : rows.first['gloss'] as String;
  }

  List<DictionaryWord> _query(String sql, List<Object?> parameters) {
    final query = (parameters.first as String).trim();
    if (query.isEmpty) return const [];

    return [
      for (final row in _db.select(sql, parameters))
        DictionaryWord(
          headword: row['headword'] as String,
          reading: row['reading'] as String,
          partOfSpeech: switch (row['part_of_speech'] as String) {
            '' => const [],
            final tags => tags.split(','),
          },
          jlptLevel: row['jlpt_level'] as int?,
          common: (row['common'] as int) == 1,
        ),
    ];
  }

  void close() => _db.close();
}

/// Opens the core pack bundled as an asset.
class BundledDictionarySource {
  static const assetPath = 'assets/dictionary/core.sqlite';

  // Bump when the bundled pack's schema or data must replace a cached copy;
  // first-launch downloads (#10) replace this versioning with checksums.
  static const _cacheVersion = 2;

  static Future<SqliteDictionarySource> open() async {
    final directory = Directory(
      '${(await getApplicationSupportDirectory()).path}/dictionary',
    );
    final file = File('${directory.path}/core.$_cacheVersion.sqlite');
    if (!await file.exists()) {
      final data = await rootBundle.load(assetPath);
      await directory.create(recursive: true);
      final part = File('${file.path}.part');
      await part.writeAsBytes(
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      );
      await part.rename(file.path);
      // shortcut: the cached copy is never refreshed; first-launch downloads
      // (#10) own asset versioning and checksums.
    }
    return SqliteDictionarySource.open(file);
  }
}
