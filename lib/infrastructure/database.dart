import 'package:drift/drift.dart';

part 'database.g.dart';

@DataClassName('EntryRow')
class Entries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get kanji => text()();
  TextColumn get reading => text()();
  TextColumn get gloss => text()();
  TextColumn get glossLanguage => text().withDefault(const Constant('id'))();
  DateTimeColumn get createdAt => dateTime()();
}

@DataClassName('CardRow')
@TableIndex(name: 'cards_due', columns: {#due})
class Cards extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get entry => integer().references(Entries, #id)();
  TextColumn get promptFace => text()();
  TextColumn get answerFace => text()();
  DateTimeColumn get due => dateTime()();
  IntColumn get reps => integer().withDefault(const Constant(0))();
  IntColumn get lapses => integer().withDefault(const Constant(0))();
  RealColumn get stability => real().nullable()();
  RealColumn get difficulty => real().nullable()();
  DateTimeColumn get lastReview => dateTime().nullable()();
}

@DataClassName('DecoySetRow')
@TableIndex(
  name: 'decoy_sets_entry_answer',
  columns: {#entry, #answerFace},
  unique: true,
)
class DecoySets extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get entry => integer().references(Entries, #id)();
  TextColumn get answerFace => text()();
}

@DataClassName('DecoyRow')
class Decoys extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get decoySet => integer().references(DecoySets, #id)();
  TextColumn get decoyText => text().named('text')();
  TextColumn get source => text().nullable()();
}

@DataClassName('ReviewRow')
class Reviews extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get card => integer().references(Cards, #id)();
  TextColumn get grade => text()();
  IntColumn get responseMs => integer()();
  TextColumn get chosen => text()();
  BoolColumn get correct => boolean()();
  DateTimeColumn get reviewedAt => dateTime()();
}

@DriftDatabase(tables: [Entries, Cards, DecoySets, Decoys, Reviews])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
