import 'dart:convert';
import 'dart:io';

/// Exports the machine translations as a spreadsheet worksheet and imports the
/// reviewed result. The worksheet is the human review pass that gates which
/// Glosses the app may serve.
///
/// ```sh
/// dart run tool/review_glosses.dart --export
/// # edit tool/glosses/id.tsv in a spreadsheet: fix gloss, set reviewed to 1
/// dart run tool/review_glosses.dart --import
/// ```
///
/// The JSON file is the source of truth; the TSV is disposable.
Future<void> main(List<String> arguments) async {
  var entriesPath = 'tool/glosses/id.json';
  var worksheetPath = 'tool/glosses/id.tsv';
  var mode = '';

  for (var i = 0; i < arguments.length; i++) {
    switch (arguments[i]) {
      case '--export':
        mode = 'export';
      case '--import':
        mode = 'import';
      case '--entries':
        entriesPath = arguments[++i];
      case '--tsv':
        worksheetPath = arguments[++i];
      default:
        stderr.writeln('Unknown argument: ${arguments[i]}');
        exit(64);
    }
  }

  final entriesFile = File(entriesPath);
  final worksheetFile = File(worksheetPath);
  switch (mode) {
    case 'export':
      await exportWorksheet(entriesFile, worksheetFile);
    case 'import':
      await importWorksheet(entriesFile, worksheetFile);
    default:
      stderr.writeln(
        'Usage: dart run tool/review_glosses.dart --export|--import '
        '[--entries tool/glosses/id.json] [--tsv tool/glosses/id.tsv]',
      );
      exit(64);
  }
}

Future<void> exportWorksheet(File entries, File worksheet) async {
  final json = await _readEntries(entries);
  final rows = <String>['headword\treading\tenglish\tgloss\treviewed\tsource'];
  for (final entry in json['entries'] as List) {
    final map = entry as Map;
    rows.add(
      [
        _cell(map['headword']),
        _cell(map['reading']),
        _cell(map['english']),
        _cell(map['gloss']),
        map['reviewed'] == true ? '1' : '0',
        _cell(map['source']),
      ].join('\t'),
    );
  }
  await worksheet.parent.create(recursive: true);
  await worksheet.writeAsString('${rows.join('\n')}\n');
  stdout.writeln(
    'Exported ${rows.length - 1} entries to ${worksheet.path}. '
    'Set reviewed to 1 after checking a gloss, then run --import.',
  );
}

Future<void> importWorksheet(File entries, File worksheet) async {
  final json = await _readEntries(entries);
  final lines = await worksheet.readAsLines();
  if (lines.isEmpty) {
    stderr.writeln('${worksheet.path} is empty.');
    exit(65);
  }
  final header = lines.first.split('\t').map((cell) => cell.trim()).toList();
  int column(String name) {
    final index = header.indexOf(name);
    if (index < 0) {
      stderr.writeln('${worksheet.path} has no "$name" column.');
      exit(65);
    }
    return index;
  }

  final headwordColumn = column('headword');
  final readingColumn = column('reading');
  final glossColumn = column('gloss');
  final reviewedColumn = column('reviewed');

  final byKey = <String, Map>{
    for (final entry in (json['entries'] as List).cast<Map>())
      _key(entry['headword'] as String, entry['reading'] as String): entry,
  };
  var reviewed = 0;
  var changed = 0;
  for (final line in lines.skip(1)) {
    if (line.trim().isEmpty) continue;
    final cells = line.split('\t');
    if (cells.length <= reviewedColumn) {
      stderr.writeln('Malformed row: $line');
      exit(65);
    }
    final entry = byKey[_key(cells[headwordColumn], cells[readingColumn])];
    if (entry == null) {
      stderr.writeln('Unknown word in worksheet: $line');
      exit(65);
    }
    final gloss = cells[glossColumn].trim();
    if (gloss.isNotEmpty && gloss != entry['gloss']) {
      entry['gloss'] = gloss;
      changed++;
    }
    final flag = cells[reviewedColumn].trim().toLowerCase();
    entry['reviewed'] = flag == '1' || flag == 'true' || flag == 'yes';
    if (entry['reviewed'] == true) reviewed++;
  }

  await entries.writeAsString(
    '${const JsonEncoder.withIndent('  ').convert(json)}\n',
  );
  stdout.writeln(
    'Imported ${byKey.length} rows: $changed glosses edited, '
    '$reviewed marked reviewed.',
  );
  stdout.writeln('Rebuild the pack with --glosses ${entries.path}.');
}

Future<Map<String, Object?>> _readEntries(File file) async {
  if (!await file.exists()) {
    stderr.writeln('${file.path} does not exist.');
    exit(65);
  }
  return (jsonDecode(await file.readAsString()) as Map).cast<String, Object?>();
}

String _cell(Object? value) =>
    (value ?? '').toString().replaceAll(RegExp(r'[\t\r\n]+'), ' ').trim();

String _key(String headword, String reading) => '$headword\u0000$reading';
