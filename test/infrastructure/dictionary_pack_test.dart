import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:seikai/infrastructure/dictionary/dictionary_pack.dart';

import '../../tool/dictionary_builder.dart';

void main() {
  late Directory directory;
  late File pack;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('seikai_dictionary');
    pack = File('${directory.path}/core.sqlite');
    final count = await const DictionaryBuilder().build(
      jmdictJson: File('test/fixtures/dictionary/jmdict.json'),
      jlptJson: File('test/fixtures/dictionary/jlpt.json'),
      glosses: File('test/fixtures/dictionary/glosses.json'),
      output: pack,
    );
    expect(count, 5);
  });

  tearDown(() => directory.delete(recursive: true));

  test('build keeps only the requested JLPT levels', () async {
    final source = SqliteDictionarySource.open(pack);
    addTearDown(source.close);

    expect(await source.search('挨拶'), isEmpty);
  });

  test('search suggests the Reading and part of speech', () async {
    final source = SqliteDictionarySource.open(pack);
    addTearDown(source.close);

    final words = await source.search('猫');

    expect(words, hasLength(1));
    expect(words.single.reading, 'ねこ');
    expect(words.single.partOfSpeech, ['n']);
    expect(words.single.jlptLevel, 5);
    expect(words.single.common, isTrue);
  });

  test('homophones returns the words sharing a reading', () async {
    final source = SqliteDictionarySource.open(pack);
    addTearDown(source.close);

    final words = await source.homophones('こうこう');

    expect(words.map((word) => word.headword), containsAll(['高校', '孝行']));
    expect(words.every((word) => word.reading == 'こうこう'), isTrue);
  });

  test('kana-keyed JLPT words are searchable as typed', () async {
    final source = SqliteDictionarySource.open(pack);
    addTearDown(source.close);

    final words = await source.search('ねこ');

    expect(words.map((word) => word.headword), containsAll(['猫', 'ねこ']));
  });

  test('a word outside the pack returns an empty result', () async {
    final source = SqliteDictionarySource.open(pack);
    addTearDown(source.close);

    expect(await source.search('犬'), isEmpty);
    expect(await source.search('  '), isEmpty);
    expect(await source.homophones('いぬ'), isEmpty);
  });

  test('a reviewed Gloss is served with the word', () async {
    final source = SqliteDictionarySource.open(pack);
    addTearDown(source.close);

    expect(await source.gloss('猫', 'ねこ'), 'kucing');
  });

  test('an unreviewed translation is never served', () async {
    final source = SqliteDictionarySource.open(pack);
    addTearDown(source.close);

    expect(await source.gloss('学校', 'がっこう'), isNull);
  });

  test('a word outside the pack has no Gloss', () async {
    final source = SqliteDictionarySource.open(pack);
    addTearDown(source.close);

    expect(await source.gloss('犬', 'いぬ'), isNull);
    expect(await source.gloss('猫', 'いぬ'), isNull);
    expect(await source.gloss('', ''), isNull);
  });

  test('the bundled core pack is searchable', () async {
    final source = SqliteDictionarySource.open(
      File('assets/dictionary/core.sqlite'),
    );
    addTearDown(source.close);

    expect((await source.search('猫')).single.reading, 'ねこ');
    expect(await source.gloss('猫', 'ねこ'), 'kucing');
    expect(
      (await source.homophones('あつい')).map((word) => word.headword),
      containsAll(['暑い', '熱い', '厚い']),
    );
    for (final kana in ['こちら', 'する', 'ある', 'ここ']) {
      expect(await source.search(kana), isNotEmpty, reason: kana);
    }
    expect(await source.search('ぴゃらぴゃら'), isEmpty);
  });
}
