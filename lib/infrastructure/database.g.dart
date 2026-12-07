// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $EntriesTable extends Entries with TableInfo<$EntriesTable, EntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _kanjiMeta = const VerificationMeta('kanji');
  @override
  late final GeneratedColumn<String> kanji = GeneratedColumn<String>(
    'kanji',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readingMeta = const VerificationMeta(
    'reading',
  );
  @override
  late final GeneratedColumn<String> reading = GeneratedColumn<String>(
    'reading',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _glossMeta = const VerificationMeta('gloss');
  @override
  late final GeneratedColumn<String> gloss = GeneratedColumn<String>(
    'gloss',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _glossLanguageMeta = const VerificationMeta(
    'glossLanguage',
  );
  @override
  late final GeneratedColumn<String> glossLanguage = GeneratedColumn<String>(
    'gloss_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('id'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kanji,
    reading,
    gloss,
    glossLanguage,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<EntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('kanji')) {
      context.handle(
        _kanjiMeta,
        kanji.isAcceptableOrUnknown(data['kanji']!, _kanjiMeta),
      );
    } else if (isInserting) {
      context.missing(_kanjiMeta);
    }
    if (data.containsKey('reading')) {
      context.handle(
        _readingMeta,
        reading.isAcceptableOrUnknown(data['reading']!, _readingMeta),
      );
    } else if (isInserting) {
      context.missing(_readingMeta);
    }
    if (data.containsKey('gloss')) {
      context.handle(
        _glossMeta,
        gloss.isAcceptableOrUnknown(data['gloss']!, _glossMeta),
      );
    } else if (isInserting) {
      context.missing(_glossMeta);
    }
    if (data.containsKey('gloss_language')) {
      context.handle(
        _glossLanguageMeta,
        glossLanguage.isAcceptableOrUnknown(
          data['gloss_language']!,
          _glossLanguageMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      kanji: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kanji'],
      )!,
      reading: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reading'],
      )!,
      gloss: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gloss'],
      )!,
      glossLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gloss_language'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $EntriesTable createAlias(String alias) {
    return $EntriesTable(attachedDatabase, alias);
  }
}

class EntryRow extends DataClass implements Insertable<EntryRow> {
  final int id;
  final String kanji;
  final String reading;
  final String gloss;
  final String glossLanguage;
  final DateTime createdAt;
  const EntryRow({
    required this.id,
    required this.kanji,
    required this.reading,
    required this.gloss,
    required this.glossLanguage,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['kanji'] = Variable<String>(kanji);
    map['reading'] = Variable<String>(reading);
    map['gloss'] = Variable<String>(gloss);
    map['gloss_language'] = Variable<String>(glossLanguage);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  EntriesCompanion toCompanion(bool nullToAbsent) {
    return EntriesCompanion(
      id: Value(id),
      kanji: Value(kanji),
      reading: Value(reading),
      gloss: Value(gloss),
      glossLanguage: Value(glossLanguage),
      createdAt: Value(createdAt),
    );
  }

  factory EntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EntryRow(
      id: serializer.fromJson<int>(json['id']),
      kanji: serializer.fromJson<String>(json['kanji']),
      reading: serializer.fromJson<String>(json['reading']),
      gloss: serializer.fromJson<String>(json['gloss']),
      glossLanguage: serializer.fromJson<String>(json['glossLanguage']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'kanji': serializer.toJson<String>(kanji),
      'reading': serializer.toJson<String>(reading),
      'gloss': serializer.toJson<String>(gloss),
      'glossLanguage': serializer.toJson<String>(glossLanguage),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  EntryRow copyWith({
    int? id,
    String? kanji,
    String? reading,
    String? gloss,
    String? glossLanguage,
    DateTime? createdAt,
  }) => EntryRow(
    id: id ?? this.id,
    kanji: kanji ?? this.kanji,
    reading: reading ?? this.reading,
    gloss: gloss ?? this.gloss,
    glossLanguage: glossLanguage ?? this.glossLanguage,
    createdAt: createdAt ?? this.createdAt,
  );
  EntryRow copyWithCompanion(EntriesCompanion data) {
    return EntryRow(
      id: data.id.present ? data.id.value : this.id,
      kanji: data.kanji.present ? data.kanji.value : this.kanji,
      reading: data.reading.present ? data.reading.value : this.reading,
      gloss: data.gloss.present ? data.gloss.value : this.gloss,
      glossLanguage: data.glossLanguage.present
          ? data.glossLanguage.value
          : this.glossLanguage,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EntryRow(')
          ..write('id: $id, ')
          ..write('kanji: $kanji, ')
          ..write('reading: $reading, ')
          ..write('gloss: $gloss, ')
          ..write('glossLanguage: $glossLanguage, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, kanji, reading, gloss, glossLanguage, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EntryRow &&
          other.id == this.id &&
          other.kanji == this.kanji &&
          other.reading == this.reading &&
          other.gloss == this.gloss &&
          other.glossLanguage == this.glossLanguage &&
          other.createdAt == this.createdAt);
}

class EntriesCompanion extends UpdateCompanion<EntryRow> {
  final Value<int> id;
  final Value<String> kanji;
  final Value<String> reading;
  final Value<String> gloss;
  final Value<String> glossLanguage;
  final Value<DateTime> createdAt;
  const EntriesCompanion({
    this.id = const Value.absent(),
    this.kanji = const Value.absent(),
    this.reading = const Value.absent(),
    this.gloss = const Value.absent(),
    this.glossLanguage = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  EntriesCompanion.insert({
    this.id = const Value.absent(),
    required String kanji,
    required String reading,
    required String gloss,
    this.glossLanguage = const Value.absent(),
    required DateTime createdAt,
  }) : kanji = Value(kanji),
       reading = Value(reading),
       gloss = Value(gloss),
       createdAt = Value(createdAt);
  static Insertable<EntryRow> custom({
    Expression<int>? id,
    Expression<String>? kanji,
    Expression<String>? reading,
    Expression<String>? gloss,
    Expression<String>? glossLanguage,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kanji != null) 'kanji': kanji,
      if (reading != null) 'reading': reading,
      if (gloss != null) 'gloss': gloss,
      if (glossLanguage != null) 'gloss_language': glossLanguage,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  EntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? kanji,
    Value<String>? reading,
    Value<String>? gloss,
    Value<String>? glossLanguage,
    Value<DateTime>? createdAt,
  }) {
    return EntriesCompanion(
      id: id ?? this.id,
      kanji: kanji ?? this.kanji,
      reading: reading ?? this.reading,
      gloss: gloss ?? this.gloss,
      glossLanguage: glossLanguage ?? this.glossLanguage,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (kanji.present) {
      map['kanji'] = Variable<String>(kanji.value);
    }
    if (reading.present) {
      map['reading'] = Variable<String>(reading.value);
    }
    if (gloss.present) {
      map['gloss'] = Variable<String>(gloss.value);
    }
    if (glossLanguage.present) {
      map['gloss_language'] = Variable<String>(glossLanguage.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EntriesCompanion(')
          ..write('id: $id, ')
          ..write('kanji: $kanji, ')
          ..write('reading: $reading, ')
          ..write('gloss: $gloss, ')
          ..write('glossLanguage: $glossLanguage, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $CardsTable extends Cards with TableInfo<$CardsTable, CardRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entryMeta = const VerificationMeta('entry');
  @override
  late final GeneratedColumn<int> entry = GeneratedColumn<int>(
    'entry',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES entries (id)',
    ),
  );
  static const VerificationMeta _promptFaceMeta = const VerificationMeta(
    'promptFace',
  );
  @override
  late final GeneratedColumn<String> promptFace = GeneratedColumn<String>(
    'prompt_face',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _answerFaceMeta = const VerificationMeta(
    'answerFace',
  );
  @override
  late final GeneratedColumn<String> answerFace = GeneratedColumn<String>(
    'answer_face',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueMeta = const VerificationMeta('due');
  @override
  late final GeneratedColumn<DateTime> due = GeneratedColumn<DateTime>(
    'due',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lapsesMeta = const VerificationMeta('lapses');
  @override
  late final GeneratedColumn<int> lapses = GeneratedColumn<int>(
    'lapses',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _stabilityMeta = const VerificationMeta(
    'stability',
  );
  @override
  late final GeneratedColumn<double> stability = GeneratedColumn<double>(
    'stability',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<double> difficulty = GeneratedColumn<double>(
    'difficulty',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastReviewMeta = const VerificationMeta(
    'lastReview',
  );
  @override
  late final GeneratedColumn<DateTime> lastReview = GeneratedColumn<DateTime>(
    'last_review',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entry,
    promptFace,
    answerFace,
    due,
    reps,
    lapses,
    stability,
    difficulty,
    lastReview,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cards';
  @override
  VerificationContext validateIntegrity(
    Insertable<CardRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entry')) {
      context.handle(
        _entryMeta,
        entry.isAcceptableOrUnknown(data['entry']!, _entryMeta),
      );
    } else if (isInserting) {
      context.missing(_entryMeta);
    }
    if (data.containsKey('prompt_face')) {
      context.handle(
        _promptFaceMeta,
        promptFace.isAcceptableOrUnknown(data['prompt_face']!, _promptFaceMeta),
      );
    } else if (isInserting) {
      context.missing(_promptFaceMeta);
    }
    if (data.containsKey('answer_face')) {
      context.handle(
        _answerFaceMeta,
        answerFace.isAcceptableOrUnknown(data['answer_face']!, _answerFaceMeta),
      );
    } else if (isInserting) {
      context.missing(_answerFaceMeta);
    }
    if (data.containsKey('due')) {
      context.handle(
        _dueMeta,
        due.isAcceptableOrUnknown(data['due']!, _dueMeta),
      );
    } else if (isInserting) {
      context.missing(_dueMeta);
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    }
    if (data.containsKey('lapses')) {
      context.handle(
        _lapsesMeta,
        lapses.isAcceptableOrUnknown(data['lapses']!, _lapsesMeta),
      );
    }
    if (data.containsKey('stability')) {
      context.handle(
        _stabilityMeta,
        stability.isAcceptableOrUnknown(data['stability']!, _stabilityMeta),
      );
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    }
    if (data.containsKey('last_review')) {
      context.handle(
        _lastReviewMeta,
        lastReview.isAcceptableOrUnknown(data['last_review']!, _lastReviewMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CardRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CardRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entry: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}entry'],
      )!,
      promptFace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt_face'],
      )!,
      answerFace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answer_face'],
      )!,
      due: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      )!,
      lapses: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lapses'],
      )!,
      stability: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stability'],
      ),
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}difficulty'],
      ),
      lastReview: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_review'],
      ),
    );
  }

  @override
  $CardsTable createAlias(String alias) {
    return $CardsTable(attachedDatabase, alias);
  }
}

class CardRow extends DataClass implements Insertable<CardRow> {
  final int id;
  final int entry;
  final String promptFace;
  final String answerFace;
  final DateTime due;
  final int reps;
  final int lapses;
  final double? stability;
  final double? difficulty;
  final DateTime? lastReview;
  const CardRow({
    required this.id,
    required this.entry,
    required this.promptFace,
    required this.answerFace,
    required this.due,
    required this.reps,
    required this.lapses,
    this.stability,
    this.difficulty,
    this.lastReview,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entry'] = Variable<int>(entry);
    map['prompt_face'] = Variable<String>(promptFace);
    map['answer_face'] = Variable<String>(answerFace);
    map['due'] = Variable<DateTime>(due);
    map['reps'] = Variable<int>(reps);
    map['lapses'] = Variable<int>(lapses);
    if (!nullToAbsent || stability != null) {
      map['stability'] = Variable<double>(stability);
    }
    if (!nullToAbsent || difficulty != null) {
      map['difficulty'] = Variable<double>(difficulty);
    }
    if (!nullToAbsent || lastReview != null) {
      map['last_review'] = Variable<DateTime>(lastReview);
    }
    return map;
  }

  CardsCompanion toCompanion(bool nullToAbsent) {
    return CardsCompanion(
      id: Value(id),
      entry: Value(entry),
      promptFace: Value(promptFace),
      answerFace: Value(answerFace),
      due: Value(due),
      reps: Value(reps),
      lapses: Value(lapses),
      stability: stability == null && nullToAbsent
          ? const Value.absent()
          : Value(stability),
      difficulty: difficulty == null && nullToAbsent
          ? const Value.absent()
          : Value(difficulty),
      lastReview: lastReview == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReview),
    );
  }

  factory CardRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CardRow(
      id: serializer.fromJson<int>(json['id']),
      entry: serializer.fromJson<int>(json['entry']),
      promptFace: serializer.fromJson<String>(json['promptFace']),
      answerFace: serializer.fromJson<String>(json['answerFace']),
      due: serializer.fromJson<DateTime>(json['due']),
      reps: serializer.fromJson<int>(json['reps']),
      lapses: serializer.fromJson<int>(json['lapses']),
      stability: serializer.fromJson<double?>(json['stability']),
      difficulty: serializer.fromJson<double?>(json['difficulty']),
      lastReview: serializer.fromJson<DateTime?>(json['lastReview']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entry': serializer.toJson<int>(entry),
      'promptFace': serializer.toJson<String>(promptFace),
      'answerFace': serializer.toJson<String>(answerFace),
      'due': serializer.toJson<DateTime>(due),
      'reps': serializer.toJson<int>(reps),
      'lapses': serializer.toJson<int>(lapses),
      'stability': serializer.toJson<double?>(stability),
      'difficulty': serializer.toJson<double?>(difficulty),
      'lastReview': serializer.toJson<DateTime?>(lastReview),
    };
  }

  CardRow copyWith({
    int? id,
    int? entry,
    String? promptFace,
    String? answerFace,
    DateTime? due,
    int? reps,
    int? lapses,
    Value<double?> stability = const Value.absent(),
    Value<double?> difficulty = const Value.absent(),
    Value<DateTime?> lastReview = const Value.absent(),
  }) => CardRow(
    id: id ?? this.id,
    entry: entry ?? this.entry,
    promptFace: promptFace ?? this.promptFace,
    answerFace: answerFace ?? this.answerFace,
    due: due ?? this.due,
    reps: reps ?? this.reps,
    lapses: lapses ?? this.lapses,
    stability: stability.present ? stability.value : this.stability,
    difficulty: difficulty.present ? difficulty.value : this.difficulty,
    lastReview: lastReview.present ? lastReview.value : this.lastReview,
  );
  CardRow copyWithCompanion(CardsCompanion data) {
    return CardRow(
      id: data.id.present ? data.id.value : this.id,
      entry: data.entry.present ? data.entry.value : this.entry,
      promptFace: data.promptFace.present
          ? data.promptFace.value
          : this.promptFace,
      answerFace: data.answerFace.present
          ? data.answerFace.value
          : this.answerFace,
      due: data.due.present ? data.due.value : this.due,
      reps: data.reps.present ? data.reps.value : this.reps,
      lapses: data.lapses.present ? data.lapses.value : this.lapses,
      stability: data.stability.present ? data.stability.value : this.stability,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      lastReview: data.lastReview.present
          ? data.lastReview.value
          : this.lastReview,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CardRow(')
          ..write('id: $id, ')
          ..write('entry: $entry, ')
          ..write('promptFace: $promptFace, ')
          ..write('answerFace: $answerFace, ')
          ..write('due: $due, ')
          ..write('reps: $reps, ')
          ..write('lapses: $lapses, ')
          ..write('stability: $stability, ')
          ..write('difficulty: $difficulty, ')
          ..write('lastReview: $lastReview')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entry,
    promptFace,
    answerFace,
    due,
    reps,
    lapses,
    stability,
    difficulty,
    lastReview,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CardRow &&
          other.id == this.id &&
          other.entry == this.entry &&
          other.promptFace == this.promptFace &&
          other.answerFace == this.answerFace &&
          other.due == this.due &&
          other.reps == this.reps &&
          other.lapses == this.lapses &&
          other.stability == this.stability &&
          other.difficulty == this.difficulty &&
          other.lastReview == this.lastReview);
}

class CardsCompanion extends UpdateCompanion<CardRow> {
  final Value<int> id;
  final Value<int> entry;
  final Value<String> promptFace;
  final Value<String> answerFace;
  final Value<DateTime> due;
  final Value<int> reps;
  final Value<int> lapses;
  final Value<double?> stability;
  final Value<double?> difficulty;
  final Value<DateTime?> lastReview;
  const CardsCompanion({
    this.id = const Value.absent(),
    this.entry = const Value.absent(),
    this.promptFace = const Value.absent(),
    this.answerFace = const Value.absent(),
    this.due = const Value.absent(),
    this.reps = const Value.absent(),
    this.lapses = const Value.absent(),
    this.stability = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.lastReview = const Value.absent(),
  });
  CardsCompanion.insert({
    this.id = const Value.absent(),
    required int entry,
    required String promptFace,
    required String answerFace,
    required DateTime due,
    this.reps = const Value.absent(),
    this.lapses = const Value.absent(),
    this.stability = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.lastReview = const Value.absent(),
  }) : entry = Value(entry),
       promptFace = Value(promptFace),
       answerFace = Value(answerFace),
       due = Value(due);
  static Insertable<CardRow> custom({
    Expression<int>? id,
    Expression<int>? entry,
    Expression<String>? promptFace,
    Expression<String>? answerFace,
    Expression<DateTime>? due,
    Expression<int>? reps,
    Expression<int>? lapses,
    Expression<double>? stability,
    Expression<double>? difficulty,
    Expression<DateTime>? lastReview,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entry != null) 'entry': entry,
      if (promptFace != null) 'prompt_face': promptFace,
      if (answerFace != null) 'answer_face': answerFace,
      if (due != null) 'due': due,
      if (reps != null) 'reps': reps,
      if (lapses != null) 'lapses': lapses,
      if (stability != null) 'stability': stability,
      if (difficulty != null) 'difficulty': difficulty,
      if (lastReview != null) 'last_review': lastReview,
    });
  }

  CardsCompanion copyWith({
    Value<int>? id,
    Value<int>? entry,
    Value<String>? promptFace,
    Value<String>? answerFace,
    Value<DateTime>? due,
    Value<int>? reps,
    Value<int>? lapses,
    Value<double?>? stability,
    Value<double?>? difficulty,
    Value<DateTime?>? lastReview,
  }) {
    return CardsCompanion(
      id: id ?? this.id,
      entry: entry ?? this.entry,
      promptFace: promptFace ?? this.promptFace,
      answerFace: answerFace ?? this.answerFace,
      due: due ?? this.due,
      reps: reps ?? this.reps,
      lapses: lapses ?? this.lapses,
      stability: stability ?? this.stability,
      difficulty: difficulty ?? this.difficulty,
      lastReview: lastReview ?? this.lastReview,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entry.present) {
      map['entry'] = Variable<int>(entry.value);
    }
    if (promptFace.present) {
      map['prompt_face'] = Variable<String>(promptFace.value);
    }
    if (answerFace.present) {
      map['answer_face'] = Variable<String>(answerFace.value);
    }
    if (due.present) {
      map['due'] = Variable<DateTime>(due.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (lapses.present) {
      map['lapses'] = Variable<int>(lapses.value);
    }
    if (stability.present) {
      map['stability'] = Variable<double>(stability.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<double>(difficulty.value);
    }
    if (lastReview.present) {
      map['last_review'] = Variable<DateTime>(lastReview.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CardsCompanion(')
          ..write('id: $id, ')
          ..write('entry: $entry, ')
          ..write('promptFace: $promptFace, ')
          ..write('answerFace: $answerFace, ')
          ..write('due: $due, ')
          ..write('reps: $reps, ')
          ..write('lapses: $lapses, ')
          ..write('stability: $stability, ')
          ..write('difficulty: $difficulty, ')
          ..write('lastReview: $lastReview')
          ..write(')'))
        .toString();
  }
}

class $DecoySetsTable extends DecoySets
    with TableInfo<$DecoySetsTable, DecoySetRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DecoySetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entryMeta = const VerificationMeta('entry');
  @override
  late final GeneratedColumn<int> entry = GeneratedColumn<int>(
    'entry',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES entries (id)',
    ),
  );
  static const VerificationMeta _answerFaceMeta = const VerificationMeta(
    'answerFace',
  );
  @override
  late final GeneratedColumn<String> answerFace = GeneratedColumn<String>(
    'answer_face',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, entry, answerFace];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'decoy_sets';
  @override
  VerificationContext validateIntegrity(
    Insertable<DecoySetRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entry')) {
      context.handle(
        _entryMeta,
        entry.isAcceptableOrUnknown(data['entry']!, _entryMeta),
      );
    } else if (isInserting) {
      context.missing(_entryMeta);
    }
    if (data.containsKey('answer_face')) {
      context.handle(
        _answerFaceMeta,
        answerFace.isAcceptableOrUnknown(data['answer_face']!, _answerFaceMeta),
      );
    } else if (isInserting) {
      context.missing(_answerFaceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DecoySetRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DecoySetRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entry: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}entry'],
      )!,
      answerFace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answer_face'],
      )!,
    );
  }

  @override
  $DecoySetsTable createAlias(String alias) {
    return $DecoySetsTable(attachedDatabase, alias);
  }
}

class DecoySetRow extends DataClass implements Insertable<DecoySetRow> {
  final int id;
  final int entry;
  final String answerFace;
  const DecoySetRow({
    required this.id,
    required this.entry,
    required this.answerFace,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entry'] = Variable<int>(entry);
    map['answer_face'] = Variable<String>(answerFace);
    return map;
  }

  DecoySetsCompanion toCompanion(bool nullToAbsent) {
    return DecoySetsCompanion(
      id: Value(id),
      entry: Value(entry),
      answerFace: Value(answerFace),
    );
  }

  factory DecoySetRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DecoySetRow(
      id: serializer.fromJson<int>(json['id']),
      entry: serializer.fromJson<int>(json['entry']),
      answerFace: serializer.fromJson<String>(json['answerFace']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entry': serializer.toJson<int>(entry),
      'answerFace': serializer.toJson<String>(answerFace),
    };
  }

  DecoySetRow copyWith({int? id, int? entry, String? answerFace}) =>
      DecoySetRow(
        id: id ?? this.id,
        entry: entry ?? this.entry,
        answerFace: answerFace ?? this.answerFace,
      );
  DecoySetRow copyWithCompanion(DecoySetsCompanion data) {
    return DecoySetRow(
      id: data.id.present ? data.id.value : this.id,
      entry: data.entry.present ? data.entry.value : this.entry,
      answerFace: data.answerFace.present
          ? data.answerFace.value
          : this.answerFace,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DecoySetRow(')
          ..write('id: $id, ')
          ..write('entry: $entry, ')
          ..write('answerFace: $answerFace')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, entry, answerFace);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DecoySetRow &&
          other.id == this.id &&
          other.entry == this.entry &&
          other.answerFace == this.answerFace);
}

class DecoySetsCompanion extends UpdateCompanion<DecoySetRow> {
  final Value<int> id;
  final Value<int> entry;
  final Value<String> answerFace;
  const DecoySetsCompanion({
    this.id = const Value.absent(),
    this.entry = const Value.absent(),
    this.answerFace = const Value.absent(),
  });
  DecoySetsCompanion.insert({
    this.id = const Value.absent(),
    required int entry,
    required String answerFace,
  }) : entry = Value(entry),
       answerFace = Value(answerFace);
  static Insertable<DecoySetRow> custom({
    Expression<int>? id,
    Expression<int>? entry,
    Expression<String>? answerFace,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entry != null) 'entry': entry,
      if (answerFace != null) 'answer_face': answerFace,
    });
  }

  DecoySetsCompanion copyWith({
    Value<int>? id,
    Value<int>? entry,
    Value<String>? answerFace,
  }) {
    return DecoySetsCompanion(
      id: id ?? this.id,
      entry: entry ?? this.entry,
      answerFace: answerFace ?? this.answerFace,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entry.present) {
      map['entry'] = Variable<int>(entry.value);
    }
    if (answerFace.present) {
      map['answer_face'] = Variable<String>(answerFace.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DecoySetsCompanion(')
          ..write('id: $id, ')
          ..write('entry: $entry, ')
          ..write('answerFace: $answerFace')
          ..write(')'))
        .toString();
  }
}

class $DecoysTable extends Decoys with TableInfo<$DecoysTable, DecoyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DecoysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _decoySetMeta = const VerificationMeta(
    'decoySet',
  );
  @override
  late final GeneratedColumn<int> decoySet = GeneratedColumn<int>(
    'decoy_set',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES decoy_sets (id)',
    ),
  );
  static const VerificationMeta _decoyTextMeta = const VerificationMeta(
    'decoyText',
  );
  @override
  late final GeneratedColumn<String> decoyText = GeneratedColumn<String>(
    'text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, decoySet, decoyText, source];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'decoys';
  @override
  VerificationContext validateIntegrity(
    Insertable<DecoyRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('decoy_set')) {
      context.handle(
        _decoySetMeta,
        decoySet.isAcceptableOrUnknown(data['decoy_set']!, _decoySetMeta),
      );
    } else if (isInserting) {
      context.missing(_decoySetMeta);
    }
    if (data.containsKey('text')) {
      context.handle(
        _decoyTextMeta,
        decoyText.isAcceptableOrUnknown(data['text']!, _decoyTextMeta),
      );
    } else if (isInserting) {
      context.missing(_decoyTextMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DecoyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DecoyRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      decoySet: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}decoy_set'],
      )!,
      decoyText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $DecoysTable createAlias(String alias) {
    return $DecoysTable(attachedDatabase, alias);
  }
}

class DecoyRow extends DataClass implements Insertable<DecoyRow> {
  final int id;
  final int decoySet;
  final String decoyText;
  final String? source;
  const DecoyRow({
    required this.id,
    required this.decoySet,
    required this.decoyText,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['decoy_set'] = Variable<int>(decoySet);
    map['text'] = Variable<String>(decoyText);
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  DecoysCompanion toCompanion(bool nullToAbsent) {
    return DecoysCompanion(
      id: Value(id),
      decoySet: Value(decoySet),
      decoyText: Value(decoyText),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory DecoyRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DecoyRow(
      id: serializer.fromJson<int>(json['id']),
      decoySet: serializer.fromJson<int>(json['decoySet']),
      decoyText: serializer.fromJson<String>(json['decoyText']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'decoySet': serializer.toJson<int>(decoySet),
      'decoyText': serializer.toJson<String>(decoyText),
      'source': serializer.toJson<String?>(source),
    };
  }

  DecoyRow copyWith({
    int? id,
    int? decoySet,
    String? decoyText,
    Value<String?> source = const Value.absent(),
  }) => DecoyRow(
    id: id ?? this.id,
    decoySet: decoySet ?? this.decoySet,
    decoyText: decoyText ?? this.decoyText,
    source: source.present ? source.value : this.source,
  );
  DecoyRow copyWithCompanion(DecoysCompanion data) {
    return DecoyRow(
      id: data.id.present ? data.id.value : this.id,
      decoySet: data.decoySet.present ? data.decoySet.value : this.decoySet,
      decoyText: data.decoyText.present ? data.decoyText.value : this.decoyText,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DecoyRow(')
          ..write('id: $id, ')
          ..write('decoySet: $decoySet, ')
          ..write('decoyText: $decoyText, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, decoySet, decoyText, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DecoyRow &&
          other.id == this.id &&
          other.decoySet == this.decoySet &&
          other.decoyText == this.decoyText &&
          other.source == this.source);
}

class DecoysCompanion extends UpdateCompanion<DecoyRow> {
  final Value<int> id;
  final Value<int> decoySet;
  final Value<String> decoyText;
  final Value<String?> source;
  const DecoysCompanion({
    this.id = const Value.absent(),
    this.decoySet = const Value.absent(),
    this.decoyText = const Value.absent(),
    this.source = const Value.absent(),
  });
  DecoysCompanion.insert({
    this.id = const Value.absent(),
    required int decoySet,
    required String decoyText,
    this.source = const Value.absent(),
  }) : decoySet = Value(decoySet),
       decoyText = Value(decoyText);
  static Insertable<DecoyRow> custom({
    Expression<int>? id,
    Expression<int>? decoySet,
    Expression<String>? decoyText,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (decoySet != null) 'decoy_set': decoySet,
      if (decoyText != null) 'text': decoyText,
      if (source != null) 'source': source,
    });
  }

  DecoysCompanion copyWith({
    Value<int>? id,
    Value<int>? decoySet,
    Value<String>? decoyText,
    Value<String?>? source,
  }) {
    return DecoysCompanion(
      id: id ?? this.id,
      decoySet: decoySet ?? this.decoySet,
      decoyText: decoyText ?? this.decoyText,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (decoySet.present) {
      map['decoy_set'] = Variable<int>(decoySet.value);
    }
    if (decoyText.present) {
      map['text'] = Variable<String>(decoyText.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DecoysCompanion(')
          ..write('id: $id, ')
          ..write('decoySet: $decoySet, ')
          ..write('decoyText: $decoyText, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $ReviewsTable extends Reviews with TableInfo<$ReviewsTable, ReviewRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReviewsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _cardMeta = const VerificationMeta('card');
  @override
  late final GeneratedColumn<int> card = GeneratedColumn<int>(
    'card',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cards (id)',
    ),
  );
  static const VerificationMeta _gradeMeta = const VerificationMeta('grade');
  @override
  late final GeneratedColumn<String> grade = GeneratedColumn<String>(
    'grade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _responseMsMeta = const VerificationMeta(
    'responseMs',
  );
  @override
  late final GeneratedColumn<int> responseMs = GeneratedColumn<int>(
    'response_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chosenMeta = const VerificationMeta('chosen');
  @override
  late final GeneratedColumn<String> chosen = GeneratedColumn<String>(
    'chosen',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correctMeta = const VerificationMeta(
    'correct',
  );
  @override
  late final GeneratedColumn<bool> correct = GeneratedColumn<bool>(
    'correct',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("correct" IN (0, 1))',
    ),
  );
  static const VerificationMeta _reviewedAtMeta = const VerificationMeta(
    'reviewedAt',
  );
  @override
  late final GeneratedColumn<DateTime> reviewedAt = GeneratedColumn<DateTime>(
    'reviewed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    card,
    grade,
    responseMs,
    chosen,
    correct,
    reviewedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reviews';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReviewRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('card')) {
      context.handle(
        _cardMeta,
        card.isAcceptableOrUnknown(data['card']!, _cardMeta),
      );
    } else if (isInserting) {
      context.missing(_cardMeta);
    }
    if (data.containsKey('grade')) {
      context.handle(
        _gradeMeta,
        grade.isAcceptableOrUnknown(data['grade']!, _gradeMeta),
      );
    } else if (isInserting) {
      context.missing(_gradeMeta);
    }
    if (data.containsKey('response_ms')) {
      context.handle(
        _responseMsMeta,
        responseMs.isAcceptableOrUnknown(data['response_ms']!, _responseMsMeta),
      );
    } else if (isInserting) {
      context.missing(_responseMsMeta);
    }
    if (data.containsKey('chosen')) {
      context.handle(
        _chosenMeta,
        chosen.isAcceptableOrUnknown(data['chosen']!, _chosenMeta),
      );
    } else if (isInserting) {
      context.missing(_chosenMeta);
    }
    if (data.containsKey('correct')) {
      context.handle(
        _correctMeta,
        correct.isAcceptableOrUnknown(data['correct']!, _correctMeta),
      );
    } else if (isInserting) {
      context.missing(_correctMeta);
    }
    if (data.containsKey('reviewed_at')) {
      context.handle(
        _reviewedAtMeta,
        reviewedAt.isAcceptableOrUnknown(data['reviewed_at']!, _reviewedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_reviewedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReviewRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReviewRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      card: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}card'],
      )!,
      grade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grade'],
      )!,
      responseMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}response_ms'],
      )!,
      chosen: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chosen'],
      )!,
      correct: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}correct'],
      )!,
      reviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}reviewed_at'],
      )!,
    );
  }

  @override
  $ReviewsTable createAlias(String alias) {
    return $ReviewsTable(attachedDatabase, alias);
  }
}

class ReviewRow extends DataClass implements Insertable<ReviewRow> {
  final int id;
  final int card;
  final String grade;
  final int responseMs;
  final String chosen;
  final bool correct;
  final DateTime reviewedAt;
  const ReviewRow({
    required this.id,
    required this.card,
    required this.grade,
    required this.responseMs,
    required this.chosen,
    required this.correct,
    required this.reviewedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['card'] = Variable<int>(card);
    map['grade'] = Variable<String>(grade);
    map['response_ms'] = Variable<int>(responseMs);
    map['chosen'] = Variable<String>(chosen);
    map['correct'] = Variable<bool>(correct);
    map['reviewed_at'] = Variable<DateTime>(reviewedAt);
    return map;
  }

  ReviewsCompanion toCompanion(bool nullToAbsent) {
    return ReviewsCompanion(
      id: Value(id),
      card: Value(card),
      grade: Value(grade),
      responseMs: Value(responseMs),
      chosen: Value(chosen),
      correct: Value(correct),
      reviewedAt: Value(reviewedAt),
    );
  }

  factory ReviewRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReviewRow(
      id: serializer.fromJson<int>(json['id']),
      card: serializer.fromJson<int>(json['card']),
      grade: serializer.fromJson<String>(json['grade']),
      responseMs: serializer.fromJson<int>(json['responseMs']),
      chosen: serializer.fromJson<String>(json['chosen']),
      correct: serializer.fromJson<bool>(json['correct']),
      reviewedAt: serializer.fromJson<DateTime>(json['reviewedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'card': serializer.toJson<int>(card),
      'grade': serializer.toJson<String>(grade),
      'responseMs': serializer.toJson<int>(responseMs),
      'chosen': serializer.toJson<String>(chosen),
      'correct': serializer.toJson<bool>(correct),
      'reviewedAt': serializer.toJson<DateTime>(reviewedAt),
    };
  }

  ReviewRow copyWith({
    int? id,
    int? card,
    String? grade,
    int? responseMs,
    String? chosen,
    bool? correct,
    DateTime? reviewedAt,
  }) => ReviewRow(
    id: id ?? this.id,
    card: card ?? this.card,
    grade: grade ?? this.grade,
    responseMs: responseMs ?? this.responseMs,
    chosen: chosen ?? this.chosen,
    correct: correct ?? this.correct,
    reviewedAt: reviewedAt ?? this.reviewedAt,
  );
  ReviewRow copyWithCompanion(ReviewsCompanion data) {
    return ReviewRow(
      id: data.id.present ? data.id.value : this.id,
      card: data.card.present ? data.card.value : this.card,
      grade: data.grade.present ? data.grade.value : this.grade,
      responseMs: data.responseMs.present
          ? data.responseMs.value
          : this.responseMs,
      chosen: data.chosen.present ? data.chosen.value : this.chosen,
      correct: data.correct.present ? data.correct.value : this.correct,
      reviewedAt: data.reviewedAt.present
          ? data.reviewedAt.value
          : this.reviewedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReviewRow(')
          ..write('id: $id, ')
          ..write('card: $card, ')
          ..write('grade: $grade, ')
          ..write('responseMs: $responseMs, ')
          ..write('chosen: $chosen, ')
          ..write('correct: $correct, ')
          ..write('reviewedAt: $reviewedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, card, grade, responseMs, chosen, correct, reviewedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReviewRow &&
          other.id == this.id &&
          other.card == this.card &&
          other.grade == this.grade &&
          other.responseMs == this.responseMs &&
          other.chosen == this.chosen &&
          other.correct == this.correct &&
          other.reviewedAt == this.reviewedAt);
}

class ReviewsCompanion extends UpdateCompanion<ReviewRow> {
  final Value<int> id;
  final Value<int> card;
  final Value<String> grade;
  final Value<int> responseMs;
  final Value<String> chosen;
  final Value<bool> correct;
  final Value<DateTime> reviewedAt;
  const ReviewsCompanion({
    this.id = const Value.absent(),
    this.card = const Value.absent(),
    this.grade = const Value.absent(),
    this.responseMs = const Value.absent(),
    this.chosen = const Value.absent(),
    this.correct = const Value.absent(),
    this.reviewedAt = const Value.absent(),
  });
  ReviewsCompanion.insert({
    this.id = const Value.absent(),
    required int card,
    required String grade,
    required int responseMs,
    required String chosen,
    required bool correct,
    required DateTime reviewedAt,
  }) : card = Value(card),
       grade = Value(grade),
       responseMs = Value(responseMs),
       chosen = Value(chosen),
       correct = Value(correct),
       reviewedAt = Value(reviewedAt);
  static Insertable<ReviewRow> custom({
    Expression<int>? id,
    Expression<int>? card,
    Expression<String>? grade,
    Expression<int>? responseMs,
    Expression<String>? chosen,
    Expression<bool>? correct,
    Expression<DateTime>? reviewedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (card != null) 'card': card,
      if (grade != null) 'grade': grade,
      if (responseMs != null) 'response_ms': responseMs,
      if (chosen != null) 'chosen': chosen,
      if (correct != null) 'correct': correct,
      if (reviewedAt != null) 'reviewed_at': reviewedAt,
    });
  }

  ReviewsCompanion copyWith({
    Value<int>? id,
    Value<int>? card,
    Value<String>? grade,
    Value<int>? responseMs,
    Value<String>? chosen,
    Value<bool>? correct,
    Value<DateTime>? reviewedAt,
  }) {
    return ReviewsCompanion(
      id: id ?? this.id,
      card: card ?? this.card,
      grade: grade ?? this.grade,
      responseMs: responseMs ?? this.responseMs,
      chosen: chosen ?? this.chosen,
      correct: correct ?? this.correct,
      reviewedAt: reviewedAt ?? this.reviewedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (card.present) {
      map['card'] = Variable<int>(card.value);
    }
    if (grade.present) {
      map['grade'] = Variable<String>(grade.value);
    }
    if (responseMs.present) {
      map['response_ms'] = Variable<int>(responseMs.value);
    }
    if (chosen.present) {
      map['chosen'] = Variable<String>(chosen.value);
    }
    if (correct.present) {
      map['correct'] = Variable<bool>(correct.value);
    }
    if (reviewedAt.present) {
      map['reviewed_at'] = Variable<DateTime>(reviewedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReviewsCompanion(')
          ..write('id: $id, ')
          ..write('card: $card, ')
          ..write('grade: $grade, ')
          ..write('responseMs: $responseMs, ')
          ..write('chosen: $chosen, ')
          ..write('correct: $correct, ')
          ..write('reviewedAt: $reviewedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $EntriesTable entries = $EntriesTable(this);
  late final $CardsTable cards = $CardsTable(this);
  late final $DecoySetsTable decoySets = $DecoySetsTable(this);
  late final $DecoysTable decoys = $DecoysTable(this);
  late final $ReviewsTable reviews = $ReviewsTable(this);
  late final Index cardsDue = Index(
    'cards_due',
    'CREATE INDEX cards_due ON cards (due)',
  );
  late final Index decoySetsEntryAnswer = Index(
    'decoy_sets_entry_answer',
    'CREATE UNIQUE INDEX decoy_sets_entry_answer ON decoy_sets (entry, answer_face)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    entries,
    cards,
    decoySets,
    decoys,
    reviews,
    cardsDue,
    decoySetsEntryAnswer,
  ];
}

typedef $$EntriesTableCreateCompanionBuilder = EntriesCompanion Function({
  Value<int> id,
  required String kanji,
  required String reading,
  required String gloss,
  Value<String> glossLanguage,
  required DateTime createdAt,
});
typedef $$EntriesTableUpdateCompanionBuilder = EntriesCompanion Function({
  Value<int> id,
  Value<String> kanji,
  Value<String> reading,
  Value<String> gloss,
  Value<String> glossLanguage,
  Value<DateTime> createdAt,
});

final class $$EntriesTableReferences
    extends BaseReferences<_$AppDatabase, $EntriesTable, EntryRow> {
  $$EntriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CardsTable, List<CardRow>> _cardsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.cards,
    aliasName: 'entries__id__cards__entry',
  );

  $$CardsTableProcessedTableManager get cardsRefs {
    final manager = $$CardsTableTableManager(
      $_db,
      $_db.cards,
    ).filter((f) => f.entry.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_cardsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DecoySetsTable, List<DecoySetRow>>
  _decoySetsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.decoySets,
    aliasName: 'entries__id__decoy_sets__entry',
  );

  $$DecoySetsTableProcessedTableManager get decoySetsRefs {
    final manager = $$DecoySetsTableTableManager(
      $_db,
      $_db.decoySets,
    ).filter((f) => f.entry.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_decoySetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EntriesTableFilterComposer
    extends Composer<_$AppDatabase, $EntriesTable> {
  $$EntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kanji => $composableBuilder(
    column: $table.kanji,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reading => $composableBuilder(
    column: $table.reading,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gloss => $composableBuilder(
    column: $table.gloss,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get glossLanguage => $composableBuilder(
    column: $table.glossLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> cardsRefs(
    Expression<bool> Function($$CardsTableFilterComposer f) f,
  ) {
    final $$CardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cards,
      getReferencedColumn: (t) => t.entry,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CardsTableFilterComposer(
            $db: $db,
            $table: $db.cards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> decoySetsRefs(
    Expression<bool> Function($$DecoySetsTableFilterComposer f) f,
  ) {
    final $$DecoySetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.decoySets,
      getReferencedColumn: (t) => t.entry,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DecoySetsTableFilterComposer(
            $db: $db,
            $table: $db.decoySets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $EntriesTable> {
  $$EntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kanji => $composableBuilder(
    column: $table.kanji,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reading => $composableBuilder(
    column: $table.reading,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gloss => $composableBuilder(
    column: $table.gloss,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get glossLanguage => $composableBuilder(
    column: $table.glossLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $EntriesTable> {
  $$EntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kanji =>
      $composableBuilder(column: $table.kanji, builder: (column) => column);

  GeneratedColumn<String> get reading =>
      $composableBuilder(column: $table.reading, builder: (column) => column);

  GeneratedColumn<String> get gloss =>
      $composableBuilder(column: $table.gloss, builder: (column) => column);

  GeneratedColumn<String> get glossLanguage => $composableBuilder(
    column: $table.glossLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> cardsRefs<T extends Object>(
    Expression<T> Function($$CardsTableAnnotationComposer a) f,
  ) {
    final $$CardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cards,
      getReferencedColumn: (t) => t.entry,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CardsTableAnnotationComposer(
            $db: $db,
            $table: $db.cards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> decoySetsRefs<T extends Object>(
    Expression<T> Function($$DecoySetsTableAnnotationComposer a) f,
  ) {
    final $$DecoySetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.decoySets,
      getReferencedColumn: (t) => t.entry,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DecoySetsTableAnnotationComposer(
            $db: $db,
            $table: $db.decoySets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EntriesTable,
          EntryRow,
          $$EntriesTableFilterComposer,
          $$EntriesTableOrderingComposer,
          $$EntriesTableAnnotationComposer,
          $$EntriesTableCreateCompanionBuilder,
          $$EntriesTableUpdateCompanionBuilder,
          (EntryRow, $$EntriesTableReferences),
          EntryRow,
          PrefetchHooks Function({bool cardsRefs, bool decoySetsRefs})
        > {
  $$EntriesTableTableManager(_$AppDatabase db, $EntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> kanji = const Value.absent(),
                Value<String> reading = const Value.absent(),
                Value<String> gloss = const Value.absent(),
                Value<String> glossLanguage = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => EntriesCompanion(
                id: id,
                kanji: kanji,
                reading: reading,
                gloss: gloss,
                glossLanguage: glossLanguage,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String kanji,
                required String reading,
                required String gloss,
                Value<String> glossLanguage = const Value.absent(),
                required DateTime createdAt,
              }) => EntriesCompanion.insert(
                id: id,
                kanji: kanji,
                reading: reading,
                gloss: gloss,
                glossLanguage: glossLanguage,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EntriesTable, EntryRow>(table),
                  $$EntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cardsRefs = false, decoySetsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (cardsRefs) db.cards,
                if (decoySetsRefs) db.decoySets,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (cardsRefs)
                    await $_getPrefetchedDataByColumns<
                      EntryRow,
                      $EntriesTable,
                      CardRow,
                      $CardsTable
                    >(
                      currentTable: table,
                      referencedTable: $$EntriesTableReferences._cardsRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$EntriesTableReferences(db, table, p0).cardsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'entry',
                      typedResults: items,
                    ),
                  if (decoySetsRefs)
                    await $_getPrefetchedDataByColumns<
                      EntryRow,
                      $EntriesTable,
                      DecoySetRow,
                      $DecoySetsTable
                    >(
                      currentTable: table,
                      referencedTable: $$EntriesTableReferences
                          ._decoySetsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$EntriesTableReferences(db, table, p0).decoySetsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'entry',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$EntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EntriesTable,
      EntryRow,
      $$EntriesTableFilterComposer,
      $$EntriesTableOrderingComposer,
      $$EntriesTableAnnotationComposer,
      $$EntriesTableCreateCompanionBuilder,
      $$EntriesTableUpdateCompanionBuilder,
      (EntryRow, $$EntriesTableReferences),
      EntryRow,
      PrefetchHooks Function({bool cardsRefs, bool decoySetsRefs})
    >;
typedef $$CardsTableCreateCompanionBuilder = CardsCompanion Function({
  Value<int> id,
  required int entry,
  required String promptFace,
  required String answerFace,
  required DateTime due,
  Value<int> reps,
  Value<int> lapses,
  Value<double?> stability,
  Value<double?> difficulty,
  Value<DateTime?> lastReview,
});
typedef $$CardsTableUpdateCompanionBuilder = CardsCompanion Function({
  Value<int> id,
  Value<int> entry,
  Value<String> promptFace,
  Value<String> answerFace,
  Value<DateTime> due,
  Value<int> reps,
  Value<int> lapses,
  Value<double?> stability,
  Value<double?> difficulty,
  Value<DateTime?> lastReview,
});

final class $$CardsTableReferences
    extends BaseReferences<_$AppDatabase, $CardsTable, CardRow> {
  $$CardsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EntriesTable _entryTable(_$AppDatabase db) =>
      db.entries.createAlias('cards__entry__entries__id');

  $$EntriesTableProcessedTableManager get entry {
    final $_column = $_itemColumn<int>('entry')!;

    final manager = $$EntriesTableTableManager(
      $_db,
      $_db.entries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ReviewsTable, List<ReviewRow>> _reviewsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.reviews,
    aliasName: 'cards__id__reviews__card',
  );

  $$ReviewsTableProcessedTableManager get reviewsRefs {
    final manager = $$ReviewsTableTableManager(
      $_db,
      $_db.reviews,
    ).filter((f) => f.card.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_reviewsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CardsTableFilterComposer extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get promptFace => $composableBuilder(
    column: $table.promptFace,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get answerFace => $composableBuilder(
    column: $table.answerFace,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get due => $composableBuilder(
    column: $table.due,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lapses => $composableBuilder(
    column: $table.lapses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stability => $composableBuilder(
    column: $table.stability,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastReview => $composableBuilder(
    column: $table.lastReview,
    builder: (column) => ColumnFilters(column),
  );

  $$EntriesTableFilterComposer get entry {
    final $$EntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entry,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntriesTableFilterComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> reviewsRefs(
    Expression<bool> Function($$ReviewsTableFilterComposer f) f,
  ) {
    final $$ReviewsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reviews,
      getReferencedColumn: (t) => t.card,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewsTableFilterComposer(
            $db: $db,
            $table: $db.reviews,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CardsTableOrderingComposer
    extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get promptFace => $composableBuilder(
    column: $table.promptFace,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answerFace => $composableBuilder(
    column: $table.answerFace,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get due => $composableBuilder(
    column: $table.due,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lapses => $composableBuilder(
    column: $table.lapses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stability => $composableBuilder(
    column: $table.stability,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastReview => $composableBuilder(
    column: $table.lastReview,
    builder: (column) => ColumnOrderings(column),
  );

  $$EntriesTableOrderingComposer get entry {
    final $$EntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entry,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntriesTableOrderingComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get promptFace => $composableBuilder(
    column: $table.promptFace,
    builder: (column) => column,
  );

  GeneratedColumn<String> get answerFace => $composableBuilder(
    column: $table.answerFace,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get due =>
      $composableBuilder(column: $table.due, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<int> get lapses =>
      $composableBuilder(column: $table.lapses, builder: (column) => column);

  GeneratedColumn<double> get stability =>
      $composableBuilder(column: $table.stability, builder: (column) => column);

  GeneratedColumn<double> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastReview => $composableBuilder(
    column: $table.lastReview,
    builder: (column) => column,
  );

  $$EntriesTableAnnotationComposer get entry {
    final $$EntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entry,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> reviewsRefs<T extends Object>(
    Expression<T> Function($$ReviewsTableAnnotationComposer a) f,
  ) {
    final $$ReviewsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reviews,
      getReferencedColumn: (t) => t.card,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReviewsTableAnnotationComposer(
            $db: $db,
            $table: $db.reviews,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CardsTable,
          CardRow,
          $$CardsTableFilterComposer,
          $$CardsTableOrderingComposer,
          $$CardsTableAnnotationComposer,
          $$CardsTableCreateCompanionBuilder,
          $$CardsTableUpdateCompanionBuilder,
          (CardRow, $$CardsTableReferences),
          CardRow,
          PrefetchHooks Function({bool entry, bool reviewsRefs})
        > {
  $$CardsTableTableManager(_$AppDatabase db, $CardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> entry = const Value.absent(),
                Value<String> promptFace = const Value.absent(),
                Value<String> answerFace = const Value.absent(),
                Value<DateTime> due = const Value.absent(),
                Value<int> reps = const Value.absent(),
                Value<int> lapses = const Value.absent(),
                Value<double?> stability = const Value.absent(),
                Value<double?> difficulty = const Value.absent(),
                Value<DateTime?> lastReview = const Value.absent(),
              }) => CardsCompanion(
                id: id,
                entry: entry,
                promptFace: promptFace,
                answerFace: answerFace,
                due: due,
                reps: reps,
                lapses: lapses,
                stability: stability,
                difficulty: difficulty,
                lastReview: lastReview,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int entry,
                required String promptFace,
                required String answerFace,
                required DateTime due,
                Value<int> reps = const Value.absent(),
                Value<int> lapses = const Value.absent(),
                Value<double?> stability = const Value.absent(),
                Value<double?> difficulty = const Value.absent(),
                Value<DateTime?> lastReview = const Value.absent(),
              }) => CardsCompanion.insert(
                id: id,
                entry: entry,
                promptFace: promptFace,
                answerFace: answerFace,
                due: due,
                reps: reps,
                lapses: lapses,
                stability: stability,
                difficulty: difficulty,
                lastReview: lastReview,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CardsTable, CardRow>(table),
                  $$CardsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entry = false, reviewsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (reviewsRefs) db.reviews],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (entry) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.entry,
                        referencedTable: $$CardsTableReferences._entryTable(db),
                        referencedColumn: $$CardsTableReferences
                            ._entryTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (reviewsRefs)
                    await $_getPrefetchedDataByColumns<
                      CardRow,
                      $CardsTable,
                      ReviewRow,
                      $ReviewsTable
                    >(
                      currentTable: table,
                      referencedTable: $$CardsTableReferences._reviewsRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$CardsTableReferences(db, table, p0).reviewsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'card',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CardsTable,
      CardRow,
      $$CardsTableFilterComposer,
      $$CardsTableOrderingComposer,
      $$CardsTableAnnotationComposer,
      $$CardsTableCreateCompanionBuilder,
      $$CardsTableUpdateCompanionBuilder,
      (CardRow, $$CardsTableReferences),
      CardRow,
      PrefetchHooks Function({bool entry, bool reviewsRefs})
    >;
typedef $$DecoySetsTableCreateCompanionBuilder = DecoySetsCompanion Function({
  Value<int> id,
  required int entry,
  required String answerFace,
});
typedef $$DecoySetsTableUpdateCompanionBuilder = DecoySetsCompanion Function({
  Value<int> id,
  Value<int> entry,
  Value<String> answerFace,
});

final class $$DecoySetsTableReferences
    extends BaseReferences<_$AppDatabase, $DecoySetsTable, DecoySetRow> {
  $$DecoySetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EntriesTable _entryTable(_$AppDatabase db) =>
      db.entries.createAlias('decoy_sets__entry__entries__id');

  $$EntriesTableProcessedTableManager get entry {
    final $_column = $_itemColumn<int>('entry')!;

    final manager = $$EntriesTableTableManager(
      $_db,
      $_db.entries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$DecoysTable, List<DecoyRow>> _decoysRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.decoys,
    aliasName: 'decoy_sets__id__decoys__decoy_set',
  );

  $$DecoysTableProcessedTableManager get decoysRefs {
    final manager = $$DecoysTableTableManager(
      $_db,
      $_db.decoys,
    ).filter((f) => f.decoySet.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_decoysRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DecoySetsTableFilterComposer
    extends Composer<_$AppDatabase, $DecoySetsTable> {
  $$DecoySetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get answerFace => $composableBuilder(
    column: $table.answerFace,
    builder: (column) => ColumnFilters(column),
  );

  $$EntriesTableFilterComposer get entry {
    final $$EntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entry,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntriesTableFilterComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> decoysRefs(
    Expression<bool> Function($$DecoysTableFilterComposer f) f,
  ) {
    final $$DecoysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.decoys,
      getReferencedColumn: (t) => t.decoySet,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DecoysTableFilterComposer(
            $db: $db,
            $table: $db.decoys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DecoySetsTableOrderingComposer
    extends Composer<_$AppDatabase, $DecoySetsTable> {
  $$DecoySetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answerFace => $composableBuilder(
    column: $table.answerFace,
    builder: (column) => ColumnOrderings(column),
  );

  $$EntriesTableOrderingComposer get entry {
    final $$EntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entry,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntriesTableOrderingComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DecoySetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DecoySetsTable> {
  $$DecoySetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get answerFace => $composableBuilder(
    column: $table.answerFace,
    builder: (column) => column,
  );

  $$EntriesTableAnnotationComposer get entry {
    final $$EntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entry,
      referencedTable: $db.entries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.entries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> decoysRefs<T extends Object>(
    Expression<T> Function($$DecoysTableAnnotationComposer a) f,
  ) {
    final $$DecoysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.decoys,
      getReferencedColumn: (t) => t.decoySet,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DecoysTableAnnotationComposer(
            $db: $db,
            $table: $db.decoys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DecoySetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DecoySetsTable,
          DecoySetRow,
          $$DecoySetsTableFilterComposer,
          $$DecoySetsTableOrderingComposer,
          $$DecoySetsTableAnnotationComposer,
          $$DecoySetsTableCreateCompanionBuilder,
          $$DecoySetsTableUpdateCompanionBuilder,
          (DecoySetRow, $$DecoySetsTableReferences),
          DecoySetRow,
          PrefetchHooks Function({bool entry, bool decoysRefs})
        > {
  $$DecoySetsTableTableManager(_$AppDatabase db, $DecoySetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DecoySetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DecoySetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DecoySetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> entry = const Value.absent(),
                Value<String> answerFace = const Value.absent(),
              }) => DecoySetsCompanion(
                id: id,
                entry: entry,
                answerFace: answerFace,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int entry,
                required String answerFace,
              }) => DecoySetsCompanion.insert(
                id: id,
                entry: entry,
                answerFace: answerFace,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DecoySetsTable, DecoySetRow>(table),
                  $$DecoySetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entry = false, decoysRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (decoysRefs) db.decoys],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (entry) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.entry,
                        referencedTable: $$DecoySetsTableReferences._entryTable(
                          db,
                        ),
                        referencedColumn: $$DecoySetsTableReferences
                            ._entryTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (decoysRefs)
                    await $_getPrefetchedDataByColumns<
                      DecoySetRow,
                      $DecoySetsTable,
                      DecoyRow,
                      $DecoysTable
                    >(
                      currentTable: table,
                      referencedTable: $$DecoySetsTableReferences
                          ._decoysRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$DecoySetsTableReferences(db, table, p0).decoysRefs,
                      currentColumn: 'id',
                      referencedColumn: 'decoy_set',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$DecoySetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DecoySetsTable,
      DecoySetRow,
      $$DecoySetsTableFilterComposer,
      $$DecoySetsTableOrderingComposer,
      $$DecoySetsTableAnnotationComposer,
      $$DecoySetsTableCreateCompanionBuilder,
      $$DecoySetsTableUpdateCompanionBuilder,
      (DecoySetRow, $$DecoySetsTableReferences),
      DecoySetRow,
      PrefetchHooks Function({bool entry, bool decoysRefs})
    >;
typedef $$DecoysTableCreateCompanionBuilder = DecoysCompanion Function({
  Value<int> id,
  required int decoySet,
  required String decoyText,
  Value<String?> source,
});
typedef $$DecoysTableUpdateCompanionBuilder = DecoysCompanion Function({
  Value<int> id,
  Value<int> decoySet,
  Value<String> decoyText,
  Value<String?> source,
});

final class $$DecoysTableReferences
    extends BaseReferences<_$AppDatabase, $DecoysTable, DecoyRow> {
  $$DecoysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DecoySetsTable _decoySetTable(_$AppDatabase db) =>
      db.decoySets.createAlias('decoys__decoy_set__decoy_sets__id');

  $$DecoySetsTableProcessedTableManager get decoySet {
    final $_column = $_itemColumn<int>('decoy_set')!;

    final manager = $$DecoySetsTableTableManager(
      $_db,
      $_db.decoySets,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_decoySetTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DecoysTableFilterComposer
    extends Composer<_$AppDatabase, $DecoysTable> {
  $$DecoysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get decoyText => $composableBuilder(
    column: $table.decoyText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  $$DecoySetsTableFilterComposer get decoySet {
    final $$DecoySetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.decoySet,
      referencedTable: $db.decoySets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DecoySetsTableFilterComposer(
            $db: $db,
            $table: $db.decoySets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DecoysTableOrderingComposer
    extends Composer<_$AppDatabase, $DecoysTable> {
  $$DecoysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get decoyText => $composableBuilder(
    column: $table.decoyText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  $$DecoySetsTableOrderingComposer get decoySet {
    final $$DecoySetsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.decoySet,
      referencedTable: $db.decoySets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DecoySetsTableOrderingComposer(
            $db: $db,
            $table: $db.decoySets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DecoysTableAnnotationComposer
    extends Composer<_$AppDatabase, $DecoysTable> {
  $$DecoysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get decoyText =>
      $composableBuilder(column: $table.decoyText, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  $$DecoySetsTableAnnotationComposer get decoySet {
    final $$DecoySetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.decoySet,
      referencedTable: $db.decoySets,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DecoySetsTableAnnotationComposer(
            $db: $db,
            $table: $db.decoySets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DecoysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DecoysTable,
          DecoyRow,
          $$DecoysTableFilterComposer,
          $$DecoysTableOrderingComposer,
          $$DecoysTableAnnotationComposer,
          $$DecoysTableCreateCompanionBuilder,
          $$DecoysTableUpdateCompanionBuilder,
          (DecoyRow, $$DecoysTableReferences),
          DecoyRow,
          PrefetchHooks Function({bool decoySet})
        > {
  $$DecoysTableTableManager(_$AppDatabase db, $DecoysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DecoysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DecoysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DecoysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> decoySet = const Value.absent(),
                Value<String> decoyText = const Value.absent(),
                Value<String?> source = const Value.absent(),
              }) => DecoysCompanion(
                id: id,
                decoySet: decoySet,
                decoyText: decoyText,
                source: source,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int decoySet,
                required String decoyText,
                Value<String?> source = const Value.absent(),
              }) => DecoysCompanion.insert(
                id: id,
                decoySet: decoySet,
                decoyText: decoyText,
                source: source,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DecoysTable, DecoyRow>(table),
                  $$DecoysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({decoySet = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (decoySet) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.decoySet,
                        referencedTable: $$DecoysTableReferences._decoySetTable(
                          db,
                        ),
                        referencedColumn: $$DecoysTableReferences
                            ._decoySetTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DecoysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DecoysTable,
      DecoyRow,
      $$DecoysTableFilterComposer,
      $$DecoysTableOrderingComposer,
      $$DecoysTableAnnotationComposer,
      $$DecoysTableCreateCompanionBuilder,
      $$DecoysTableUpdateCompanionBuilder,
      (DecoyRow, $$DecoysTableReferences),
      DecoyRow,
      PrefetchHooks Function({bool decoySet})
    >;
typedef $$ReviewsTableCreateCompanionBuilder = ReviewsCompanion Function({
  Value<int> id,
  required int card,
  required String grade,
  required int responseMs,
  required String chosen,
  required bool correct,
  required DateTime reviewedAt,
});
typedef $$ReviewsTableUpdateCompanionBuilder = ReviewsCompanion Function({
  Value<int> id,
  Value<int> card,
  Value<String> grade,
  Value<int> responseMs,
  Value<String> chosen,
  Value<bool> correct,
  Value<DateTime> reviewedAt,
});

final class $$ReviewsTableReferences
    extends BaseReferences<_$AppDatabase, $ReviewsTable, ReviewRow> {
  $$ReviewsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CardsTable _cardTable(_$AppDatabase db) =>
      db.cards.createAlias('reviews__card__cards__id');

  $$CardsTableProcessedTableManager get card {
    final $_column = $_itemColumn<int>('card')!;

    final manager = $$CardsTableTableManager(
      $_db,
      $_db.cards,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cardTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReviewsTableFilterComposer
    extends Composer<_$AppDatabase, $ReviewsTable> {
  $$ReviewsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get responseMs => $composableBuilder(
    column: $table.responseMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chosen => $composableBuilder(
    column: $table.chosen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get correct => $composableBuilder(
    column: $table.correct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CardsTableFilterComposer get card {
    final $$CardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.card,
      referencedTable: $db.cards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CardsTableFilterComposer(
            $db: $db,
            $table: $db.cards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReviewsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReviewsTable> {
  $$ReviewsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get responseMs => $composableBuilder(
    column: $table.responseMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chosen => $composableBuilder(
    column: $table.chosen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get correct => $composableBuilder(
    column: $table.correct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CardsTableOrderingComposer get card {
    final $$CardsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.card,
      referencedTable: $db.cards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CardsTableOrderingComposer(
            $db: $db,
            $table: $db.cards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReviewsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReviewsTable> {
  $$ReviewsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get grade =>
      $composableBuilder(column: $table.grade, builder: (column) => column);

  GeneratedColumn<int> get responseMs => $composableBuilder(
    column: $table.responseMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get chosen =>
      $composableBuilder(column: $table.chosen, builder: (column) => column);

  GeneratedColumn<bool> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => column);

  GeneratedColumn<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => column,
  );

  $$CardsTableAnnotationComposer get card {
    final $$CardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.card,
      referencedTable: $db.cards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CardsTableAnnotationComposer(
            $db: $db,
            $table: $db.cards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReviewsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReviewsTable,
          ReviewRow,
          $$ReviewsTableFilterComposer,
          $$ReviewsTableOrderingComposer,
          $$ReviewsTableAnnotationComposer,
          $$ReviewsTableCreateCompanionBuilder,
          $$ReviewsTableUpdateCompanionBuilder,
          (ReviewRow, $$ReviewsTableReferences),
          ReviewRow,
          PrefetchHooks Function({bool card})
        > {
  $$ReviewsTableTableManager(_$AppDatabase db, $ReviewsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReviewsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReviewsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReviewsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> card = const Value.absent(),
                Value<String> grade = const Value.absent(),
                Value<int> responseMs = const Value.absent(),
                Value<String> chosen = const Value.absent(),
                Value<bool> correct = const Value.absent(),
                Value<DateTime> reviewedAt = const Value.absent(),
              }) => ReviewsCompanion(
                id: id,
                card: card,
                grade: grade,
                responseMs: responseMs,
                chosen: chosen,
                correct: correct,
                reviewedAt: reviewedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int card,
                required String grade,
                required int responseMs,
                required String chosen,
                required bool correct,
                required DateTime reviewedAt,
              }) => ReviewsCompanion.insert(
                id: id,
                card: card,
                grade: grade,
                responseMs: responseMs,
                chosen: chosen,
                correct: correct,
                reviewedAt: reviewedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReviewsTable, ReviewRow>(table),
                  $$ReviewsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({card = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (card) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.card,
                        referencedTable: $$ReviewsTableReferences._cardTable(
                          db,
                        ),
                        referencedColumn: $$ReviewsTableReferences
                            ._cardTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ReviewsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReviewsTable,
      ReviewRow,
      $$ReviewsTableFilterComposer,
      $$ReviewsTableOrderingComposer,
      $$ReviewsTableAnnotationComposer,
      $$ReviewsTableCreateCompanionBuilder,
      $$ReviewsTableUpdateCompanionBuilder,
      (ReviewRow, $$ReviewsTableReferences),
      ReviewRow,
      PrefetchHooks Function({bool card})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$EntriesTableTableManager get entries =>
      $$EntriesTableTableManager(_db, _db.entries);
  $$CardsTableTableManager get cards =>
      $$CardsTableTableManager(_db, _db.cards);
  $$DecoySetsTableTableManager get decoySets =>
      $$DecoySetsTableTableManager(_db, _db.decoySets);
  $$DecoysTableTableManager get decoys =>
      $$DecoysTableTableManager(_db, _db.decoys);
  $$ReviewsTableTableManager get reviews =>
      $$ReviewsTableTableManager(_db, _db.reviews);
}
