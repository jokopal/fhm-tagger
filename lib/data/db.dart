import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'db.g.dart';

mixin _Id on Table {
  TextColumn get id => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class Projects extends Table with _Id {
  TextColumn get name => text()();
  TextColumn get institution => text().nullable()();
  TextColumn get logoPath => text().nullable()();
  TextColumn get settingsJson => text()();
  BoolColumn get locked => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
}

@DataClassName('SpeciesRow')
class Species extends Table with _Id {
  TextColumn get projectId => text()();
  TextColumn get name => text()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
}

@DataClassName('DamageTypeRow')
class DamageTypes extends Table with _Id {
  TextColumn get projectId => text()();
  TextColumn get code => text()();
  TextColumn get name => text()();
  RealColumn get threshold => real().nullable()();
  TextColumn get basis => text()();
  RealColumn get weight => real()();
  BoolColumn get requiresNote => boolean()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
}

class Periods extends Table with _Id {
  TextColumn get projectId => text()();
  TextColumn get name => text()();
  DateTimeColumn get createdAt => dateTime()();
}

class Plots extends Table with _Id {
  TextColumn get periodId => text()();
  TextColumn get code => text()();
  IntColumn get plantingYear => integer().nullable()();
  TextColumn get dominantSpecies => text().nullable()();
  RealColumn get areaHa => real().nullable()();
  RealColumn get refLat => real().nullable()();
  RealColumn get refLon => real().nullable()();
  RealColumn get slopeDeg => real().nullable()();
  TextColumn get note => text().nullable()();
}

@DataClassName('Pu')
class Pus extends Table with _Id {
  TextColumn get plotId => text()();
  TextColumn get code => text()();
  RealColumn get lat => real().nullable()();
  RealColumn get lon => real().nullable()();
  RealColumn get accuracyM => real().nullable()();
  RealColumn get slopeDeg => real().nullable()();
  DateTimeColumn get startedAt => dateTime()();
  TextColumn get observer => text()();
  BoolColumn get finished => boolean().withDefault(const Constant(false))();
}

class WeatherLogs extends Table with _Id {
  TextColumn get puId => text()();
  DateTimeColumn get at => dateTime()();
  TextColumn get condition => text()();
}

class Measurements extends Table with _Id {
  TextColumn get puId => text()();
  TextColumn get tagNo => text()();
  TextColumn get speciesId => text().nullable()();
  TextColumn get speciesOther => text().nullable()();
  RealColumn get distanceM => real().nullable()();
  RealColumn get azimuthDeg => real().nullable()();
  TextColumn get status => text()();
  TextColumn get deathCause => text().nullable()();
  RealColumn get heightM => real().nullable()();
  RealColumn get crownBaseM => real().nullable()();
  TextColumn get heightMethod => text().nullable()();
  TextColumn get diameterMode => text()();
  RealColumn get luxOutside => real().nullable()();
  RealColumn get luxUnder => real().nullable()();
  DateTimeColumn get luxOutsideAt => dateTime().nullable()();
  DateTimeColumn get luxUnderAt => dateTime().nullable()();
  TextColumn get luxSource => text().nullable()();
  IntColumn get densioSpots => integer().nullable()();
  BoolColumn get densioGrid25 => boolean().withDefault(const Constant(false))();
  RealColumn get dieback => real().nullable()();
  RealColumn get rN => real().nullable()();
  RealColumn get rE => real().nullable()();
  RealColumn get rS => real().nullable()();
  RealColumn get rW => real().nullable()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get note => text().nullable()();
  BoolColumn get doubtful => boolean().withDefault(const Constant(false))();
  TextColumn get observer => text()();
  DateTimeColumn get updatedAt => dateTime()();
}

class Stems extends Table with _Id {
  TextColumn get measurementId => text()();
  IntColumn get idx => integer()();
  RealColumn get value => real()();
}

@DataClassName('DamagePointRow')
class DamagePoints extends Table with _Id {
  TextColumn get measurementId => text()();
  IntColumn get idx => integer()();
  IntColumn get location => integer()();
  TextColumn get typeCode => text()();
  RealColumn get severity => real()();
  TextColumn get note => text().nullable()();
  TextColumn get photoPath => text().nullable()();
}

class Baselines extends Table with _Id {
  TextColumn get projectId => text()();
  TextColumn get plotCode => text()();
  TextColumn get periodId => text()();
  TextColumn get json => text()();
}

@DataClassName('ChangeLogRow')
class ChangeLog extends Table with _Id {
  DateTimeColumn get at => dateTime()();
  TextColumn get observer => text()();
  TextColumn get targetTable => text()();
  TextColumn get rowId => text()();
  TextColumn get columnName => text()();
  TextColumn get oldValue => text().nullable()();
  TextColumn get newValue => text().nullable()();
}

@DriftDatabase(tables: [
  Projects, Species, DamageTypes, Periods, Plots, Pus, WeatherLogs,
  Measurements, Stems, DamagePoints, Baselines, ChangeLog,
])
class AppDb extends _$AppDb {
  AppDb(super.e);
  AppDb.open() : super(driftDatabase(name: 'fhm_tagger'));

  @override
  int get schemaVersion => 1;
}
