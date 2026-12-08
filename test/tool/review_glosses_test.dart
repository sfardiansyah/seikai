import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/review_glosses.dart';

void main() {
  late Directory directory;
  late File entries;
  late File worksheet;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('seikai_glosses');
    entries = File('${directory.path}/id.json');
    worksheet = File('${directory.path}/id.tsv');
    await entries.writeAsString(
      const JsonEncoder.withIndent('  ').convert({
        'source': 'test',
        'entries': [
          {
            'headword': '猫',
            'reading': 'ねこ',
            'english': 'cat',
            'gloss': 'kucing',
            'source': 'jmdict:1',
            'reviewed': false,
          },
          {
            'headword': '学校',
            'reading': 'がっこう',
            'english': 'school',
            'gloss': 'sekolah',
            'source': 'jmdict:2',
            'reviewed': false,
          },
        ],
      }),
    );
  });

  tearDown(() => directory.delete(recursive: true));

  test('export writes a spreadsheet with a reviewed column', () async {
    await exportWorksheet(entries, worksheet);

    final lines = await worksheet.readAsLines();
    expect(lines.first, contains('reviewed'));
    expect(lines, hasLength(3));
    expect(lines[1], contains('猫'));
    expect(lines[1].split('\t').last, 'jmdict:1');
  });

  test('import applies edited glosses and reviewed flags', () async {
    await exportWorksheet(entries, worksheet);
    final lines = await worksheet.readAsLines();
    final cells = lines[1].split('\t');
    cells[3] = 'kucing peliharaan';
    cells[4] = '1';
    lines[1] = cells.join('\t');
    await worksheet.writeAsString('${lines.join('\n')}\n');

    await importWorksheet(entries, worksheet);

    final json = jsonDecode(await entries.readAsString()) as Map;
    final saved = (json['entries'] as List).cast<Map>();
    expect(saved.first['gloss'], 'kucing peliharaan');
    expect(saved.first['reviewed'], isTrue);
    expect(saved.last['gloss'], 'sekolah');
    expect(saved.last['reviewed'], isFalse);
  });
}
