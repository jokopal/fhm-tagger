// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'db.dart';

// ignore_for_file: type=lint
class $ProjectsTable extends Projects with TableInfo<$ProjectsTable, Project> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _institutionMeta = const VerificationMeta(
    'institution',
  );
  @override
  late final GeneratedColumn<String> institution = GeneratedColumn<String>(
    'institution',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logoPathMeta = const VerificationMeta(
    'logoPath',
  );
  @override
  late final GeneratedColumn<String> logoPath = GeneratedColumn<String>(
    'logo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _settingsJsonMeta = const VerificationMeta(
    'settingsJson',
  );
  @override
  late final GeneratedColumn<String> settingsJson = GeneratedColumn<String>(
    'settings_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lockedMeta = const VerificationMeta('locked');
  @override
  late final GeneratedColumn<bool> locked = GeneratedColumn<bool>(
    'locked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("locked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    name,
    institution,
    logoPath,
    settingsJson,
    locked,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'projects';
  @override
  VerificationContext validateIntegrity(
    Insertable<Project> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('institution')) {
      context.handle(
        _institutionMeta,
        institution.isAcceptableOrUnknown(
          data['institution']!,
          _institutionMeta,
        ),
      );
    }
    if (data.containsKey('logo_path')) {
      context.handle(
        _logoPathMeta,
        logoPath.isAcceptableOrUnknown(data['logo_path']!, _logoPathMeta),
      );
    }
    if (data.containsKey('settings_json')) {
      context.handle(
        _settingsJsonMeta,
        settingsJson.isAcceptableOrUnknown(
          data['settings_json']!,
          _settingsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_settingsJsonMeta);
    }
    if (data.containsKey('locked')) {
      context.handle(
        _lockedMeta,
        locked.isAcceptableOrUnknown(data['locked']!, _lockedMeta),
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
  Project map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Project(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      institution: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}institution'],
      ),
      logoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_path'],
      ),
      settingsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}settings_json'],
      )!,
      locked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}locked'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ProjectsTable createAlias(String alias) {
    return $ProjectsTable(attachedDatabase, alias);
  }
}

class Project extends DataClass implements Insertable<Project> {
  final String id;
  final String name;
  final String? institution;
  final String? logoPath;
  final String settingsJson;
  final bool locked;
  final DateTime createdAt;
  const Project({
    required this.id,
    required this.name,
    this.institution,
    this.logoPath,
    required this.settingsJson,
    required this.locked,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || institution != null) {
      map['institution'] = Variable<String>(institution);
    }
    if (!nullToAbsent || logoPath != null) {
      map['logo_path'] = Variable<String>(logoPath);
    }
    map['settings_json'] = Variable<String>(settingsJson);
    map['locked'] = Variable<bool>(locked);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ProjectsCompanion toCompanion(bool nullToAbsent) {
    return ProjectsCompanion(
      id: Value(id),
      name: Value(name),
      institution: institution == null && nullToAbsent
          ? const Value.absent()
          : Value(institution),
      logoPath: logoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(logoPath),
      settingsJson: Value(settingsJson),
      locked: Value(locked),
      createdAt: Value(createdAt),
    );
  }

  factory Project.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Project(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      institution: serializer.fromJson<String?>(json['institution']),
      logoPath: serializer.fromJson<String?>(json['logoPath']),
      settingsJson: serializer.fromJson<String>(json['settingsJson']),
      locked: serializer.fromJson<bool>(json['locked']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'institution': serializer.toJson<String?>(institution),
      'logoPath': serializer.toJson<String?>(logoPath),
      'settingsJson': serializer.toJson<String>(settingsJson),
      'locked': serializer.toJson<bool>(locked),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Project copyWith({
    String? id,
    String? name,
    Value<String?> institution = const Value.absent(),
    Value<String?> logoPath = const Value.absent(),
    String? settingsJson,
    bool? locked,
    DateTime? createdAt,
  }) => Project(
    id: id ?? this.id,
    name: name ?? this.name,
    institution: institution.present ? institution.value : this.institution,
    logoPath: logoPath.present ? logoPath.value : this.logoPath,
    settingsJson: settingsJson ?? this.settingsJson,
    locked: locked ?? this.locked,
    createdAt: createdAt ?? this.createdAt,
  );
  Project copyWithCompanion(ProjectsCompanion data) {
    return Project(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      institution: data.institution.present
          ? data.institution.value
          : this.institution,
      logoPath: data.logoPath.present ? data.logoPath.value : this.logoPath,
      settingsJson: data.settingsJson.present
          ? data.settingsJson.value
          : this.settingsJson,
      locked: data.locked.present ? data.locked.value : this.locked,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Project(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('institution: $institution, ')
          ..write('logoPath: $logoPath, ')
          ..write('settingsJson: $settingsJson, ')
          ..write('locked: $locked, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    institution,
    logoPath,
    settingsJson,
    locked,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Project &&
          other.id == this.id &&
          other.name == this.name &&
          other.institution == this.institution &&
          other.logoPath == this.logoPath &&
          other.settingsJson == this.settingsJson &&
          other.locked == this.locked &&
          other.createdAt == this.createdAt);
}

class ProjectsCompanion extends UpdateCompanion<Project> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> institution;
  final Value<String?> logoPath;
  final Value<String> settingsJson;
  final Value<bool> locked;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ProjectsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.institution = const Value.absent(),
    this.logoPath = const Value.absent(),
    this.settingsJson = const Value.absent(),
    this.locked = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectsCompanion.insert({
    required String id,
    required String name,
    this.institution = const Value.absent(),
    this.logoPath = const Value.absent(),
    required String settingsJson,
    this.locked = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       settingsJson = Value(settingsJson),
       createdAt = Value(createdAt);
  static Insertable<Project> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? institution,
    Expression<String>? logoPath,
    Expression<String>? settingsJson,
    Expression<bool>? locked,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (institution != null) 'institution': institution,
      if (logoPath != null) 'logo_path': logoPath,
      if (settingsJson != null) 'settings_json': settingsJson,
      if (locked != null) 'locked': locked,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? institution,
    Value<String?>? logoPath,
    Value<String>? settingsJson,
    Value<bool>? locked,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ProjectsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      institution: institution ?? this.institution,
      logoPath: logoPath ?? this.logoPath,
      settingsJson: settingsJson ?? this.settingsJson,
      locked: locked ?? this.locked,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (institution.present) {
      map['institution'] = Variable<String>(institution.value);
    }
    if (logoPath.present) {
      map['logo_path'] = Variable<String>(logoPath.value);
    }
    if (settingsJson.present) {
      map['settings_json'] = Variable<String>(settingsJson.value);
    }
    if (locked.present) {
      map['locked'] = Variable<bool>(locked.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('institution: $institution, ')
          ..write('logoPath: $logoPath, ')
          ..write('settingsJson: $settingsJson, ')
          ..write('locked: $locked, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SpeciesTable extends Species with TableInfo<$SpeciesTable, SpeciesRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpeciesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [id, projectId, name, active];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'species';
  @override
  VerificationContext validateIntegrity(
    Insertable<SpeciesRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpeciesRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpeciesRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $SpeciesTable createAlias(String alias) {
    return $SpeciesTable(attachedDatabase, alias);
  }
}

class SpeciesRow extends DataClass implements Insertable<SpeciesRow> {
  final String id;
  final String projectId;
  final String name;
  final bool active;
  const SpeciesRow({
    required this.id,
    required this.projectId,
    required this.name,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    map['name'] = Variable<String>(name);
    map['active'] = Variable<bool>(active);
    return map;
  }

  SpeciesCompanion toCompanion(bool nullToAbsent) {
    return SpeciesCompanion(
      id: Value(id),
      projectId: Value(projectId),
      name: Value(name),
      active: Value(active),
    );
  }

  factory SpeciesRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpeciesRow(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      name: serializer.fromJson<String>(json['name']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'name': serializer.toJson<String>(name),
      'active': serializer.toJson<bool>(active),
    };
  }

  SpeciesRow copyWith({
    String? id,
    String? projectId,
    String? name,
    bool? active,
  }) => SpeciesRow(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    name: name ?? this.name,
    active: active ?? this.active,
  );
  SpeciesRow copyWithCompanion(SpeciesCompanion data) {
    return SpeciesRow(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      name: data.name.present ? data.name.value : this.name,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpeciesRow(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('name: $name, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, projectId, name, active);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeciesRow &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.name == this.name &&
          other.active == this.active);
}

class SpeciesCompanion extends UpdateCompanion<SpeciesRow> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String> name;
  final Value<bool> active;
  final Value<int> rowid;
  const SpeciesCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.name = const Value.absent(),
    this.active = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SpeciesCompanion.insert({
    required String id,
    required String projectId,
    required String name,
    this.active = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       name = Value(name);
  static Insertable<SpeciesRow> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? name,
    Expression<bool>? active,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (name != null) 'name': name,
      if (active != null) 'active': active,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SpeciesCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String>? name,
    Value<bool>? active,
    Value<int>? rowid,
  }) {
    return SpeciesCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      name: name ?? this.name,
      active: active ?? this.active,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpeciesCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('name: $name, ')
          ..write('active: $active, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DamageTypesTable extends DamageTypes
    with TableInfo<$DamageTypesTable, DamageTypeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DamageTypesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _thresholdMeta = const VerificationMeta(
    'threshold',
  );
  @override
  late final GeneratedColumn<double> threshold = GeneratedColumn<double>(
    'threshold',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _basisMeta = const VerificationMeta('basis');
  @override
  late final GeneratedColumn<String> basis = GeneratedColumn<String>(
    'basis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<double> weight = GeneratedColumn<double>(
    'weight',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requiresNoteMeta = const VerificationMeta(
    'requiresNote',
  );
  @override
  late final GeneratedColumn<bool> requiresNote = GeneratedColumn<bool>(
    'requires_note',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("requires_note" IN (0, 1))',
    ),
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    projectId,
    code,
    name,
    threshold,
    basis,
    weight,
    requiresNote,
    active,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'damage_types';
  @override
  VerificationContext validateIntegrity(
    Insertable<DamageTypeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('threshold')) {
      context.handle(
        _thresholdMeta,
        threshold.isAcceptableOrUnknown(data['threshold']!, _thresholdMeta),
      );
    }
    if (data.containsKey('basis')) {
      context.handle(
        _basisMeta,
        basis.isAcceptableOrUnknown(data['basis']!, _basisMeta),
      );
    } else if (isInserting) {
      context.missing(_basisMeta);
    }
    if (data.containsKey('weight')) {
      context.handle(
        _weightMeta,
        weight.isAcceptableOrUnknown(data['weight']!, _weightMeta),
      );
    } else if (isInserting) {
      context.missing(_weightMeta);
    }
    if (data.containsKey('requires_note')) {
      context.handle(
        _requiresNoteMeta,
        requiresNote.isAcceptableOrUnknown(
          data['requires_note']!,
          _requiresNoteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requiresNoteMeta);
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DamageTypeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DamageTypeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      threshold: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}threshold'],
      ),
      basis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}basis'],
      )!,
      weight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight'],
      )!,
      requiresNote: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}requires_note'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $DamageTypesTable createAlias(String alias) {
    return $DamageTypesTable(attachedDatabase, alias);
  }
}

class DamageTypeRow extends DataClass implements Insertable<DamageTypeRow> {
  final String id;
  final String projectId;
  final String code;
  final String name;
  final double? threshold;
  final String basis;
  final double weight;
  final bool requiresNote;
  final bool active;
  const DamageTypeRow({
    required this.id,
    required this.projectId,
    required this.code,
    required this.name,
    this.threshold,
    required this.basis,
    required this.weight,
    required this.requiresNote,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || threshold != null) {
      map['threshold'] = Variable<double>(threshold);
    }
    map['basis'] = Variable<String>(basis);
    map['weight'] = Variable<double>(weight);
    map['requires_note'] = Variable<bool>(requiresNote);
    map['active'] = Variable<bool>(active);
    return map;
  }

  DamageTypesCompanion toCompanion(bool nullToAbsent) {
    return DamageTypesCompanion(
      id: Value(id),
      projectId: Value(projectId),
      code: Value(code),
      name: Value(name),
      threshold: threshold == null && nullToAbsent
          ? const Value.absent()
          : Value(threshold),
      basis: Value(basis),
      weight: Value(weight),
      requiresNote: Value(requiresNote),
      active: Value(active),
    );
  }

  factory DamageTypeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DamageTypeRow(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      threshold: serializer.fromJson<double?>(json['threshold']),
      basis: serializer.fromJson<String>(json['basis']),
      weight: serializer.fromJson<double>(json['weight']),
      requiresNote: serializer.fromJson<bool>(json['requiresNote']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'threshold': serializer.toJson<double?>(threshold),
      'basis': serializer.toJson<String>(basis),
      'weight': serializer.toJson<double>(weight),
      'requiresNote': serializer.toJson<bool>(requiresNote),
      'active': serializer.toJson<bool>(active),
    };
  }

  DamageTypeRow copyWith({
    String? id,
    String? projectId,
    String? code,
    String? name,
    Value<double?> threshold = const Value.absent(),
    String? basis,
    double? weight,
    bool? requiresNote,
    bool? active,
  }) => DamageTypeRow(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    code: code ?? this.code,
    name: name ?? this.name,
    threshold: threshold.present ? threshold.value : this.threshold,
    basis: basis ?? this.basis,
    weight: weight ?? this.weight,
    requiresNote: requiresNote ?? this.requiresNote,
    active: active ?? this.active,
  );
  DamageTypeRow copyWithCompanion(DamageTypesCompanion data) {
    return DamageTypeRow(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      threshold: data.threshold.present ? data.threshold.value : this.threshold,
      basis: data.basis.present ? data.basis.value : this.basis,
      weight: data.weight.present ? data.weight.value : this.weight,
      requiresNote: data.requiresNote.present
          ? data.requiresNote.value
          : this.requiresNote,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DamageTypeRow(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('threshold: $threshold, ')
          ..write('basis: $basis, ')
          ..write('weight: $weight, ')
          ..write('requiresNote: $requiresNote, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    projectId,
    code,
    name,
    threshold,
    basis,
    weight,
    requiresNote,
    active,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DamageTypeRow &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.code == this.code &&
          other.name == this.name &&
          other.threshold == this.threshold &&
          other.basis == this.basis &&
          other.weight == this.weight &&
          other.requiresNote == this.requiresNote &&
          other.active == this.active);
}

class DamageTypesCompanion extends UpdateCompanion<DamageTypeRow> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String> code;
  final Value<String> name;
  final Value<double?> threshold;
  final Value<String> basis;
  final Value<double> weight;
  final Value<bool> requiresNote;
  final Value<bool> active;
  final Value<int> rowid;
  const DamageTypesCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.threshold = const Value.absent(),
    this.basis = const Value.absent(),
    this.weight = const Value.absent(),
    this.requiresNote = const Value.absent(),
    this.active = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DamageTypesCompanion.insert({
    required String id,
    required String projectId,
    required String code,
    required String name,
    this.threshold = const Value.absent(),
    required String basis,
    required double weight,
    required bool requiresNote,
    this.active = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       code = Value(code),
       name = Value(name),
       basis = Value(basis),
       weight = Value(weight),
       requiresNote = Value(requiresNote);
  static Insertable<DamageTypeRow> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? code,
    Expression<String>? name,
    Expression<double>? threshold,
    Expression<String>? basis,
    Expression<double>? weight,
    Expression<bool>? requiresNote,
    Expression<bool>? active,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (threshold != null) 'threshold': threshold,
      if (basis != null) 'basis': basis,
      if (weight != null) 'weight': weight,
      if (requiresNote != null) 'requires_note': requiresNote,
      if (active != null) 'active': active,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DamageTypesCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String>? code,
    Value<String>? name,
    Value<double?>? threshold,
    Value<String>? basis,
    Value<double>? weight,
    Value<bool>? requiresNote,
    Value<bool>? active,
    Value<int>? rowid,
  }) {
    return DamageTypesCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      code: code ?? this.code,
      name: name ?? this.name,
      threshold: threshold ?? this.threshold,
      basis: basis ?? this.basis,
      weight: weight ?? this.weight,
      requiresNote: requiresNote ?? this.requiresNote,
      active: active ?? this.active,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (threshold.present) {
      map['threshold'] = Variable<double>(threshold.value);
    }
    if (basis.present) {
      map['basis'] = Variable<String>(basis.value);
    }
    if (weight.present) {
      map['weight'] = Variable<double>(weight.value);
    }
    if (requiresNote.present) {
      map['requires_note'] = Variable<bool>(requiresNote.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DamageTypesCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('threshold: $threshold, ')
          ..write('basis: $basis, ')
          ..write('weight: $weight, ')
          ..write('requiresNote: $requiresNote, ')
          ..write('active: $active, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PeriodsTable extends Periods with TableInfo<$PeriodsTable, Period> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PeriodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  List<GeneratedColumn> get $columns => [id, projectId, name, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'periods';
  @override
  VerificationContext validateIntegrity(
    Insertable<Period> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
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
  Period map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Period(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PeriodsTable createAlias(String alias) {
    return $PeriodsTable(attachedDatabase, alias);
  }
}

class Period extends DataClass implements Insertable<Period> {
  final String id;
  final String projectId;
  final String name;
  final DateTime createdAt;
  const Period({
    required this.id,
    required this.projectId,
    required this.name,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    map['name'] = Variable<String>(name);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PeriodsCompanion toCompanion(bool nullToAbsent) {
    return PeriodsCompanion(
      id: Value(id),
      projectId: Value(projectId),
      name: Value(name),
      createdAt: Value(createdAt),
    );
  }

  factory Period.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Period(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      name: serializer.fromJson<String>(json['name']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'name': serializer.toJson<String>(name),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Period copyWith({
    String? id,
    String? projectId,
    String? name,
    DateTime? createdAt,
  }) => Period(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    name: name ?? this.name,
    createdAt: createdAt ?? this.createdAt,
  );
  Period copyWithCompanion(PeriodsCompanion data) {
    return Period(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Period(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, projectId, name, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Period &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.name == this.name &&
          other.createdAt == this.createdAt);
}

class PeriodsCompanion extends UpdateCompanion<Period> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String> name;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PeriodsCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PeriodsCompanion.insert({
    required String id,
    required String projectId,
    required String name,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<Period> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PeriodsCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String>? name,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return PeriodsCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PeriodsCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlotsTable extends Plots with TableInfo<$PlotsTable, Plot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodIdMeta = const VerificationMeta(
    'periodId',
  );
  @override
  late final GeneratedColumn<String> periodId = GeneratedColumn<String>(
    'period_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plantingYearMeta = const VerificationMeta(
    'plantingYear',
  );
  @override
  late final GeneratedColumn<int> plantingYear = GeneratedColumn<int>(
    'planting_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dominantSpeciesMeta = const VerificationMeta(
    'dominantSpecies',
  );
  @override
  late final GeneratedColumn<String> dominantSpecies = GeneratedColumn<String>(
    'dominant_species',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _areaHaMeta = const VerificationMeta('areaHa');
  @override
  late final GeneratedColumn<double> areaHa = GeneratedColumn<double>(
    'area_ha',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _refLatMeta = const VerificationMeta('refLat');
  @override
  late final GeneratedColumn<double> refLat = GeneratedColumn<double>(
    'ref_lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _refLonMeta = const VerificationMeta('refLon');
  @override
  late final GeneratedColumn<double> refLon = GeneratedColumn<double>(
    'ref_lon',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _slopeDegMeta = const VerificationMeta(
    'slopeDeg',
  );
  @override
  late final GeneratedColumn<double> slopeDeg = GeneratedColumn<double>(
    'slope_deg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _boundaryJsonMeta = const VerificationMeta(
    'boundaryJson',
  );
  @override
  late final GeneratedColumn<String> boundaryJson = GeneratedColumn<String>(
    'boundary_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gridAMeta = const VerificationMeta('gridA');
  @override
  late final GeneratedColumn<double> gridA = GeneratedColumn<double>(
    'grid_a',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gridBMeta = const VerificationMeta('gridB');
  @override
  late final GeneratedColumn<double> gridB = GeneratedColumn<double>(
    'grid_b',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gridAzimuthMeta = const VerificationMeta(
    'gridAzimuth',
  );
  @override
  late final GeneratedColumn<double> gridAzimuth = GeneratedColumn<double>(
    'grid_azimuth',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    periodId,
    code,
    plantingYear,
    dominantSpecies,
    areaHa,
    refLat,
    refLon,
    slopeDeg,
    note,
    boundaryJson,
    gridA,
    gridB,
    gridAzimuth,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plots';
  @override
  VerificationContext validateIntegrity(
    Insertable<Plot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('period_id')) {
      context.handle(
        _periodIdMeta,
        periodId.isAcceptableOrUnknown(data['period_id']!, _periodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_periodIdMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('planting_year')) {
      context.handle(
        _plantingYearMeta,
        plantingYear.isAcceptableOrUnknown(
          data['planting_year']!,
          _plantingYearMeta,
        ),
      );
    }
    if (data.containsKey('dominant_species')) {
      context.handle(
        _dominantSpeciesMeta,
        dominantSpecies.isAcceptableOrUnknown(
          data['dominant_species']!,
          _dominantSpeciesMeta,
        ),
      );
    }
    if (data.containsKey('area_ha')) {
      context.handle(
        _areaHaMeta,
        areaHa.isAcceptableOrUnknown(data['area_ha']!, _areaHaMeta),
      );
    }
    if (data.containsKey('ref_lat')) {
      context.handle(
        _refLatMeta,
        refLat.isAcceptableOrUnknown(data['ref_lat']!, _refLatMeta),
      );
    }
    if (data.containsKey('ref_lon')) {
      context.handle(
        _refLonMeta,
        refLon.isAcceptableOrUnknown(data['ref_lon']!, _refLonMeta),
      );
    }
    if (data.containsKey('slope_deg')) {
      context.handle(
        _slopeDegMeta,
        slopeDeg.isAcceptableOrUnknown(data['slope_deg']!, _slopeDegMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('boundary_json')) {
      context.handle(
        _boundaryJsonMeta,
        boundaryJson.isAcceptableOrUnknown(
          data['boundary_json']!,
          _boundaryJsonMeta,
        ),
      );
    }
    if (data.containsKey('grid_a')) {
      context.handle(
        _gridAMeta,
        gridA.isAcceptableOrUnknown(data['grid_a']!, _gridAMeta),
      );
    }
    if (data.containsKey('grid_b')) {
      context.handle(
        _gridBMeta,
        gridB.isAcceptableOrUnknown(data['grid_b']!, _gridBMeta),
      );
    }
    if (data.containsKey('grid_azimuth')) {
      context.handle(
        _gridAzimuthMeta,
        gridAzimuth.isAcceptableOrUnknown(
          data['grid_azimuth']!,
          _gridAzimuthMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Plot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Plot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      periodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period_id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      plantingYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}planting_year'],
      ),
      dominantSpecies: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dominant_species'],
      ),
      areaHa: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}area_ha'],
      ),
      refLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ref_lat'],
      ),
      refLon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ref_lon'],
      ),
      slopeDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}slope_deg'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      boundaryJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}boundary_json'],
      ),
      gridA: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grid_a'],
      ),
      gridB: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grid_b'],
      ),
      gridAzimuth: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grid_azimuth'],
      ),
    );
  }

  @override
  $PlotsTable createAlias(String alias) {
    return $PlotsTable(attachedDatabase, alias);
  }
}

class Plot extends DataClass implements Insertable<Plot> {
  final String id;
  final String periodId;
  final String code;
  final int? plantingYear;
  final String? dominantSpecies;
  final double? areaHa;
  final double? refLat;
  final double? refLon;
  final double? slopeDeg;
  final String? note;

  /// Metode reklamasi: batas blok ([[lat,lon],…]) dan parameter transek.
  final String? boundaryJson;
  final double? gridA;
  final double? gridB;
  final double? gridAzimuth;
  const Plot({
    required this.id,
    required this.periodId,
    required this.code,
    this.plantingYear,
    this.dominantSpecies,
    this.areaHa,
    this.refLat,
    this.refLon,
    this.slopeDeg,
    this.note,
    this.boundaryJson,
    this.gridA,
    this.gridB,
    this.gridAzimuth,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['period_id'] = Variable<String>(periodId);
    map['code'] = Variable<String>(code);
    if (!nullToAbsent || plantingYear != null) {
      map['planting_year'] = Variable<int>(plantingYear);
    }
    if (!nullToAbsent || dominantSpecies != null) {
      map['dominant_species'] = Variable<String>(dominantSpecies);
    }
    if (!nullToAbsent || areaHa != null) {
      map['area_ha'] = Variable<double>(areaHa);
    }
    if (!nullToAbsent || refLat != null) {
      map['ref_lat'] = Variable<double>(refLat);
    }
    if (!nullToAbsent || refLon != null) {
      map['ref_lon'] = Variable<double>(refLon);
    }
    if (!nullToAbsent || slopeDeg != null) {
      map['slope_deg'] = Variable<double>(slopeDeg);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || boundaryJson != null) {
      map['boundary_json'] = Variable<String>(boundaryJson);
    }
    if (!nullToAbsent || gridA != null) {
      map['grid_a'] = Variable<double>(gridA);
    }
    if (!nullToAbsent || gridB != null) {
      map['grid_b'] = Variable<double>(gridB);
    }
    if (!nullToAbsent || gridAzimuth != null) {
      map['grid_azimuth'] = Variable<double>(gridAzimuth);
    }
    return map;
  }

  PlotsCompanion toCompanion(bool nullToAbsent) {
    return PlotsCompanion(
      id: Value(id),
      periodId: Value(periodId),
      code: Value(code),
      plantingYear: plantingYear == null && nullToAbsent
          ? const Value.absent()
          : Value(plantingYear),
      dominantSpecies: dominantSpecies == null && nullToAbsent
          ? const Value.absent()
          : Value(dominantSpecies),
      areaHa: areaHa == null && nullToAbsent
          ? const Value.absent()
          : Value(areaHa),
      refLat: refLat == null && nullToAbsent
          ? const Value.absent()
          : Value(refLat),
      refLon: refLon == null && nullToAbsent
          ? const Value.absent()
          : Value(refLon),
      slopeDeg: slopeDeg == null && nullToAbsent
          ? const Value.absent()
          : Value(slopeDeg),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      boundaryJson: boundaryJson == null && nullToAbsent
          ? const Value.absent()
          : Value(boundaryJson),
      gridA: gridA == null && nullToAbsent
          ? const Value.absent()
          : Value(gridA),
      gridB: gridB == null && nullToAbsent
          ? const Value.absent()
          : Value(gridB),
      gridAzimuth: gridAzimuth == null && nullToAbsent
          ? const Value.absent()
          : Value(gridAzimuth),
    );
  }

  factory Plot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Plot(
      id: serializer.fromJson<String>(json['id']),
      periodId: serializer.fromJson<String>(json['periodId']),
      code: serializer.fromJson<String>(json['code']),
      plantingYear: serializer.fromJson<int?>(json['plantingYear']),
      dominantSpecies: serializer.fromJson<String?>(json['dominantSpecies']),
      areaHa: serializer.fromJson<double?>(json['areaHa']),
      refLat: serializer.fromJson<double?>(json['refLat']),
      refLon: serializer.fromJson<double?>(json['refLon']),
      slopeDeg: serializer.fromJson<double?>(json['slopeDeg']),
      note: serializer.fromJson<String?>(json['note']),
      boundaryJson: serializer.fromJson<String?>(json['boundaryJson']),
      gridA: serializer.fromJson<double?>(json['gridA']),
      gridB: serializer.fromJson<double?>(json['gridB']),
      gridAzimuth: serializer.fromJson<double?>(json['gridAzimuth']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'periodId': serializer.toJson<String>(periodId),
      'code': serializer.toJson<String>(code),
      'plantingYear': serializer.toJson<int?>(plantingYear),
      'dominantSpecies': serializer.toJson<String?>(dominantSpecies),
      'areaHa': serializer.toJson<double?>(areaHa),
      'refLat': serializer.toJson<double?>(refLat),
      'refLon': serializer.toJson<double?>(refLon),
      'slopeDeg': serializer.toJson<double?>(slopeDeg),
      'note': serializer.toJson<String?>(note),
      'boundaryJson': serializer.toJson<String?>(boundaryJson),
      'gridA': serializer.toJson<double?>(gridA),
      'gridB': serializer.toJson<double?>(gridB),
      'gridAzimuth': serializer.toJson<double?>(gridAzimuth),
    };
  }

  Plot copyWith({
    String? id,
    String? periodId,
    String? code,
    Value<int?> plantingYear = const Value.absent(),
    Value<String?> dominantSpecies = const Value.absent(),
    Value<double?> areaHa = const Value.absent(),
    Value<double?> refLat = const Value.absent(),
    Value<double?> refLon = const Value.absent(),
    Value<double?> slopeDeg = const Value.absent(),
    Value<String?> note = const Value.absent(),
    Value<String?> boundaryJson = const Value.absent(),
    Value<double?> gridA = const Value.absent(),
    Value<double?> gridB = const Value.absent(),
    Value<double?> gridAzimuth = const Value.absent(),
  }) => Plot(
    id: id ?? this.id,
    periodId: periodId ?? this.periodId,
    code: code ?? this.code,
    plantingYear: plantingYear.present ? plantingYear.value : this.plantingYear,
    dominantSpecies: dominantSpecies.present
        ? dominantSpecies.value
        : this.dominantSpecies,
    areaHa: areaHa.present ? areaHa.value : this.areaHa,
    refLat: refLat.present ? refLat.value : this.refLat,
    refLon: refLon.present ? refLon.value : this.refLon,
    slopeDeg: slopeDeg.present ? slopeDeg.value : this.slopeDeg,
    note: note.present ? note.value : this.note,
    boundaryJson: boundaryJson.present ? boundaryJson.value : this.boundaryJson,
    gridA: gridA.present ? gridA.value : this.gridA,
    gridB: gridB.present ? gridB.value : this.gridB,
    gridAzimuth: gridAzimuth.present ? gridAzimuth.value : this.gridAzimuth,
  );
  Plot copyWithCompanion(PlotsCompanion data) {
    return Plot(
      id: data.id.present ? data.id.value : this.id,
      periodId: data.periodId.present ? data.periodId.value : this.periodId,
      code: data.code.present ? data.code.value : this.code,
      plantingYear: data.plantingYear.present
          ? data.plantingYear.value
          : this.plantingYear,
      dominantSpecies: data.dominantSpecies.present
          ? data.dominantSpecies.value
          : this.dominantSpecies,
      areaHa: data.areaHa.present ? data.areaHa.value : this.areaHa,
      refLat: data.refLat.present ? data.refLat.value : this.refLat,
      refLon: data.refLon.present ? data.refLon.value : this.refLon,
      slopeDeg: data.slopeDeg.present ? data.slopeDeg.value : this.slopeDeg,
      note: data.note.present ? data.note.value : this.note,
      boundaryJson: data.boundaryJson.present
          ? data.boundaryJson.value
          : this.boundaryJson,
      gridA: data.gridA.present ? data.gridA.value : this.gridA,
      gridB: data.gridB.present ? data.gridB.value : this.gridB,
      gridAzimuth: data.gridAzimuth.present
          ? data.gridAzimuth.value
          : this.gridAzimuth,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Plot(')
          ..write('id: $id, ')
          ..write('periodId: $periodId, ')
          ..write('code: $code, ')
          ..write('plantingYear: $plantingYear, ')
          ..write('dominantSpecies: $dominantSpecies, ')
          ..write('areaHa: $areaHa, ')
          ..write('refLat: $refLat, ')
          ..write('refLon: $refLon, ')
          ..write('slopeDeg: $slopeDeg, ')
          ..write('note: $note, ')
          ..write('boundaryJson: $boundaryJson, ')
          ..write('gridA: $gridA, ')
          ..write('gridB: $gridB, ')
          ..write('gridAzimuth: $gridAzimuth')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    periodId,
    code,
    plantingYear,
    dominantSpecies,
    areaHa,
    refLat,
    refLon,
    slopeDeg,
    note,
    boundaryJson,
    gridA,
    gridB,
    gridAzimuth,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Plot &&
          other.id == this.id &&
          other.periodId == this.periodId &&
          other.code == this.code &&
          other.plantingYear == this.plantingYear &&
          other.dominantSpecies == this.dominantSpecies &&
          other.areaHa == this.areaHa &&
          other.refLat == this.refLat &&
          other.refLon == this.refLon &&
          other.slopeDeg == this.slopeDeg &&
          other.note == this.note &&
          other.boundaryJson == this.boundaryJson &&
          other.gridA == this.gridA &&
          other.gridB == this.gridB &&
          other.gridAzimuth == this.gridAzimuth);
}

class PlotsCompanion extends UpdateCompanion<Plot> {
  final Value<String> id;
  final Value<String> periodId;
  final Value<String> code;
  final Value<int?> plantingYear;
  final Value<String?> dominantSpecies;
  final Value<double?> areaHa;
  final Value<double?> refLat;
  final Value<double?> refLon;
  final Value<double?> slopeDeg;
  final Value<String?> note;
  final Value<String?> boundaryJson;
  final Value<double?> gridA;
  final Value<double?> gridB;
  final Value<double?> gridAzimuth;
  final Value<int> rowid;
  const PlotsCompanion({
    this.id = const Value.absent(),
    this.periodId = const Value.absent(),
    this.code = const Value.absent(),
    this.plantingYear = const Value.absent(),
    this.dominantSpecies = const Value.absent(),
    this.areaHa = const Value.absent(),
    this.refLat = const Value.absent(),
    this.refLon = const Value.absent(),
    this.slopeDeg = const Value.absent(),
    this.note = const Value.absent(),
    this.boundaryJson = const Value.absent(),
    this.gridA = const Value.absent(),
    this.gridB = const Value.absent(),
    this.gridAzimuth = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlotsCompanion.insert({
    required String id,
    required String periodId,
    required String code,
    this.plantingYear = const Value.absent(),
    this.dominantSpecies = const Value.absent(),
    this.areaHa = const Value.absent(),
    this.refLat = const Value.absent(),
    this.refLon = const Value.absent(),
    this.slopeDeg = const Value.absent(),
    this.note = const Value.absent(),
    this.boundaryJson = const Value.absent(),
    this.gridA = const Value.absent(),
    this.gridB = const Value.absent(),
    this.gridAzimuth = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       periodId = Value(periodId),
       code = Value(code);
  static Insertable<Plot> custom({
    Expression<String>? id,
    Expression<String>? periodId,
    Expression<String>? code,
    Expression<int>? plantingYear,
    Expression<String>? dominantSpecies,
    Expression<double>? areaHa,
    Expression<double>? refLat,
    Expression<double>? refLon,
    Expression<double>? slopeDeg,
    Expression<String>? note,
    Expression<String>? boundaryJson,
    Expression<double>? gridA,
    Expression<double>? gridB,
    Expression<double>? gridAzimuth,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (periodId != null) 'period_id': periodId,
      if (code != null) 'code': code,
      if (plantingYear != null) 'planting_year': plantingYear,
      if (dominantSpecies != null) 'dominant_species': dominantSpecies,
      if (areaHa != null) 'area_ha': areaHa,
      if (refLat != null) 'ref_lat': refLat,
      if (refLon != null) 'ref_lon': refLon,
      if (slopeDeg != null) 'slope_deg': slopeDeg,
      if (note != null) 'note': note,
      if (boundaryJson != null) 'boundary_json': boundaryJson,
      if (gridA != null) 'grid_a': gridA,
      if (gridB != null) 'grid_b': gridB,
      if (gridAzimuth != null) 'grid_azimuth': gridAzimuth,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlotsCompanion copyWith({
    Value<String>? id,
    Value<String>? periodId,
    Value<String>? code,
    Value<int?>? plantingYear,
    Value<String?>? dominantSpecies,
    Value<double?>? areaHa,
    Value<double?>? refLat,
    Value<double?>? refLon,
    Value<double?>? slopeDeg,
    Value<String?>? note,
    Value<String?>? boundaryJson,
    Value<double?>? gridA,
    Value<double?>? gridB,
    Value<double?>? gridAzimuth,
    Value<int>? rowid,
  }) {
    return PlotsCompanion(
      id: id ?? this.id,
      periodId: periodId ?? this.periodId,
      code: code ?? this.code,
      plantingYear: plantingYear ?? this.plantingYear,
      dominantSpecies: dominantSpecies ?? this.dominantSpecies,
      areaHa: areaHa ?? this.areaHa,
      refLat: refLat ?? this.refLat,
      refLon: refLon ?? this.refLon,
      slopeDeg: slopeDeg ?? this.slopeDeg,
      note: note ?? this.note,
      boundaryJson: boundaryJson ?? this.boundaryJson,
      gridA: gridA ?? this.gridA,
      gridB: gridB ?? this.gridB,
      gridAzimuth: gridAzimuth ?? this.gridAzimuth,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (periodId.present) {
      map['period_id'] = Variable<String>(periodId.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (plantingYear.present) {
      map['planting_year'] = Variable<int>(plantingYear.value);
    }
    if (dominantSpecies.present) {
      map['dominant_species'] = Variable<String>(dominantSpecies.value);
    }
    if (areaHa.present) {
      map['area_ha'] = Variable<double>(areaHa.value);
    }
    if (refLat.present) {
      map['ref_lat'] = Variable<double>(refLat.value);
    }
    if (refLon.present) {
      map['ref_lon'] = Variable<double>(refLon.value);
    }
    if (slopeDeg.present) {
      map['slope_deg'] = Variable<double>(slopeDeg.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (boundaryJson.present) {
      map['boundary_json'] = Variable<String>(boundaryJson.value);
    }
    if (gridA.present) {
      map['grid_a'] = Variable<double>(gridA.value);
    }
    if (gridB.present) {
      map['grid_b'] = Variable<double>(gridB.value);
    }
    if (gridAzimuth.present) {
      map['grid_azimuth'] = Variable<double>(gridAzimuth.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlotsCompanion(')
          ..write('id: $id, ')
          ..write('periodId: $periodId, ')
          ..write('code: $code, ')
          ..write('plantingYear: $plantingYear, ')
          ..write('dominantSpecies: $dominantSpecies, ')
          ..write('areaHa: $areaHa, ')
          ..write('refLat: $refLat, ')
          ..write('refLon: $refLon, ')
          ..write('slopeDeg: $slopeDeg, ')
          ..write('note: $note, ')
          ..write('boundaryJson: $boundaryJson, ')
          ..write('gridA: $gridA, ')
          ..write('gridB: $gridB, ')
          ..write('gridAzimuth: $gridAzimuth, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PusTable extends Pus with TableInfo<$PusTable, Pu> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PusTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plotIdMeta = const VerificationMeta('plotId');
  @override
  late final GeneratedColumn<String> plotId = GeneratedColumn<String>(
    'plot_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lonMeta = const VerificationMeta('lon');
  @override
  late final GeneratedColumn<double> lon = GeneratedColumn<double>(
    'lon',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accuracyMMeta = const VerificationMeta(
    'accuracyM',
  );
  @override
  late final GeneratedColumn<double> accuracyM = GeneratedColumn<double>(
    'accuracy_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _slopeDegMeta = const VerificationMeta(
    'slopeDeg',
  );
  @override
  late final GeneratedColumn<double> slopeDeg = GeneratedColumn<double>(
    'slope_deg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _observerMeta = const VerificationMeta(
    'observer',
  );
  @override
  late final GeneratedColumn<String> observer = GeneratedColumn<String>(
    'observer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finishedMeta = const VerificationMeta(
    'finished',
  );
  @override
  late final GeneratedColumn<bool> finished = GeneratedColumn<bool>(
    'finished',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("finished" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _plannedMeta = const VerificationMeta(
    'planned',
  );
  @override
  late final GeneratedColumn<bool> planned = GeneratedColumn<bool>(
    'planned',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("planned" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _skipReasonMeta = const VerificationMeta(
    'skipReason',
  );
  @override
  late final GeneratedColumn<String> skipReason = GeneratedColumn<String>(
    'skip_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    plotId,
    code,
    lat,
    lon,
    accuracyM,
    slopeDeg,
    startedAt,
    observer,
    finished,
    planned,
    skipReason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pus';
  @override
  VerificationContext validateIntegrity(
    Insertable<Pu> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('plot_id')) {
      context.handle(
        _plotIdMeta,
        plotId.isAcceptableOrUnknown(data['plot_id']!, _plotIdMeta),
      );
    } else if (isInserting) {
      context.missing(_plotIdMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    }
    if (data.containsKey('lon')) {
      context.handle(
        _lonMeta,
        lon.isAcceptableOrUnknown(data['lon']!, _lonMeta),
      );
    }
    if (data.containsKey('accuracy_m')) {
      context.handle(
        _accuracyMMeta,
        accuracyM.isAcceptableOrUnknown(data['accuracy_m']!, _accuracyMMeta),
      );
    }
    if (data.containsKey('slope_deg')) {
      context.handle(
        _slopeDegMeta,
        slopeDeg.isAcceptableOrUnknown(data['slope_deg']!, _slopeDegMeta),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('observer')) {
      context.handle(
        _observerMeta,
        observer.isAcceptableOrUnknown(data['observer']!, _observerMeta),
      );
    } else if (isInserting) {
      context.missing(_observerMeta);
    }
    if (data.containsKey('finished')) {
      context.handle(
        _finishedMeta,
        finished.isAcceptableOrUnknown(data['finished']!, _finishedMeta),
      );
    }
    if (data.containsKey('planned')) {
      context.handle(
        _plannedMeta,
        planned.isAcceptableOrUnknown(data['planned']!, _plannedMeta),
      );
    }
    if (data.containsKey('skip_reason')) {
      context.handle(
        _skipReasonMeta,
        skipReason.isAcceptableOrUnknown(data['skip_reason']!, _skipReasonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Pu map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Pu(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      plotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plot_id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      ),
      lon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lon'],
      ),
      accuracyM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy_m'],
      ),
      slopeDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}slope_deg'],
      ),
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      observer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observer'],
      )!,
      finished: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}finished'],
      )!,
      planned: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}planned'],
      )!,
      skipReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skip_reason'],
      ),
    );
  }

  @override
  $PusTable createAlias(String alias) {
    return $PusTable(attachedDatabase, alias);
  }
}

class Pu extends DataClass implements Insertable<Pu> {
  final String id;
  final String plotId;
  final String code;
  final double? lat;
  final double? lon;
  final double? accuracyM;
  final double? slopeDeg;
  final DateTime startedAt;
  final String observer;
  final bool finished;

  /// Titik rencana dari transek yang belum diambil GPS-nya.
  final bool planned;

  /// Alasan titik non-plot (jalan, kolam, tebing); bila terisi, plot tidak dihitung.
  final String? skipReason;
  const Pu({
    required this.id,
    required this.plotId,
    required this.code,
    this.lat,
    this.lon,
    this.accuracyM,
    this.slopeDeg,
    required this.startedAt,
    required this.observer,
    required this.finished,
    required this.planned,
    this.skipReason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['plot_id'] = Variable<String>(plotId);
    map['code'] = Variable<String>(code);
    if (!nullToAbsent || lat != null) {
      map['lat'] = Variable<double>(lat);
    }
    if (!nullToAbsent || lon != null) {
      map['lon'] = Variable<double>(lon);
    }
    if (!nullToAbsent || accuracyM != null) {
      map['accuracy_m'] = Variable<double>(accuracyM);
    }
    if (!nullToAbsent || slopeDeg != null) {
      map['slope_deg'] = Variable<double>(slopeDeg);
    }
    map['started_at'] = Variable<DateTime>(startedAt);
    map['observer'] = Variable<String>(observer);
    map['finished'] = Variable<bool>(finished);
    map['planned'] = Variable<bool>(planned);
    if (!nullToAbsent || skipReason != null) {
      map['skip_reason'] = Variable<String>(skipReason);
    }
    return map;
  }

  PusCompanion toCompanion(bool nullToAbsent) {
    return PusCompanion(
      id: Value(id),
      plotId: Value(plotId),
      code: Value(code),
      lat: lat == null && nullToAbsent ? const Value.absent() : Value(lat),
      lon: lon == null && nullToAbsent ? const Value.absent() : Value(lon),
      accuracyM: accuracyM == null && nullToAbsent
          ? const Value.absent()
          : Value(accuracyM),
      slopeDeg: slopeDeg == null && nullToAbsent
          ? const Value.absent()
          : Value(slopeDeg),
      startedAt: Value(startedAt),
      observer: Value(observer),
      finished: Value(finished),
      planned: Value(planned),
      skipReason: skipReason == null && nullToAbsent
          ? const Value.absent()
          : Value(skipReason),
    );
  }

  factory Pu.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Pu(
      id: serializer.fromJson<String>(json['id']),
      plotId: serializer.fromJson<String>(json['plotId']),
      code: serializer.fromJson<String>(json['code']),
      lat: serializer.fromJson<double?>(json['lat']),
      lon: serializer.fromJson<double?>(json['lon']),
      accuracyM: serializer.fromJson<double?>(json['accuracyM']),
      slopeDeg: serializer.fromJson<double?>(json['slopeDeg']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      observer: serializer.fromJson<String>(json['observer']),
      finished: serializer.fromJson<bool>(json['finished']),
      planned: serializer.fromJson<bool>(json['planned']),
      skipReason: serializer.fromJson<String?>(json['skipReason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'plotId': serializer.toJson<String>(plotId),
      'code': serializer.toJson<String>(code),
      'lat': serializer.toJson<double?>(lat),
      'lon': serializer.toJson<double?>(lon),
      'accuracyM': serializer.toJson<double?>(accuracyM),
      'slopeDeg': serializer.toJson<double?>(slopeDeg),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'observer': serializer.toJson<String>(observer),
      'finished': serializer.toJson<bool>(finished),
      'planned': serializer.toJson<bool>(planned),
      'skipReason': serializer.toJson<String?>(skipReason),
    };
  }

  Pu copyWith({
    String? id,
    String? plotId,
    String? code,
    Value<double?> lat = const Value.absent(),
    Value<double?> lon = const Value.absent(),
    Value<double?> accuracyM = const Value.absent(),
    Value<double?> slopeDeg = const Value.absent(),
    DateTime? startedAt,
    String? observer,
    bool? finished,
    bool? planned,
    Value<String?> skipReason = const Value.absent(),
  }) => Pu(
    id: id ?? this.id,
    plotId: plotId ?? this.plotId,
    code: code ?? this.code,
    lat: lat.present ? lat.value : this.lat,
    lon: lon.present ? lon.value : this.lon,
    accuracyM: accuracyM.present ? accuracyM.value : this.accuracyM,
    slopeDeg: slopeDeg.present ? slopeDeg.value : this.slopeDeg,
    startedAt: startedAt ?? this.startedAt,
    observer: observer ?? this.observer,
    finished: finished ?? this.finished,
    planned: planned ?? this.planned,
    skipReason: skipReason.present ? skipReason.value : this.skipReason,
  );
  Pu copyWithCompanion(PusCompanion data) {
    return Pu(
      id: data.id.present ? data.id.value : this.id,
      plotId: data.plotId.present ? data.plotId.value : this.plotId,
      code: data.code.present ? data.code.value : this.code,
      lat: data.lat.present ? data.lat.value : this.lat,
      lon: data.lon.present ? data.lon.value : this.lon,
      accuracyM: data.accuracyM.present ? data.accuracyM.value : this.accuracyM,
      slopeDeg: data.slopeDeg.present ? data.slopeDeg.value : this.slopeDeg,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      observer: data.observer.present ? data.observer.value : this.observer,
      finished: data.finished.present ? data.finished.value : this.finished,
      planned: data.planned.present ? data.planned.value : this.planned,
      skipReason: data.skipReason.present
          ? data.skipReason.value
          : this.skipReason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Pu(')
          ..write('id: $id, ')
          ..write('plotId: $plotId, ')
          ..write('code: $code, ')
          ..write('lat: $lat, ')
          ..write('lon: $lon, ')
          ..write('accuracyM: $accuracyM, ')
          ..write('slopeDeg: $slopeDeg, ')
          ..write('startedAt: $startedAt, ')
          ..write('observer: $observer, ')
          ..write('finished: $finished, ')
          ..write('planned: $planned, ')
          ..write('skipReason: $skipReason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    plotId,
    code,
    lat,
    lon,
    accuracyM,
    slopeDeg,
    startedAt,
    observer,
    finished,
    planned,
    skipReason,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Pu &&
          other.id == this.id &&
          other.plotId == this.plotId &&
          other.code == this.code &&
          other.lat == this.lat &&
          other.lon == this.lon &&
          other.accuracyM == this.accuracyM &&
          other.slopeDeg == this.slopeDeg &&
          other.startedAt == this.startedAt &&
          other.observer == this.observer &&
          other.finished == this.finished &&
          other.planned == this.planned &&
          other.skipReason == this.skipReason);
}

class PusCompanion extends UpdateCompanion<Pu> {
  final Value<String> id;
  final Value<String> plotId;
  final Value<String> code;
  final Value<double?> lat;
  final Value<double?> lon;
  final Value<double?> accuracyM;
  final Value<double?> slopeDeg;
  final Value<DateTime> startedAt;
  final Value<String> observer;
  final Value<bool> finished;
  final Value<bool> planned;
  final Value<String?> skipReason;
  final Value<int> rowid;
  const PusCompanion({
    this.id = const Value.absent(),
    this.plotId = const Value.absent(),
    this.code = const Value.absent(),
    this.lat = const Value.absent(),
    this.lon = const Value.absent(),
    this.accuracyM = const Value.absent(),
    this.slopeDeg = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.observer = const Value.absent(),
    this.finished = const Value.absent(),
    this.planned = const Value.absent(),
    this.skipReason = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PusCompanion.insert({
    required String id,
    required String plotId,
    required String code,
    this.lat = const Value.absent(),
    this.lon = const Value.absent(),
    this.accuracyM = const Value.absent(),
    this.slopeDeg = const Value.absent(),
    required DateTime startedAt,
    required String observer,
    this.finished = const Value.absent(),
    this.planned = const Value.absent(),
    this.skipReason = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       plotId = Value(plotId),
       code = Value(code),
       startedAt = Value(startedAt),
       observer = Value(observer);
  static Insertable<Pu> custom({
    Expression<String>? id,
    Expression<String>? plotId,
    Expression<String>? code,
    Expression<double>? lat,
    Expression<double>? lon,
    Expression<double>? accuracyM,
    Expression<double>? slopeDeg,
    Expression<DateTime>? startedAt,
    Expression<String>? observer,
    Expression<bool>? finished,
    Expression<bool>? planned,
    Expression<String>? skipReason,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plotId != null) 'plot_id': plotId,
      if (code != null) 'code': code,
      if (lat != null) 'lat': lat,
      if (lon != null) 'lon': lon,
      if (accuracyM != null) 'accuracy_m': accuracyM,
      if (slopeDeg != null) 'slope_deg': slopeDeg,
      if (startedAt != null) 'started_at': startedAt,
      if (observer != null) 'observer': observer,
      if (finished != null) 'finished': finished,
      if (planned != null) 'planned': planned,
      if (skipReason != null) 'skip_reason': skipReason,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PusCompanion copyWith({
    Value<String>? id,
    Value<String>? plotId,
    Value<String>? code,
    Value<double?>? lat,
    Value<double?>? lon,
    Value<double?>? accuracyM,
    Value<double?>? slopeDeg,
    Value<DateTime>? startedAt,
    Value<String>? observer,
    Value<bool>? finished,
    Value<bool>? planned,
    Value<String?>? skipReason,
    Value<int>? rowid,
  }) {
    return PusCompanion(
      id: id ?? this.id,
      plotId: plotId ?? this.plotId,
      code: code ?? this.code,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
      accuracyM: accuracyM ?? this.accuracyM,
      slopeDeg: slopeDeg ?? this.slopeDeg,
      startedAt: startedAt ?? this.startedAt,
      observer: observer ?? this.observer,
      finished: finished ?? this.finished,
      planned: planned ?? this.planned,
      skipReason: skipReason ?? this.skipReason,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (plotId.present) {
      map['plot_id'] = Variable<String>(plotId.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lon.present) {
      map['lon'] = Variable<double>(lon.value);
    }
    if (accuracyM.present) {
      map['accuracy_m'] = Variable<double>(accuracyM.value);
    }
    if (slopeDeg.present) {
      map['slope_deg'] = Variable<double>(slopeDeg.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (observer.present) {
      map['observer'] = Variable<String>(observer.value);
    }
    if (finished.present) {
      map['finished'] = Variable<bool>(finished.value);
    }
    if (planned.present) {
      map['planned'] = Variable<bool>(planned.value);
    }
    if (skipReason.present) {
      map['skip_reason'] = Variable<String>(skipReason.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PusCompanion(')
          ..write('id: $id, ')
          ..write('plotId: $plotId, ')
          ..write('code: $code, ')
          ..write('lat: $lat, ')
          ..write('lon: $lon, ')
          ..write('accuracyM: $accuracyM, ')
          ..write('slopeDeg: $slopeDeg, ')
          ..write('startedAt: $startedAt, ')
          ..write('observer: $observer, ')
          ..write('finished: $finished, ')
          ..write('planned: $planned, ')
          ..write('skipReason: $skipReason, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WeatherLogsTable extends WeatherLogs
    with TableInfo<$WeatherLogsTable, WeatherLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeatherLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _puIdMeta = const VerificationMeta('puId');
  @override
  late final GeneratedColumn<String> puId = GeneratedColumn<String>(
    'pu_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conditionMeta = const VerificationMeta(
    'condition',
  );
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, puId, at, condition];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weather_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeatherLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('pu_id')) {
      context.handle(
        _puIdMeta,
        puId.isAcceptableOrUnknown(data['pu_id']!, _puIdMeta),
      );
    } else if (isInserting) {
      context.missing(_puIdMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('condition')) {
      context.handle(
        _conditionMeta,
        condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta),
      );
    } else if (isInserting) {
      context.missing(_conditionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeatherLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeatherLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      puId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pu_id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      condition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition'],
      )!,
    );
  }

  @override
  $WeatherLogsTable createAlias(String alias) {
    return $WeatherLogsTable(attachedDatabase, alias);
  }
}

class WeatherLog extends DataClass implements Insertable<WeatherLog> {
  final String id;
  final String puId;
  final DateTime at;
  final String condition;
  const WeatherLog({
    required this.id,
    required this.puId,
    required this.at,
    required this.condition,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['pu_id'] = Variable<String>(puId);
    map['at'] = Variable<DateTime>(at);
    map['condition'] = Variable<String>(condition);
    return map;
  }

  WeatherLogsCompanion toCompanion(bool nullToAbsent) {
    return WeatherLogsCompanion(
      id: Value(id),
      puId: Value(puId),
      at: Value(at),
      condition: Value(condition),
    );
  }

  factory WeatherLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeatherLog(
      id: serializer.fromJson<String>(json['id']),
      puId: serializer.fromJson<String>(json['puId']),
      at: serializer.fromJson<DateTime>(json['at']),
      condition: serializer.fromJson<String>(json['condition']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'puId': serializer.toJson<String>(puId),
      'at': serializer.toJson<DateTime>(at),
      'condition': serializer.toJson<String>(condition),
    };
  }

  WeatherLog copyWith({
    String? id,
    String? puId,
    DateTime? at,
    String? condition,
  }) => WeatherLog(
    id: id ?? this.id,
    puId: puId ?? this.puId,
    at: at ?? this.at,
    condition: condition ?? this.condition,
  );
  WeatherLog copyWithCompanion(WeatherLogsCompanion data) {
    return WeatherLog(
      id: data.id.present ? data.id.value : this.id,
      puId: data.puId.present ? data.puId.value : this.puId,
      at: data.at.present ? data.at.value : this.at,
      condition: data.condition.present ? data.condition.value : this.condition,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeatherLog(')
          ..write('id: $id, ')
          ..write('puId: $puId, ')
          ..write('at: $at, ')
          ..write('condition: $condition')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, puId, at, condition);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeatherLog &&
          other.id == this.id &&
          other.puId == this.puId &&
          other.at == this.at &&
          other.condition == this.condition);
}

class WeatherLogsCompanion extends UpdateCompanion<WeatherLog> {
  final Value<String> id;
  final Value<String> puId;
  final Value<DateTime> at;
  final Value<String> condition;
  final Value<int> rowid;
  const WeatherLogsCompanion({
    this.id = const Value.absent(),
    this.puId = const Value.absent(),
    this.at = const Value.absent(),
    this.condition = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WeatherLogsCompanion.insert({
    required String id,
    required String puId,
    required DateTime at,
    required String condition,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       puId = Value(puId),
       at = Value(at),
       condition = Value(condition);
  static Insertable<WeatherLog> custom({
    Expression<String>? id,
    Expression<String>? puId,
    Expression<DateTime>? at,
    Expression<String>? condition,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (puId != null) 'pu_id': puId,
      if (at != null) 'at': at,
      if (condition != null) 'condition': condition,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WeatherLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? puId,
    Value<DateTime>? at,
    Value<String>? condition,
    Value<int>? rowid,
  }) {
    return WeatherLogsCompanion(
      id: id ?? this.id,
      puId: puId ?? this.puId,
      at: at ?? this.at,
      condition: condition ?? this.condition,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (puId.present) {
      map['pu_id'] = Variable<String>(puId.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeatherLogsCompanion(')
          ..write('id: $id, ')
          ..write('puId: $puId, ')
          ..write('at: $at, ')
          ..write('condition: $condition, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MeasurementsTable extends Measurements
    with TableInfo<$MeasurementsTable, Measurement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MeasurementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _puIdMeta = const VerificationMeta('puId');
  @override
  late final GeneratedColumn<String> puId = GeneratedColumn<String>(
    'pu_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tagNoMeta = const VerificationMeta('tagNo');
  @override
  late final GeneratedColumn<String> tagNo = GeneratedColumn<String>(
    'tag_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _speciesIdMeta = const VerificationMeta(
    'speciesId',
  );
  @override
  late final GeneratedColumn<String> speciesId = GeneratedColumn<String>(
    'species_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _speciesOtherMeta = const VerificationMeta(
    'speciesOther',
  );
  @override
  late final GeneratedColumn<String> speciesOther = GeneratedColumn<String>(
    'species_other',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distanceMMeta = const VerificationMeta(
    'distanceM',
  );
  @override
  late final GeneratedColumn<double> distanceM = GeneratedColumn<double>(
    'distance_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _azimuthDegMeta = const VerificationMeta(
    'azimuthDeg',
  );
  @override
  late final GeneratedColumn<double> azimuthDeg = GeneratedColumn<double>(
    'azimuth_deg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deathCauseMeta = const VerificationMeta(
    'deathCause',
  );
  @override
  late final GeneratedColumn<String> deathCause = GeneratedColumn<String>(
    'death_cause',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightMMeta = const VerificationMeta(
    'heightM',
  );
  @override
  late final GeneratedColumn<double> heightM = GeneratedColumn<double>(
    'height_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _crownBaseMMeta = const VerificationMeta(
    'crownBaseM',
  );
  @override
  late final GeneratedColumn<double> crownBaseM = GeneratedColumn<double>(
    'crown_base_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightMethodMeta = const VerificationMeta(
    'heightMethod',
  );
  @override
  late final GeneratedColumn<String> heightMethod = GeneratedColumn<String>(
    'height_method',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diameterModeMeta = const VerificationMeta(
    'diameterMode',
  );
  @override
  late final GeneratedColumn<String> diameterMode = GeneratedColumn<String>(
    'diameter_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measurePointMeta = const VerificationMeta(
    'measurePoint',
  );
  @override
  late final GeneratedColumn<String> measurePoint = GeneratedColumn<String>(
    'measure_point',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _measureHeightMMeta = const VerificationMeta(
    'measureHeightM',
  );
  @override
  late final GeneratedColumn<double> measureHeightM = GeneratedColumn<double>(
    'measure_height_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _luxOutsideMeta = const VerificationMeta(
    'luxOutside',
  );
  @override
  late final GeneratedColumn<double> luxOutside = GeneratedColumn<double>(
    'lux_outside',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _luxUnderMeta = const VerificationMeta(
    'luxUnder',
  );
  @override
  late final GeneratedColumn<double> luxUnder = GeneratedColumn<double>(
    'lux_under',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _luxOutsideAtMeta = const VerificationMeta(
    'luxOutsideAt',
  );
  @override
  late final GeneratedColumn<DateTime> luxOutsideAt = GeneratedColumn<DateTime>(
    'lux_outside_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _luxUnderAtMeta = const VerificationMeta(
    'luxUnderAt',
  );
  @override
  late final GeneratedColumn<DateTime> luxUnderAt = GeneratedColumn<DateTime>(
    'lux_under_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _luxSourceMeta = const VerificationMeta(
    'luxSource',
  );
  @override
  late final GeneratedColumn<String> luxSource = GeneratedColumn<String>(
    'lux_source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _densioSpotsMeta = const VerificationMeta(
    'densioSpots',
  );
  @override
  late final GeneratedColumn<int> densioSpots = GeneratedColumn<int>(
    'densio_spots',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _densioGrid25Meta = const VerificationMeta(
    'densioGrid25',
  );
  @override
  late final GeneratedColumn<bool> densioGrid25 = GeneratedColumn<bool>(
    'densio_grid25',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("densio_grid25" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _diebackMeta = const VerificationMeta(
    'dieback',
  );
  @override
  late final GeneratedColumn<double> dieback = GeneratedColumn<double>(
    'dieback',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rNMeta = const VerificationMeta('rN');
  @override
  late final GeneratedColumn<double> rN = GeneratedColumn<double>(
    'r_n',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rEMeta = const VerificationMeta('rE');
  @override
  late final GeneratedColumn<double> rE = GeneratedColumn<double>(
    'r_e',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rSMeta = const VerificationMeta('rS');
  @override
  late final GeneratedColumn<double> rS = GeneratedColumn<double>(
    'r_s',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rWMeta = const VerificationMeta('rW');
  @override
  late final GeneratedColumn<double> rW = GeneratedColumn<double>(
    'r_w',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _doubtfulMeta = const VerificationMeta(
    'doubtful',
  );
  @override
  late final GeneratedColumn<bool> doubtful = GeneratedColumn<bool>(
    'doubtful',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("doubtful" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _observerMeta = const VerificationMeta(
    'observer',
  );
  @override
  late final GeneratedColumn<String> observer = GeneratedColumn<String>(
    'observer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    puId,
    tagNo,
    speciesId,
    speciesOther,
    distanceM,
    azimuthDeg,
    status,
    deathCause,
    heightM,
    crownBaseM,
    heightMethod,
    diameterMode,
    measurePoint,
    measureHeightM,
    luxOutside,
    luxUnder,
    luxOutsideAt,
    luxUnderAt,
    luxSource,
    densioSpots,
    densioGrid25,
    dieback,
    rN,
    rE,
    rS,
    rW,
    photoPath,
    note,
    doubtful,
    observer,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'measurements';
  @override
  VerificationContext validateIntegrity(
    Insertable<Measurement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('pu_id')) {
      context.handle(
        _puIdMeta,
        puId.isAcceptableOrUnknown(data['pu_id']!, _puIdMeta),
      );
    } else if (isInserting) {
      context.missing(_puIdMeta);
    }
    if (data.containsKey('tag_no')) {
      context.handle(
        _tagNoMeta,
        tagNo.isAcceptableOrUnknown(data['tag_no']!, _tagNoMeta),
      );
    } else if (isInserting) {
      context.missing(_tagNoMeta);
    }
    if (data.containsKey('species_id')) {
      context.handle(
        _speciesIdMeta,
        speciesId.isAcceptableOrUnknown(data['species_id']!, _speciesIdMeta),
      );
    }
    if (data.containsKey('species_other')) {
      context.handle(
        _speciesOtherMeta,
        speciesOther.isAcceptableOrUnknown(
          data['species_other']!,
          _speciesOtherMeta,
        ),
      );
    }
    if (data.containsKey('distance_m')) {
      context.handle(
        _distanceMMeta,
        distanceM.isAcceptableOrUnknown(data['distance_m']!, _distanceMMeta),
      );
    }
    if (data.containsKey('azimuth_deg')) {
      context.handle(
        _azimuthDegMeta,
        azimuthDeg.isAcceptableOrUnknown(data['azimuth_deg']!, _azimuthDegMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('death_cause')) {
      context.handle(
        _deathCauseMeta,
        deathCause.isAcceptableOrUnknown(data['death_cause']!, _deathCauseMeta),
      );
    }
    if (data.containsKey('height_m')) {
      context.handle(
        _heightMMeta,
        heightM.isAcceptableOrUnknown(data['height_m']!, _heightMMeta),
      );
    }
    if (data.containsKey('crown_base_m')) {
      context.handle(
        _crownBaseMMeta,
        crownBaseM.isAcceptableOrUnknown(
          data['crown_base_m']!,
          _crownBaseMMeta,
        ),
      );
    }
    if (data.containsKey('height_method')) {
      context.handle(
        _heightMethodMeta,
        heightMethod.isAcceptableOrUnknown(
          data['height_method']!,
          _heightMethodMeta,
        ),
      );
    }
    if (data.containsKey('diameter_mode')) {
      context.handle(
        _diameterModeMeta,
        diameterMode.isAcceptableOrUnknown(
          data['diameter_mode']!,
          _diameterModeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_diameterModeMeta);
    }
    if (data.containsKey('measure_point')) {
      context.handle(
        _measurePointMeta,
        measurePoint.isAcceptableOrUnknown(
          data['measure_point']!,
          _measurePointMeta,
        ),
      );
    }
    if (data.containsKey('measure_height_m')) {
      context.handle(
        _measureHeightMMeta,
        measureHeightM.isAcceptableOrUnknown(
          data['measure_height_m']!,
          _measureHeightMMeta,
        ),
      );
    }
    if (data.containsKey('lux_outside')) {
      context.handle(
        _luxOutsideMeta,
        luxOutside.isAcceptableOrUnknown(data['lux_outside']!, _luxOutsideMeta),
      );
    }
    if (data.containsKey('lux_under')) {
      context.handle(
        _luxUnderMeta,
        luxUnder.isAcceptableOrUnknown(data['lux_under']!, _luxUnderMeta),
      );
    }
    if (data.containsKey('lux_outside_at')) {
      context.handle(
        _luxOutsideAtMeta,
        luxOutsideAt.isAcceptableOrUnknown(
          data['lux_outside_at']!,
          _luxOutsideAtMeta,
        ),
      );
    }
    if (data.containsKey('lux_under_at')) {
      context.handle(
        _luxUnderAtMeta,
        luxUnderAt.isAcceptableOrUnknown(
          data['lux_under_at']!,
          _luxUnderAtMeta,
        ),
      );
    }
    if (data.containsKey('lux_source')) {
      context.handle(
        _luxSourceMeta,
        luxSource.isAcceptableOrUnknown(data['lux_source']!, _luxSourceMeta),
      );
    }
    if (data.containsKey('densio_spots')) {
      context.handle(
        _densioSpotsMeta,
        densioSpots.isAcceptableOrUnknown(
          data['densio_spots']!,
          _densioSpotsMeta,
        ),
      );
    }
    if (data.containsKey('densio_grid25')) {
      context.handle(
        _densioGrid25Meta,
        densioGrid25.isAcceptableOrUnknown(
          data['densio_grid25']!,
          _densioGrid25Meta,
        ),
      );
    }
    if (data.containsKey('dieback')) {
      context.handle(
        _diebackMeta,
        dieback.isAcceptableOrUnknown(data['dieback']!, _diebackMeta),
      );
    }
    if (data.containsKey('r_n')) {
      context.handle(_rNMeta, rN.isAcceptableOrUnknown(data['r_n']!, _rNMeta));
    }
    if (data.containsKey('r_e')) {
      context.handle(_rEMeta, rE.isAcceptableOrUnknown(data['r_e']!, _rEMeta));
    }
    if (data.containsKey('r_s')) {
      context.handle(_rSMeta, rS.isAcceptableOrUnknown(data['r_s']!, _rSMeta));
    }
    if (data.containsKey('r_w')) {
      context.handle(_rWMeta, rW.isAcceptableOrUnknown(data['r_w']!, _rWMeta));
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('doubtful')) {
      context.handle(
        _doubtfulMeta,
        doubtful.isAcceptableOrUnknown(data['doubtful']!, _doubtfulMeta),
      );
    }
    if (data.containsKey('observer')) {
      context.handle(
        _observerMeta,
        observer.isAcceptableOrUnknown(data['observer']!, _observerMeta),
      );
    } else if (isInserting) {
      context.missing(_observerMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Measurement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Measurement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      puId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pu_id'],
      )!,
      tagNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag_no'],
      )!,
      speciesId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species_id'],
      ),
      speciesOther: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species_other'],
      ),
      distanceM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_m'],
      ),
      azimuthDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}azimuth_deg'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      deathCause: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}death_cause'],
      ),
      heightM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_m'],
      ),
      crownBaseM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}crown_base_m'],
      ),
      heightMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}height_method'],
      ),
      diameterMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diameter_mode'],
      )!,
      measurePoint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measure_point'],
      ),
      measureHeightM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}measure_height_m'],
      ),
      luxOutside: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lux_outside'],
      ),
      luxUnder: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lux_under'],
      ),
      luxOutsideAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}lux_outside_at'],
      ),
      luxUnderAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}lux_under_at'],
      ),
      luxSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lux_source'],
      ),
      densioSpots: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}densio_spots'],
      ),
      densioGrid25: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}densio_grid25'],
      )!,
      dieback: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dieback'],
      ),
      rN: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}r_n'],
      ),
      rE: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}r_e'],
      ),
      rS: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}r_s'],
      ),
      rW: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}r_w'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      doubtful: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}doubtful'],
      )!,
      observer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observer'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MeasurementsTable createAlias(String alias) {
    return $MeasurementsTable(attachedDatabase, alias);
  }
}

class Measurement extends DataClass implements Insertable<Measurement> {
  final String id;
  final String puId;
  final String tagNo;
  final String? speciesId;
  final String? speciesOther;
  final double? distanceM;
  final double? azimuthDeg;
  final String status;
  final String? deathCause;
  final double? heightM;
  final double? crownBaseM;
  final String? heightMethod;
  final String diameterMode;

  /// 'dbh' / 'drc' pilihan pengamat (reklamasi); null = otomatis dari tinggi.
  final String? measurePoint;
  final double? measureHeightM;
  final double? luxOutside;
  final double? luxUnder;
  final DateTime? luxOutsideAt;
  final DateTime? luxUnderAt;
  final String? luxSource;
  final int? densioSpots;
  final bool densioGrid25;
  final double? dieback;
  final double? rN;
  final double? rE;
  final double? rS;
  final double? rW;
  final String? photoPath;
  final String? note;
  final bool doubtful;
  final String observer;
  final DateTime updatedAt;
  const Measurement({
    required this.id,
    required this.puId,
    required this.tagNo,
    this.speciesId,
    this.speciesOther,
    this.distanceM,
    this.azimuthDeg,
    required this.status,
    this.deathCause,
    this.heightM,
    this.crownBaseM,
    this.heightMethod,
    required this.diameterMode,
    this.measurePoint,
    this.measureHeightM,
    this.luxOutside,
    this.luxUnder,
    this.luxOutsideAt,
    this.luxUnderAt,
    this.luxSource,
    this.densioSpots,
    required this.densioGrid25,
    this.dieback,
    this.rN,
    this.rE,
    this.rS,
    this.rW,
    this.photoPath,
    this.note,
    required this.doubtful,
    required this.observer,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['pu_id'] = Variable<String>(puId);
    map['tag_no'] = Variable<String>(tagNo);
    if (!nullToAbsent || speciesId != null) {
      map['species_id'] = Variable<String>(speciesId);
    }
    if (!nullToAbsent || speciesOther != null) {
      map['species_other'] = Variable<String>(speciesOther);
    }
    if (!nullToAbsent || distanceM != null) {
      map['distance_m'] = Variable<double>(distanceM);
    }
    if (!nullToAbsent || azimuthDeg != null) {
      map['azimuth_deg'] = Variable<double>(azimuthDeg);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || deathCause != null) {
      map['death_cause'] = Variable<String>(deathCause);
    }
    if (!nullToAbsent || heightM != null) {
      map['height_m'] = Variable<double>(heightM);
    }
    if (!nullToAbsent || crownBaseM != null) {
      map['crown_base_m'] = Variable<double>(crownBaseM);
    }
    if (!nullToAbsent || heightMethod != null) {
      map['height_method'] = Variable<String>(heightMethod);
    }
    map['diameter_mode'] = Variable<String>(diameterMode);
    if (!nullToAbsent || measurePoint != null) {
      map['measure_point'] = Variable<String>(measurePoint);
    }
    if (!nullToAbsent || measureHeightM != null) {
      map['measure_height_m'] = Variable<double>(measureHeightM);
    }
    if (!nullToAbsent || luxOutside != null) {
      map['lux_outside'] = Variable<double>(luxOutside);
    }
    if (!nullToAbsent || luxUnder != null) {
      map['lux_under'] = Variable<double>(luxUnder);
    }
    if (!nullToAbsent || luxOutsideAt != null) {
      map['lux_outside_at'] = Variable<DateTime>(luxOutsideAt);
    }
    if (!nullToAbsent || luxUnderAt != null) {
      map['lux_under_at'] = Variable<DateTime>(luxUnderAt);
    }
    if (!nullToAbsent || luxSource != null) {
      map['lux_source'] = Variable<String>(luxSource);
    }
    if (!nullToAbsent || densioSpots != null) {
      map['densio_spots'] = Variable<int>(densioSpots);
    }
    map['densio_grid25'] = Variable<bool>(densioGrid25);
    if (!nullToAbsent || dieback != null) {
      map['dieback'] = Variable<double>(dieback);
    }
    if (!nullToAbsent || rN != null) {
      map['r_n'] = Variable<double>(rN);
    }
    if (!nullToAbsent || rE != null) {
      map['r_e'] = Variable<double>(rE);
    }
    if (!nullToAbsent || rS != null) {
      map['r_s'] = Variable<double>(rS);
    }
    if (!nullToAbsent || rW != null) {
      map['r_w'] = Variable<double>(rW);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['doubtful'] = Variable<bool>(doubtful);
    map['observer'] = Variable<String>(observer);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MeasurementsCompanion toCompanion(bool nullToAbsent) {
    return MeasurementsCompanion(
      id: Value(id),
      puId: Value(puId),
      tagNo: Value(tagNo),
      speciesId: speciesId == null && nullToAbsent
          ? const Value.absent()
          : Value(speciesId),
      speciesOther: speciesOther == null && nullToAbsent
          ? const Value.absent()
          : Value(speciesOther),
      distanceM: distanceM == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceM),
      azimuthDeg: azimuthDeg == null && nullToAbsent
          ? const Value.absent()
          : Value(azimuthDeg),
      status: Value(status),
      deathCause: deathCause == null && nullToAbsent
          ? const Value.absent()
          : Value(deathCause),
      heightM: heightM == null && nullToAbsent
          ? const Value.absent()
          : Value(heightM),
      crownBaseM: crownBaseM == null && nullToAbsent
          ? const Value.absent()
          : Value(crownBaseM),
      heightMethod: heightMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(heightMethod),
      diameterMode: Value(diameterMode),
      measurePoint: measurePoint == null && nullToAbsent
          ? const Value.absent()
          : Value(measurePoint),
      measureHeightM: measureHeightM == null && nullToAbsent
          ? const Value.absent()
          : Value(measureHeightM),
      luxOutside: luxOutside == null && nullToAbsent
          ? const Value.absent()
          : Value(luxOutside),
      luxUnder: luxUnder == null && nullToAbsent
          ? const Value.absent()
          : Value(luxUnder),
      luxOutsideAt: luxOutsideAt == null && nullToAbsent
          ? const Value.absent()
          : Value(luxOutsideAt),
      luxUnderAt: luxUnderAt == null && nullToAbsent
          ? const Value.absent()
          : Value(luxUnderAt),
      luxSource: luxSource == null && nullToAbsent
          ? const Value.absent()
          : Value(luxSource),
      densioSpots: densioSpots == null && nullToAbsent
          ? const Value.absent()
          : Value(densioSpots),
      densioGrid25: Value(densioGrid25),
      dieback: dieback == null && nullToAbsent
          ? const Value.absent()
          : Value(dieback),
      rN: rN == null && nullToAbsent ? const Value.absent() : Value(rN),
      rE: rE == null && nullToAbsent ? const Value.absent() : Value(rE),
      rS: rS == null && nullToAbsent ? const Value.absent() : Value(rS),
      rW: rW == null && nullToAbsent ? const Value.absent() : Value(rW),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      doubtful: Value(doubtful),
      observer: Value(observer),
      updatedAt: Value(updatedAt),
    );
  }

  factory Measurement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Measurement(
      id: serializer.fromJson<String>(json['id']),
      puId: serializer.fromJson<String>(json['puId']),
      tagNo: serializer.fromJson<String>(json['tagNo']),
      speciesId: serializer.fromJson<String?>(json['speciesId']),
      speciesOther: serializer.fromJson<String?>(json['speciesOther']),
      distanceM: serializer.fromJson<double?>(json['distanceM']),
      azimuthDeg: serializer.fromJson<double?>(json['azimuthDeg']),
      status: serializer.fromJson<String>(json['status']),
      deathCause: serializer.fromJson<String?>(json['deathCause']),
      heightM: serializer.fromJson<double?>(json['heightM']),
      crownBaseM: serializer.fromJson<double?>(json['crownBaseM']),
      heightMethod: serializer.fromJson<String?>(json['heightMethod']),
      diameterMode: serializer.fromJson<String>(json['diameterMode']),
      measurePoint: serializer.fromJson<String?>(json['measurePoint']),
      measureHeightM: serializer.fromJson<double?>(json['measureHeightM']),
      luxOutside: serializer.fromJson<double?>(json['luxOutside']),
      luxUnder: serializer.fromJson<double?>(json['luxUnder']),
      luxOutsideAt: serializer.fromJson<DateTime?>(json['luxOutsideAt']),
      luxUnderAt: serializer.fromJson<DateTime?>(json['luxUnderAt']),
      luxSource: serializer.fromJson<String?>(json['luxSource']),
      densioSpots: serializer.fromJson<int?>(json['densioSpots']),
      densioGrid25: serializer.fromJson<bool>(json['densioGrid25']),
      dieback: serializer.fromJson<double?>(json['dieback']),
      rN: serializer.fromJson<double?>(json['rN']),
      rE: serializer.fromJson<double?>(json['rE']),
      rS: serializer.fromJson<double?>(json['rS']),
      rW: serializer.fromJson<double?>(json['rW']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      note: serializer.fromJson<String?>(json['note']),
      doubtful: serializer.fromJson<bool>(json['doubtful']),
      observer: serializer.fromJson<String>(json['observer']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'puId': serializer.toJson<String>(puId),
      'tagNo': serializer.toJson<String>(tagNo),
      'speciesId': serializer.toJson<String?>(speciesId),
      'speciesOther': serializer.toJson<String?>(speciesOther),
      'distanceM': serializer.toJson<double?>(distanceM),
      'azimuthDeg': serializer.toJson<double?>(azimuthDeg),
      'status': serializer.toJson<String>(status),
      'deathCause': serializer.toJson<String?>(deathCause),
      'heightM': serializer.toJson<double?>(heightM),
      'crownBaseM': serializer.toJson<double?>(crownBaseM),
      'heightMethod': serializer.toJson<String?>(heightMethod),
      'diameterMode': serializer.toJson<String>(diameterMode),
      'measurePoint': serializer.toJson<String?>(measurePoint),
      'measureHeightM': serializer.toJson<double?>(measureHeightM),
      'luxOutside': serializer.toJson<double?>(luxOutside),
      'luxUnder': serializer.toJson<double?>(luxUnder),
      'luxOutsideAt': serializer.toJson<DateTime?>(luxOutsideAt),
      'luxUnderAt': serializer.toJson<DateTime?>(luxUnderAt),
      'luxSource': serializer.toJson<String?>(luxSource),
      'densioSpots': serializer.toJson<int?>(densioSpots),
      'densioGrid25': serializer.toJson<bool>(densioGrid25),
      'dieback': serializer.toJson<double?>(dieback),
      'rN': serializer.toJson<double?>(rN),
      'rE': serializer.toJson<double?>(rE),
      'rS': serializer.toJson<double?>(rS),
      'rW': serializer.toJson<double?>(rW),
      'photoPath': serializer.toJson<String?>(photoPath),
      'note': serializer.toJson<String?>(note),
      'doubtful': serializer.toJson<bool>(doubtful),
      'observer': serializer.toJson<String>(observer),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Measurement copyWith({
    String? id,
    String? puId,
    String? tagNo,
    Value<String?> speciesId = const Value.absent(),
    Value<String?> speciesOther = const Value.absent(),
    Value<double?> distanceM = const Value.absent(),
    Value<double?> azimuthDeg = const Value.absent(),
    String? status,
    Value<String?> deathCause = const Value.absent(),
    Value<double?> heightM = const Value.absent(),
    Value<double?> crownBaseM = const Value.absent(),
    Value<String?> heightMethod = const Value.absent(),
    String? diameterMode,
    Value<String?> measurePoint = const Value.absent(),
    Value<double?> measureHeightM = const Value.absent(),
    Value<double?> luxOutside = const Value.absent(),
    Value<double?> luxUnder = const Value.absent(),
    Value<DateTime?> luxOutsideAt = const Value.absent(),
    Value<DateTime?> luxUnderAt = const Value.absent(),
    Value<String?> luxSource = const Value.absent(),
    Value<int?> densioSpots = const Value.absent(),
    bool? densioGrid25,
    Value<double?> dieback = const Value.absent(),
    Value<double?> rN = const Value.absent(),
    Value<double?> rE = const Value.absent(),
    Value<double?> rS = const Value.absent(),
    Value<double?> rW = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
    Value<String?> note = const Value.absent(),
    bool? doubtful,
    String? observer,
    DateTime? updatedAt,
  }) => Measurement(
    id: id ?? this.id,
    puId: puId ?? this.puId,
    tagNo: tagNo ?? this.tagNo,
    speciesId: speciesId.present ? speciesId.value : this.speciesId,
    speciesOther: speciesOther.present ? speciesOther.value : this.speciesOther,
    distanceM: distanceM.present ? distanceM.value : this.distanceM,
    azimuthDeg: azimuthDeg.present ? azimuthDeg.value : this.azimuthDeg,
    status: status ?? this.status,
    deathCause: deathCause.present ? deathCause.value : this.deathCause,
    heightM: heightM.present ? heightM.value : this.heightM,
    crownBaseM: crownBaseM.present ? crownBaseM.value : this.crownBaseM,
    heightMethod: heightMethod.present ? heightMethod.value : this.heightMethod,
    diameterMode: diameterMode ?? this.diameterMode,
    measurePoint: measurePoint.present ? measurePoint.value : this.measurePoint,
    measureHeightM: measureHeightM.present
        ? measureHeightM.value
        : this.measureHeightM,
    luxOutside: luxOutside.present ? luxOutside.value : this.luxOutside,
    luxUnder: luxUnder.present ? luxUnder.value : this.luxUnder,
    luxOutsideAt: luxOutsideAt.present ? luxOutsideAt.value : this.luxOutsideAt,
    luxUnderAt: luxUnderAt.present ? luxUnderAt.value : this.luxUnderAt,
    luxSource: luxSource.present ? luxSource.value : this.luxSource,
    densioSpots: densioSpots.present ? densioSpots.value : this.densioSpots,
    densioGrid25: densioGrid25 ?? this.densioGrid25,
    dieback: dieback.present ? dieback.value : this.dieback,
    rN: rN.present ? rN.value : this.rN,
    rE: rE.present ? rE.value : this.rE,
    rS: rS.present ? rS.value : this.rS,
    rW: rW.present ? rW.value : this.rW,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    note: note.present ? note.value : this.note,
    doubtful: doubtful ?? this.doubtful,
    observer: observer ?? this.observer,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Measurement copyWithCompanion(MeasurementsCompanion data) {
    return Measurement(
      id: data.id.present ? data.id.value : this.id,
      puId: data.puId.present ? data.puId.value : this.puId,
      tagNo: data.tagNo.present ? data.tagNo.value : this.tagNo,
      speciesId: data.speciesId.present ? data.speciesId.value : this.speciesId,
      speciesOther: data.speciesOther.present
          ? data.speciesOther.value
          : this.speciesOther,
      distanceM: data.distanceM.present ? data.distanceM.value : this.distanceM,
      azimuthDeg: data.azimuthDeg.present
          ? data.azimuthDeg.value
          : this.azimuthDeg,
      status: data.status.present ? data.status.value : this.status,
      deathCause: data.deathCause.present
          ? data.deathCause.value
          : this.deathCause,
      heightM: data.heightM.present ? data.heightM.value : this.heightM,
      crownBaseM: data.crownBaseM.present
          ? data.crownBaseM.value
          : this.crownBaseM,
      heightMethod: data.heightMethod.present
          ? data.heightMethod.value
          : this.heightMethod,
      diameterMode: data.diameterMode.present
          ? data.diameterMode.value
          : this.diameterMode,
      measurePoint: data.measurePoint.present
          ? data.measurePoint.value
          : this.measurePoint,
      measureHeightM: data.measureHeightM.present
          ? data.measureHeightM.value
          : this.measureHeightM,
      luxOutside: data.luxOutside.present
          ? data.luxOutside.value
          : this.luxOutside,
      luxUnder: data.luxUnder.present ? data.luxUnder.value : this.luxUnder,
      luxOutsideAt: data.luxOutsideAt.present
          ? data.luxOutsideAt.value
          : this.luxOutsideAt,
      luxUnderAt: data.luxUnderAt.present
          ? data.luxUnderAt.value
          : this.luxUnderAt,
      luxSource: data.luxSource.present ? data.luxSource.value : this.luxSource,
      densioSpots: data.densioSpots.present
          ? data.densioSpots.value
          : this.densioSpots,
      densioGrid25: data.densioGrid25.present
          ? data.densioGrid25.value
          : this.densioGrid25,
      dieback: data.dieback.present ? data.dieback.value : this.dieback,
      rN: data.rN.present ? data.rN.value : this.rN,
      rE: data.rE.present ? data.rE.value : this.rE,
      rS: data.rS.present ? data.rS.value : this.rS,
      rW: data.rW.present ? data.rW.value : this.rW,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      note: data.note.present ? data.note.value : this.note,
      doubtful: data.doubtful.present ? data.doubtful.value : this.doubtful,
      observer: data.observer.present ? data.observer.value : this.observer,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Measurement(')
          ..write('id: $id, ')
          ..write('puId: $puId, ')
          ..write('tagNo: $tagNo, ')
          ..write('speciesId: $speciesId, ')
          ..write('speciesOther: $speciesOther, ')
          ..write('distanceM: $distanceM, ')
          ..write('azimuthDeg: $azimuthDeg, ')
          ..write('status: $status, ')
          ..write('deathCause: $deathCause, ')
          ..write('heightM: $heightM, ')
          ..write('crownBaseM: $crownBaseM, ')
          ..write('heightMethod: $heightMethod, ')
          ..write('diameterMode: $diameterMode, ')
          ..write('measurePoint: $measurePoint, ')
          ..write('measureHeightM: $measureHeightM, ')
          ..write('luxOutside: $luxOutside, ')
          ..write('luxUnder: $luxUnder, ')
          ..write('luxOutsideAt: $luxOutsideAt, ')
          ..write('luxUnderAt: $luxUnderAt, ')
          ..write('luxSource: $luxSource, ')
          ..write('densioSpots: $densioSpots, ')
          ..write('densioGrid25: $densioGrid25, ')
          ..write('dieback: $dieback, ')
          ..write('rN: $rN, ')
          ..write('rE: $rE, ')
          ..write('rS: $rS, ')
          ..write('rW: $rW, ')
          ..write('photoPath: $photoPath, ')
          ..write('note: $note, ')
          ..write('doubtful: $doubtful, ')
          ..write('observer: $observer, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    puId,
    tagNo,
    speciesId,
    speciesOther,
    distanceM,
    azimuthDeg,
    status,
    deathCause,
    heightM,
    crownBaseM,
    heightMethod,
    diameterMode,
    measurePoint,
    measureHeightM,
    luxOutside,
    luxUnder,
    luxOutsideAt,
    luxUnderAt,
    luxSource,
    densioSpots,
    densioGrid25,
    dieback,
    rN,
    rE,
    rS,
    rW,
    photoPath,
    note,
    doubtful,
    observer,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Measurement &&
          other.id == this.id &&
          other.puId == this.puId &&
          other.tagNo == this.tagNo &&
          other.speciesId == this.speciesId &&
          other.speciesOther == this.speciesOther &&
          other.distanceM == this.distanceM &&
          other.azimuthDeg == this.azimuthDeg &&
          other.status == this.status &&
          other.deathCause == this.deathCause &&
          other.heightM == this.heightM &&
          other.crownBaseM == this.crownBaseM &&
          other.heightMethod == this.heightMethod &&
          other.diameterMode == this.diameterMode &&
          other.measurePoint == this.measurePoint &&
          other.measureHeightM == this.measureHeightM &&
          other.luxOutside == this.luxOutside &&
          other.luxUnder == this.luxUnder &&
          other.luxOutsideAt == this.luxOutsideAt &&
          other.luxUnderAt == this.luxUnderAt &&
          other.luxSource == this.luxSource &&
          other.densioSpots == this.densioSpots &&
          other.densioGrid25 == this.densioGrid25 &&
          other.dieback == this.dieback &&
          other.rN == this.rN &&
          other.rE == this.rE &&
          other.rS == this.rS &&
          other.rW == this.rW &&
          other.photoPath == this.photoPath &&
          other.note == this.note &&
          other.doubtful == this.doubtful &&
          other.observer == this.observer &&
          other.updatedAt == this.updatedAt);
}

class MeasurementsCompanion extends UpdateCompanion<Measurement> {
  final Value<String> id;
  final Value<String> puId;
  final Value<String> tagNo;
  final Value<String?> speciesId;
  final Value<String?> speciesOther;
  final Value<double?> distanceM;
  final Value<double?> azimuthDeg;
  final Value<String> status;
  final Value<String?> deathCause;
  final Value<double?> heightM;
  final Value<double?> crownBaseM;
  final Value<String?> heightMethod;
  final Value<String> diameterMode;
  final Value<String?> measurePoint;
  final Value<double?> measureHeightM;
  final Value<double?> luxOutside;
  final Value<double?> luxUnder;
  final Value<DateTime?> luxOutsideAt;
  final Value<DateTime?> luxUnderAt;
  final Value<String?> luxSource;
  final Value<int?> densioSpots;
  final Value<bool> densioGrid25;
  final Value<double?> dieback;
  final Value<double?> rN;
  final Value<double?> rE;
  final Value<double?> rS;
  final Value<double?> rW;
  final Value<String?> photoPath;
  final Value<String?> note;
  final Value<bool> doubtful;
  final Value<String> observer;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const MeasurementsCompanion({
    this.id = const Value.absent(),
    this.puId = const Value.absent(),
    this.tagNo = const Value.absent(),
    this.speciesId = const Value.absent(),
    this.speciesOther = const Value.absent(),
    this.distanceM = const Value.absent(),
    this.azimuthDeg = const Value.absent(),
    this.status = const Value.absent(),
    this.deathCause = const Value.absent(),
    this.heightM = const Value.absent(),
    this.crownBaseM = const Value.absent(),
    this.heightMethod = const Value.absent(),
    this.diameterMode = const Value.absent(),
    this.measurePoint = const Value.absent(),
    this.measureHeightM = const Value.absent(),
    this.luxOutside = const Value.absent(),
    this.luxUnder = const Value.absent(),
    this.luxOutsideAt = const Value.absent(),
    this.luxUnderAt = const Value.absent(),
    this.luxSource = const Value.absent(),
    this.densioSpots = const Value.absent(),
    this.densioGrid25 = const Value.absent(),
    this.dieback = const Value.absent(),
    this.rN = const Value.absent(),
    this.rE = const Value.absent(),
    this.rS = const Value.absent(),
    this.rW = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.note = const Value.absent(),
    this.doubtful = const Value.absent(),
    this.observer = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MeasurementsCompanion.insert({
    required String id,
    required String puId,
    required String tagNo,
    this.speciesId = const Value.absent(),
    this.speciesOther = const Value.absent(),
    this.distanceM = const Value.absent(),
    this.azimuthDeg = const Value.absent(),
    required String status,
    this.deathCause = const Value.absent(),
    this.heightM = const Value.absent(),
    this.crownBaseM = const Value.absent(),
    this.heightMethod = const Value.absent(),
    required String diameterMode,
    this.measurePoint = const Value.absent(),
    this.measureHeightM = const Value.absent(),
    this.luxOutside = const Value.absent(),
    this.luxUnder = const Value.absent(),
    this.luxOutsideAt = const Value.absent(),
    this.luxUnderAt = const Value.absent(),
    this.luxSource = const Value.absent(),
    this.densioSpots = const Value.absent(),
    this.densioGrid25 = const Value.absent(),
    this.dieback = const Value.absent(),
    this.rN = const Value.absent(),
    this.rE = const Value.absent(),
    this.rS = const Value.absent(),
    this.rW = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.note = const Value.absent(),
    this.doubtful = const Value.absent(),
    required String observer,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       puId = Value(puId),
       tagNo = Value(tagNo),
       status = Value(status),
       diameterMode = Value(diameterMode),
       observer = Value(observer),
       updatedAt = Value(updatedAt);
  static Insertable<Measurement> custom({
    Expression<String>? id,
    Expression<String>? puId,
    Expression<String>? tagNo,
    Expression<String>? speciesId,
    Expression<String>? speciesOther,
    Expression<double>? distanceM,
    Expression<double>? azimuthDeg,
    Expression<String>? status,
    Expression<String>? deathCause,
    Expression<double>? heightM,
    Expression<double>? crownBaseM,
    Expression<String>? heightMethod,
    Expression<String>? diameterMode,
    Expression<String>? measurePoint,
    Expression<double>? measureHeightM,
    Expression<double>? luxOutside,
    Expression<double>? luxUnder,
    Expression<DateTime>? luxOutsideAt,
    Expression<DateTime>? luxUnderAt,
    Expression<String>? luxSource,
    Expression<int>? densioSpots,
    Expression<bool>? densioGrid25,
    Expression<double>? dieback,
    Expression<double>? rN,
    Expression<double>? rE,
    Expression<double>? rS,
    Expression<double>? rW,
    Expression<String>? photoPath,
    Expression<String>? note,
    Expression<bool>? doubtful,
    Expression<String>? observer,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (puId != null) 'pu_id': puId,
      if (tagNo != null) 'tag_no': tagNo,
      if (speciesId != null) 'species_id': speciesId,
      if (speciesOther != null) 'species_other': speciesOther,
      if (distanceM != null) 'distance_m': distanceM,
      if (azimuthDeg != null) 'azimuth_deg': azimuthDeg,
      if (status != null) 'status': status,
      if (deathCause != null) 'death_cause': deathCause,
      if (heightM != null) 'height_m': heightM,
      if (crownBaseM != null) 'crown_base_m': crownBaseM,
      if (heightMethod != null) 'height_method': heightMethod,
      if (diameterMode != null) 'diameter_mode': diameterMode,
      if (measurePoint != null) 'measure_point': measurePoint,
      if (measureHeightM != null) 'measure_height_m': measureHeightM,
      if (luxOutside != null) 'lux_outside': luxOutside,
      if (luxUnder != null) 'lux_under': luxUnder,
      if (luxOutsideAt != null) 'lux_outside_at': luxOutsideAt,
      if (luxUnderAt != null) 'lux_under_at': luxUnderAt,
      if (luxSource != null) 'lux_source': luxSource,
      if (densioSpots != null) 'densio_spots': densioSpots,
      if (densioGrid25 != null) 'densio_grid25': densioGrid25,
      if (dieback != null) 'dieback': dieback,
      if (rN != null) 'r_n': rN,
      if (rE != null) 'r_e': rE,
      if (rS != null) 'r_s': rS,
      if (rW != null) 'r_w': rW,
      if (photoPath != null) 'photo_path': photoPath,
      if (note != null) 'note': note,
      if (doubtful != null) 'doubtful': doubtful,
      if (observer != null) 'observer': observer,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MeasurementsCompanion copyWith({
    Value<String>? id,
    Value<String>? puId,
    Value<String>? tagNo,
    Value<String?>? speciesId,
    Value<String?>? speciesOther,
    Value<double?>? distanceM,
    Value<double?>? azimuthDeg,
    Value<String>? status,
    Value<String?>? deathCause,
    Value<double?>? heightM,
    Value<double?>? crownBaseM,
    Value<String?>? heightMethod,
    Value<String>? diameterMode,
    Value<String?>? measurePoint,
    Value<double?>? measureHeightM,
    Value<double?>? luxOutside,
    Value<double?>? luxUnder,
    Value<DateTime?>? luxOutsideAt,
    Value<DateTime?>? luxUnderAt,
    Value<String?>? luxSource,
    Value<int?>? densioSpots,
    Value<bool>? densioGrid25,
    Value<double?>? dieback,
    Value<double?>? rN,
    Value<double?>? rE,
    Value<double?>? rS,
    Value<double?>? rW,
    Value<String?>? photoPath,
    Value<String?>? note,
    Value<bool>? doubtful,
    Value<String>? observer,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return MeasurementsCompanion(
      id: id ?? this.id,
      puId: puId ?? this.puId,
      tagNo: tagNo ?? this.tagNo,
      speciesId: speciesId ?? this.speciesId,
      speciesOther: speciesOther ?? this.speciesOther,
      distanceM: distanceM ?? this.distanceM,
      azimuthDeg: azimuthDeg ?? this.azimuthDeg,
      status: status ?? this.status,
      deathCause: deathCause ?? this.deathCause,
      heightM: heightM ?? this.heightM,
      crownBaseM: crownBaseM ?? this.crownBaseM,
      heightMethod: heightMethod ?? this.heightMethod,
      diameterMode: diameterMode ?? this.diameterMode,
      measurePoint: measurePoint ?? this.measurePoint,
      measureHeightM: measureHeightM ?? this.measureHeightM,
      luxOutside: luxOutside ?? this.luxOutside,
      luxUnder: luxUnder ?? this.luxUnder,
      luxOutsideAt: luxOutsideAt ?? this.luxOutsideAt,
      luxUnderAt: luxUnderAt ?? this.luxUnderAt,
      luxSource: luxSource ?? this.luxSource,
      densioSpots: densioSpots ?? this.densioSpots,
      densioGrid25: densioGrid25 ?? this.densioGrid25,
      dieback: dieback ?? this.dieback,
      rN: rN ?? this.rN,
      rE: rE ?? this.rE,
      rS: rS ?? this.rS,
      rW: rW ?? this.rW,
      photoPath: photoPath ?? this.photoPath,
      note: note ?? this.note,
      doubtful: doubtful ?? this.doubtful,
      observer: observer ?? this.observer,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (puId.present) {
      map['pu_id'] = Variable<String>(puId.value);
    }
    if (tagNo.present) {
      map['tag_no'] = Variable<String>(tagNo.value);
    }
    if (speciesId.present) {
      map['species_id'] = Variable<String>(speciesId.value);
    }
    if (speciesOther.present) {
      map['species_other'] = Variable<String>(speciesOther.value);
    }
    if (distanceM.present) {
      map['distance_m'] = Variable<double>(distanceM.value);
    }
    if (azimuthDeg.present) {
      map['azimuth_deg'] = Variable<double>(azimuthDeg.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (deathCause.present) {
      map['death_cause'] = Variable<String>(deathCause.value);
    }
    if (heightM.present) {
      map['height_m'] = Variable<double>(heightM.value);
    }
    if (crownBaseM.present) {
      map['crown_base_m'] = Variable<double>(crownBaseM.value);
    }
    if (heightMethod.present) {
      map['height_method'] = Variable<String>(heightMethod.value);
    }
    if (diameterMode.present) {
      map['diameter_mode'] = Variable<String>(diameterMode.value);
    }
    if (measurePoint.present) {
      map['measure_point'] = Variable<String>(measurePoint.value);
    }
    if (measureHeightM.present) {
      map['measure_height_m'] = Variable<double>(measureHeightM.value);
    }
    if (luxOutside.present) {
      map['lux_outside'] = Variable<double>(luxOutside.value);
    }
    if (luxUnder.present) {
      map['lux_under'] = Variable<double>(luxUnder.value);
    }
    if (luxOutsideAt.present) {
      map['lux_outside_at'] = Variable<DateTime>(luxOutsideAt.value);
    }
    if (luxUnderAt.present) {
      map['lux_under_at'] = Variable<DateTime>(luxUnderAt.value);
    }
    if (luxSource.present) {
      map['lux_source'] = Variable<String>(luxSource.value);
    }
    if (densioSpots.present) {
      map['densio_spots'] = Variable<int>(densioSpots.value);
    }
    if (densioGrid25.present) {
      map['densio_grid25'] = Variable<bool>(densioGrid25.value);
    }
    if (dieback.present) {
      map['dieback'] = Variable<double>(dieback.value);
    }
    if (rN.present) {
      map['r_n'] = Variable<double>(rN.value);
    }
    if (rE.present) {
      map['r_e'] = Variable<double>(rE.value);
    }
    if (rS.present) {
      map['r_s'] = Variable<double>(rS.value);
    }
    if (rW.present) {
      map['r_w'] = Variable<double>(rW.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (doubtful.present) {
      map['doubtful'] = Variable<bool>(doubtful.value);
    }
    if (observer.present) {
      map['observer'] = Variable<String>(observer.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementsCompanion(')
          ..write('id: $id, ')
          ..write('puId: $puId, ')
          ..write('tagNo: $tagNo, ')
          ..write('speciesId: $speciesId, ')
          ..write('speciesOther: $speciesOther, ')
          ..write('distanceM: $distanceM, ')
          ..write('azimuthDeg: $azimuthDeg, ')
          ..write('status: $status, ')
          ..write('deathCause: $deathCause, ')
          ..write('heightM: $heightM, ')
          ..write('crownBaseM: $crownBaseM, ')
          ..write('heightMethod: $heightMethod, ')
          ..write('diameterMode: $diameterMode, ')
          ..write('measurePoint: $measurePoint, ')
          ..write('measureHeightM: $measureHeightM, ')
          ..write('luxOutside: $luxOutside, ')
          ..write('luxUnder: $luxUnder, ')
          ..write('luxOutsideAt: $luxOutsideAt, ')
          ..write('luxUnderAt: $luxUnderAt, ')
          ..write('luxSource: $luxSource, ')
          ..write('densioSpots: $densioSpots, ')
          ..write('densioGrid25: $densioGrid25, ')
          ..write('dieback: $dieback, ')
          ..write('rN: $rN, ')
          ..write('rE: $rE, ')
          ..write('rS: $rS, ')
          ..write('rW: $rW, ')
          ..write('photoPath: $photoPath, ')
          ..write('note: $note, ')
          ..write('doubtful: $doubtful, ')
          ..write('observer: $observer, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StemsTable extends Stems with TableInfo<$StemsTable, Stem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measurementIdMeta = const VerificationMeta(
    'measurementId',
  );
  @override
  late final GeneratedColumn<String> measurementId = GeneratedColumn<String>(
    'measurement_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idxMeta = const VerificationMeta('idx');
  @override
  late final GeneratedColumn<int> idx = GeneratedColumn<int>(
    'idx',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, measurementId, idx, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stems';
  @override
  VerificationContext validateIntegrity(
    Insertable<Stem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('measurement_id')) {
      context.handle(
        _measurementIdMeta,
        measurementId.isAcceptableOrUnknown(
          data['measurement_id']!,
          _measurementIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_measurementIdMeta);
    }
    if (data.containsKey('idx')) {
      context.handle(
        _idxMeta,
        idx.isAcceptableOrUnknown(data['idx']!, _idxMeta),
      );
    } else if (isInserting) {
      context.missing(_idxMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Stem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Stem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      measurementId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measurement_id'],
      )!,
      idx: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}idx'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $StemsTable createAlias(String alias) {
    return $StemsTable(attachedDatabase, alias);
  }
}

class Stem extends DataClass implements Insertable<Stem> {
  final String id;
  final String measurementId;
  final int idx;
  final double value;
  const Stem({
    required this.id,
    required this.measurementId,
    required this.idx,
    required this.value,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['measurement_id'] = Variable<String>(measurementId);
    map['idx'] = Variable<int>(idx);
    map['value'] = Variable<double>(value);
    return map;
  }

  StemsCompanion toCompanion(bool nullToAbsent) {
    return StemsCompanion(
      id: Value(id),
      measurementId: Value(measurementId),
      idx: Value(idx),
      value: Value(value),
    );
  }

  factory Stem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Stem(
      id: serializer.fromJson<String>(json['id']),
      measurementId: serializer.fromJson<String>(json['measurementId']),
      idx: serializer.fromJson<int>(json['idx']),
      value: serializer.fromJson<double>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'measurementId': serializer.toJson<String>(measurementId),
      'idx': serializer.toJson<int>(idx),
      'value': serializer.toJson<double>(value),
    };
  }

  Stem copyWith({String? id, String? measurementId, int? idx, double? value}) =>
      Stem(
        id: id ?? this.id,
        measurementId: measurementId ?? this.measurementId,
        idx: idx ?? this.idx,
        value: value ?? this.value,
      );
  Stem copyWithCompanion(StemsCompanion data) {
    return Stem(
      id: data.id.present ? data.id.value : this.id,
      measurementId: data.measurementId.present
          ? data.measurementId.value
          : this.measurementId,
      idx: data.idx.present ? data.idx.value : this.idx,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Stem(')
          ..write('id: $id, ')
          ..write('measurementId: $measurementId, ')
          ..write('idx: $idx, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, measurementId, idx, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Stem &&
          other.id == this.id &&
          other.measurementId == this.measurementId &&
          other.idx == this.idx &&
          other.value == this.value);
}

class StemsCompanion extends UpdateCompanion<Stem> {
  final Value<String> id;
  final Value<String> measurementId;
  final Value<int> idx;
  final Value<double> value;
  final Value<int> rowid;
  const StemsCompanion({
    this.id = const Value.absent(),
    this.measurementId = const Value.absent(),
    this.idx = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StemsCompanion.insert({
    required String id,
    required String measurementId,
    required int idx,
    required double value,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       measurementId = Value(measurementId),
       idx = Value(idx),
       value = Value(value);
  static Insertable<Stem> custom({
    Expression<String>? id,
    Expression<String>? measurementId,
    Expression<int>? idx,
    Expression<double>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (measurementId != null) 'measurement_id': measurementId,
      if (idx != null) 'idx': idx,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StemsCompanion copyWith({
    Value<String>? id,
    Value<String>? measurementId,
    Value<int>? idx,
    Value<double>? value,
    Value<int>? rowid,
  }) {
    return StemsCompanion(
      id: id ?? this.id,
      measurementId: measurementId ?? this.measurementId,
      idx: idx ?? this.idx,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (measurementId.present) {
      map['measurement_id'] = Variable<String>(measurementId.value);
    }
    if (idx.present) {
      map['idx'] = Variable<int>(idx.value);
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StemsCompanion(')
          ..write('id: $id, ')
          ..write('measurementId: $measurementId, ')
          ..write('idx: $idx, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DamagePointsTable extends DamagePoints
    with TableInfo<$DamagePointsTable, DamagePointRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DamagePointsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measurementIdMeta = const VerificationMeta(
    'measurementId',
  );
  @override
  late final GeneratedColumn<String> measurementId = GeneratedColumn<String>(
    'measurement_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idxMeta = const VerificationMeta('idx');
  @override
  late final GeneratedColumn<int> idx = GeneratedColumn<int>(
    'idx',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<int> location = GeneratedColumn<int>(
    'location',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeCodeMeta = const VerificationMeta(
    'typeCode',
  );
  @override
  late final GeneratedColumn<String> typeCode = GeneratedColumn<String>(
    'type_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _severityMeta = const VerificationMeta(
    'severity',
  );
  @override
  late final GeneratedColumn<double> severity = GeneratedColumn<double>(
    'severity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    measurementId,
    idx,
    location,
    typeCode,
    severity,
    note,
    photoPath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'damage_points';
  @override
  VerificationContext validateIntegrity(
    Insertable<DamagePointRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('measurement_id')) {
      context.handle(
        _measurementIdMeta,
        measurementId.isAcceptableOrUnknown(
          data['measurement_id']!,
          _measurementIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_measurementIdMeta);
    }
    if (data.containsKey('idx')) {
      context.handle(
        _idxMeta,
        idx.isAcceptableOrUnknown(data['idx']!, _idxMeta),
      );
    } else if (isInserting) {
      context.missing(_idxMeta);
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    } else if (isInserting) {
      context.missing(_locationMeta);
    }
    if (data.containsKey('type_code')) {
      context.handle(
        _typeCodeMeta,
        typeCode.isAcceptableOrUnknown(data['type_code']!, _typeCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeCodeMeta);
    }
    if (data.containsKey('severity')) {
      context.handle(
        _severityMeta,
        severity.isAcceptableOrUnknown(data['severity']!, _severityMeta),
      );
    } else if (isInserting) {
      context.missing(_severityMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DamagePointRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DamagePointRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      measurementId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measurement_id'],
      )!,
      idx: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}idx'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}location'],
      )!,
      typeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_code'],
      )!,
      severity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}severity'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
    );
  }

  @override
  $DamagePointsTable createAlias(String alias) {
    return $DamagePointsTable(attachedDatabase, alias);
  }
}

class DamagePointRow extends DataClass implements Insertable<DamagePointRow> {
  final String id;
  final String measurementId;
  final int idx;
  final int location;
  final String typeCode;
  final double severity;
  final String? note;
  final String? photoPath;
  const DamagePointRow({
    required this.id,
    required this.measurementId,
    required this.idx,
    required this.location,
    required this.typeCode,
    required this.severity,
    this.note,
    this.photoPath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['measurement_id'] = Variable<String>(measurementId);
    map['idx'] = Variable<int>(idx);
    map['location'] = Variable<int>(location);
    map['type_code'] = Variable<String>(typeCode);
    map['severity'] = Variable<double>(severity);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    return map;
  }

  DamagePointsCompanion toCompanion(bool nullToAbsent) {
    return DamagePointsCompanion(
      id: Value(id),
      measurementId: Value(measurementId),
      idx: Value(idx),
      location: Value(location),
      typeCode: Value(typeCode),
      severity: Value(severity),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
    );
  }

  factory DamagePointRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DamagePointRow(
      id: serializer.fromJson<String>(json['id']),
      measurementId: serializer.fromJson<String>(json['measurementId']),
      idx: serializer.fromJson<int>(json['idx']),
      location: serializer.fromJson<int>(json['location']),
      typeCode: serializer.fromJson<String>(json['typeCode']),
      severity: serializer.fromJson<double>(json['severity']),
      note: serializer.fromJson<String?>(json['note']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'measurementId': serializer.toJson<String>(measurementId),
      'idx': serializer.toJson<int>(idx),
      'location': serializer.toJson<int>(location),
      'typeCode': serializer.toJson<String>(typeCode),
      'severity': serializer.toJson<double>(severity),
      'note': serializer.toJson<String?>(note),
      'photoPath': serializer.toJson<String?>(photoPath),
    };
  }

  DamagePointRow copyWith({
    String? id,
    String? measurementId,
    int? idx,
    int? location,
    String? typeCode,
    double? severity,
    Value<String?> note = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
  }) => DamagePointRow(
    id: id ?? this.id,
    measurementId: measurementId ?? this.measurementId,
    idx: idx ?? this.idx,
    location: location ?? this.location,
    typeCode: typeCode ?? this.typeCode,
    severity: severity ?? this.severity,
    note: note.present ? note.value : this.note,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
  );
  DamagePointRow copyWithCompanion(DamagePointsCompanion data) {
    return DamagePointRow(
      id: data.id.present ? data.id.value : this.id,
      measurementId: data.measurementId.present
          ? data.measurementId.value
          : this.measurementId,
      idx: data.idx.present ? data.idx.value : this.idx,
      location: data.location.present ? data.location.value : this.location,
      typeCode: data.typeCode.present ? data.typeCode.value : this.typeCode,
      severity: data.severity.present ? data.severity.value : this.severity,
      note: data.note.present ? data.note.value : this.note,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DamagePointRow(')
          ..write('id: $id, ')
          ..write('measurementId: $measurementId, ')
          ..write('idx: $idx, ')
          ..write('location: $location, ')
          ..write('typeCode: $typeCode, ')
          ..write('severity: $severity, ')
          ..write('note: $note, ')
          ..write('photoPath: $photoPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    measurementId,
    idx,
    location,
    typeCode,
    severity,
    note,
    photoPath,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DamagePointRow &&
          other.id == this.id &&
          other.measurementId == this.measurementId &&
          other.idx == this.idx &&
          other.location == this.location &&
          other.typeCode == this.typeCode &&
          other.severity == this.severity &&
          other.note == this.note &&
          other.photoPath == this.photoPath);
}

class DamagePointsCompanion extends UpdateCompanion<DamagePointRow> {
  final Value<String> id;
  final Value<String> measurementId;
  final Value<int> idx;
  final Value<int> location;
  final Value<String> typeCode;
  final Value<double> severity;
  final Value<String?> note;
  final Value<String?> photoPath;
  final Value<int> rowid;
  const DamagePointsCompanion({
    this.id = const Value.absent(),
    this.measurementId = const Value.absent(),
    this.idx = const Value.absent(),
    this.location = const Value.absent(),
    this.typeCode = const Value.absent(),
    this.severity = const Value.absent(),
    this.note = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DamagePointsCompanion.insert({
    required String id,
    required String measurementId,
    required int idx,
    required int location,
    required String typeCode,
    required double severity,
    this.note = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       measurementId = Value(measurementId),
       idx = Value(idx),
       location = Value(location),
       typeCode = Value(typeCode),
       severity = Value(severity);
  static Insertable<DamagePointRow> custom({
    Expression<String>? id,
    Expression<String>? measurementId,
    Expression<int>? idx,
    Expression<int>? location,
    Expression<String>? typeCode,
    Expression<double>? severity,
    Expression<String>? note,
    Expression<String>? photoPath,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (measurementId != null) 'measurement_id': measurementId,
      if (idx != null) 'idx': idx,
      if (location != null) 'location': location,
      if (typeCode != null) 'type_code': typeCode,
      if (severity != null) 'severity': severity,
      if (note != null) 'note': note,
      if (photoPath != null) 'photo_path': photoPath,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DamagePointsCompanion copyWith({
    Value<String>? id,
    Value<String>? measurementId,
    Value<int>? idx,
    Value<int>? location,
    Value<String>? typeCode,
    Value<double>? severity,
    Value<String?>? note,
    Value<String?>? photoPath,
    Value<int>? rowid,
  }) {
    return DamagePointsCompanion(
      id: id ?? this.id,
      measurementId: measurementId ?? this.measurementId,
      idx: idx ?? this.idx,
      location: location ?? this.location,
      typeCode: typeCode ?? this.typeCode,
      severity: severity ?? this.severity,
      note: note ?? this.note,
      photoPath: photoPath ?? this.photoPath,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (measurementId.present) {
      map['measurement_id'] = Variable<String>(measurementId.value);
    }
    if (idx.present) {
      map['idx'] = Variable<int>(idx.value);
    }
    if (location.present) {
      map['location'] = Variable<int>(location.value);
    }
    if (typeCode.present) {
      map['type_code'] = Variable<String>(typeCode.value);
    }
    if (severity.present) {
      map['severity'] = Variable<double>(severity.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DamagePointsCompanion(')
          ..write('id: $id, ')
          ..write('measurementId: $measurementId, ')
          ..write('idx: $idx, ')
          ..write('location: $location, ')
          ..write('typeCode: $typeCode, ')
          ..write('severity: $severity, ')
          ..write('note: $note, ')
          ..write('photoPath: $photoPath, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BaselinesTable extends Baselines
    with TableInfo<$BaselinesTable, Baseline> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BaselinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plotCodeMeta = const VerificationMeta(
    'plotCode',
  );
  @override
  late final GeneratedColumn<String> plotCode = GeneratedColumn<String>(
    'plot_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodIdMeta = const VerificationMeta(
    'periodId',
  );
  @override
  late final GeneratedColumn<String> periodId = GeneratedColumn<String>(
    'period_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jsonMeta = const VerificationMeta('json');
  @override
  late final GeneratedColumn<String> json = GeneratedColumn<String>(
    'json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    projectId,
    plotCode,
    periodId,
    json,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'baselines';
  @override
  VerificationContext validateIntegrity(
    Insertable<Baseline> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('plot_code')) {
      context.handle(
        _plotCodeMeta,
        plotCode.isAcceptableOrUnknown(data['plot_code']!, _plotCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_plotCodeMeta);
    }
    if (data.containsKey('period_id')) {
      context.handle(
        _periodIdMeta,
        periodId.isAcceptableOrUnknown(data['period_id']!, _periodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_periodIdMeta);
    }
    if (data.containsKey('json')) {
      context.handle(
        _jsonMeta,
        json.isAcceptableOrUnknown(data['json']!, _jsonMeta),
      );
    } else if (isInserting) {
      context.missing(_jsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Baseline map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Baseline(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      plotCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plot_code'],
      )!,
      periodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period_id'],
      )!,
      json: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}json'],
      )!,
    );
  }

  @override
  $BaselinesTable createAlias(String alias) {
    return $BaselinesTable(attachedDatabase, alias);
  }
}

class Baseline extends DataClass implements Insertable<Baseline> {
  final String id;
  final String projectId;
  final String plotCode;
  final String periodId;
  final String json;
  const Baseline({
    required this.id,
    required this.projectId,
    required this.plotCode,
    required this.periodId,
    required this.json,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    map['plot_code'] = Variable<String>(plotCode);
    map['period_id'] = Variable<String>(periodId);
    map['json'] = Variable<String>(json);
    return map;
  }

  BaselinesCompanion toCompanion(bool nullToAbsent) {
    return BaselinesCompanion(
      id: Value(id),
      projectId: Value(projectId),
      plotCode: Value(plotCode),
      periodId: Value(periodId),
      json: Value(json),
    );
  }

  factory Baseline.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Baseline(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      plotCode: serializer.fromJson<String>(json['plotCode']),
      periodId: serializer.fromJson<String>(json['periodId']),
      json: serializer.fromJson<String>(json['json']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'plotCode': serializer.toJson<String>(plotCode),
      'periodId': serializer.toJson<String>(periodId),
      'json': serializer.toJson<String>(json),
    };
  }

  Baseline copyWith({
    String? id,
    String? projectId,
    String? plotCode,
    String? periodId,
    String? json,
  }) => Baseline(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    plotCode: plotCode ?? this.plotCode,
    periodId: periodId ?? this.periodId,
    json: json ?? this.json,
  );
  Baseline copyWithCompanion(BaselinesCompanion data) {
    return Baseline(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      plotCode: data.plotCode.present ? data.plotCode.value : this.plotCode,
      periodId: data.periodId.present ? data.periodId.value : this.periodId,
      json: data.json.present ? data.json.value : this.json,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Baseline(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('plotCode: $plotCode, ')
          ..write('periodId: $periodId, ')
          ..write('json: $json')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, projectId, plotCode, periodId, json);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Baseline &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.plotCode == this.plotCode &&
          other.periodId == this.periodId &&
          other.json == this.json);
}

class BaselinesCompanion extends UpdateCompanion<Baseline> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String> plotCode;
  final Value<String> periodId;
  final Value<String> json;
  final Value<int> rowid;
  const BaselinesCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.plotCode = const Value.absent(),
    this.periodId = const Value.absent(),
    this.json = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BaselinesCompanion.insert({
    required String id,
    required String projectId,
    required String plotCode,
    required String periodId,
    required String json,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       plotCode = Value(plotCode),
       periodId = Value(periodId),
       json = Value(json);
  static Insertable<Baseline> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? plotCode,
    Expression<String>? periodId,
    Expression<String>? json,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (plotCode != null) 'plot_code': plotCode,
      if (periodId != null) 'period_id': periodId,
      if (json != null) 'json': json,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BaselinesCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String>? plotCode,
    Value<String>? periodId,
    Value<String>? json,
    Value<int>? rowid,
  }) {
    return BaselinesCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      plotCode: plotCode ?? this.plotCode,
      periodId: periodId ?? this.periodId,
      json: json ?? this.json,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (plotCode.present) {
      map['plot_code'] = Variable<String>(plotCode.value);
    }
    if (periodId.present) {
      map['period_id'] = Variable<String>(periodId.value);
    }
    if (json.present) {
      map['json'] = Variable<String>(json.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BaselinesCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('plotCode: $plotCode, ')
          ..write('periodId: $periodId, ')
          ..write('json: $json, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChangeLogTable extends ChangeLog
    with TableInfo<$ChangeLogTable, ChangeLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChangeLogTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _observerMeta = const VerificationMeta(
    'observer',
  );
  @override
  late final GeneratedColumn<String> observer = GeneratedColumn<String>(
    'observer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetTableMeta = const VerificationMeta(
    'targetTable',
  );
  @override
  late final GeneratedColumn<String> targetTable = GeneratedColumn<String>(
    'target_table',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rowIdMeta = const VerificationMeta('rowId');
  @override
  late final GeneratedColumn<String> rowId = GeneratedColumn<String>(
    'row_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _columnNameMeta = const VerificationMeta(
    'columnName',
  );
  @override
  late final GeneratedColumn<String> columnName = GeneratedColumn<String>(
    'column_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _oldValueMeta = const VerificationMeta(
    'oldValue',
  );
  @override
  late final GeneratedColumn<String> oldValue = GeneratedColumn<String>(
    'old_value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _newValueMeta = const VerificationMeta(
    'newValue',
  );
  @override
  late final GeneratedColumn<String> newValue = GeneratedColumn<String>(
    'new_value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    at,
    observer,
    targetTable,
    rowId,
    columnName,
    oldValue,
    newValue,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'change_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChangeLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('observer')) {
      context.handle(
        _observerMeta,
        observer.isAcceptableOrUnknown(data['observer']!, _observerMeta),
      );
    } else if (isInserting) {
      context.missing(_observerMeta);
    }
    if (data.containsKey('target_table')) {
      context.handle(
        _targetTableMeta,
        targetTable.isAcceptableOrUnknown(
          data['target_table']!,
          _targetTableMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetTableMeta);
    }
    if (data.containsKey('row_id')) {
      context.handle(
        _rowIdMeta,
        rowId.isAcceptableOrUnknown(data['row_id']!, _rowIdMeta),
      );
    } else if (isInserting) {
      context.missing(_rowIdMeta);
    }
    if (data.containsKey('column_name')) {
      context.handle(
        _columnNameMeta,
        columnName.isAcceptableOrUnknown(data['column_name']!, _columnNameMeta),
      );
    } else if (isInserting) {
      context.missing(_columnNameMeta);
    }
    if (data.containsKey('old_value')) {
      context.handle(
        _oldValueMeta,
        oldValue.isAcceptableOrUnknown(data['old_value']!, _oldValueMeta),
      );
    }
    if (data.containsKey('new_value')) {
      context.handle(
        _newValueMeta,
        newValue.isAcceptableOrUnknown(data['new_value']!, _newValueMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChangeLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChangeLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      observer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observer'],
      )!,
      targetTable: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_table'],
      )!,
      rowId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}row_id'],
      )!,
      columnName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}column_name'],
      )!,
      oldValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}old_value'],
      ),
      newValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_value'],
      ),
    );
  }

  @override
  $ChangeLogTable createAlias(String alias) {
    return $ChangeLogTable(attachedDatabase, alias);
  }
}

class ChangeLogRow extends DataClass implements Insertable<ChangeLogRow> {
  final String id;
  final DateTime at;
  final String observer;
  final String targetTable;
  final String rowId;
  final String columnName;
  final String? oldValue;
  final String? newValue;
  const ChangeLogRow({
    required this.id,
    required this.at,
    required this.observer,
    required this.targetTable,
    required this.rowId,
    required this.columnName,
    this.oldValue,
    this.newValue,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['at'] = Variable<DateTime>(at);
    map['observer'] = Variable<String>(observer);
    map['target_table'] = Variable<String>(targetTable);
    map['row_id'] = Variable<String>(rowId);
    map['column_name'] = Variable<String>(columnName);
    if (!nullToAbsent || oldValue != null) {
      map['old_value'] = Variable<String>(oldValue);
    }
    if (!nullToAbsent || newValue != null) {
      map['new_value'] = Variable<String>(newValue);
    }
    return map;
  }

  ChangeLogCompanion toCompanion(bool nullToAbsent) {
    return ChangeLogCompanion(
      id: Value(id),
      at: Value(at),
      observer: Value(observer),
      targetTable: Value(targetTable),
      rowId: Value(rowId),
      columnName: Value(columnName),
      oldValue: oldValue == null && nullToAbsent
          ? const Value.absent()
          : Value(oldValue),
      newValue: newValue == null && nullToAbsent
          ? const Value.absent()
          : Value(newValue),
    );
  }

  factory ChangeLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChangeLogRow(
      id: serializer.fromJson<String>(json['id']),
      at: serializer.fromJson<DateTime>(json['at']),
      observer: serializer.fromJson<String>(json['observer']),
      targetTable: serializer.fromJson<String>(json['targetTable']),
      rowId: serializer.fromJson<String>(json['rowId']),
      columnName: serializer.fromJson<String>(json['columnName']),
      oldValue: serializer.fromJson<String?>(json['oldValue']),
      newValue: serializer.fromJson<String?>(json['newValue']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'at': serializer.toJson<DateTime>(at),
      'observer': serializer.toJson<String>(observer),
      'targetTable': serializer.toJson<String>(targetTable),
      'rowId': serializer.toJson<String>(rowId),
      'columnName': serializer.toJson<String>(columnName),
      'oldValue': serializer.toJson<String?>(oldValue),
      'newValue': serializer.toJson<String?>(newValue),
    };
  }

  ChangeLogRow copyWith({
    String? id,
    DateTime? at,
    String? observer,
    String? targetTable,
    String? rowId,
    String? columnName,
    Value<String?> oldValue = const Value.absent(),
    Value<String?> newValue = const Value.absent(),
  }) => ChangeLogRow(
    id: id ?? this.id,
    at: at ?? this.at,
    observer: observer ?? this.observer,
    targetTable: targetTable ?? this.targetTable,
    rowId: rowId ?? this.rowId,
    columnName: columnName ?? this.columnName,
    oldValue: oldValue.present ? oldValue.value : this.oldValue,
    newValue: newValue.present ? newValue.value : this.newValue,
  );
  ChangeLogRow copyWithCompanion(ChangeLogCompanion data) {
    return ChangeLogRow(
      id: data.id.present ? data.id.value : this.id,
      at: data.at.present ? data.at.value : this.at,
      observer: data.observer.present ? data.observer.value : this.observer,
      targetTable: data.targetTable.present
          ? data.targetTable.value
          : this.targetTable,
      rowId: data.rowId.present ? data.rowId.value : this.rowId,
      columnName: data.columnName.present
          ? data.columnName.value
          : this.columnName,
      oldValue: data.oldValue.present ? data.oldValue.value : this.oldValue,
      newValue: data.newValue.present ? data.newValue.value : this.newValue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChangeLogRow(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('observer: $observer, ')
          ..write('targetTable: $targetTable, ')
          ..write('rowId: $rowId, ')
          ..write('columnName: $columnName, ')
          ..write('oldValue: $oldValue, ')
          ..write('newValue: $newValue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    at,
    observer,
    targetTable,
    rowId,
    columnName,
    oldValue,
    newValue,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChangeLogRow &&
          other.id == this.id &&
          other.at == this.at &&
          other.observer == this.observer &&
          other.targetTable == this.targetTable &&
          other.rowId == this.rowId &&
          other.columnName == this.columnName &&
          other.oldValue == this.oldValue &&
          other.newValue == this.newValue);
}

class ChangeLogCompanion extends UpdateCompanion<ChangeLogRow> {
  final Value<String> id;
  final Value<DateTime> at;
  final Value<String> observer;
  final Value<String> targetTable;
  final Value<String> rowId;
  final Value<String> columnName;
  final Value<String?> oldValue;
  final Value<String?> newValue;
  final Value<int> rowid;
  const ChangeLogCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.observer = const Value.absent(),
    this.targetTable = const Value.absent(),
    this.rowId = const Value.absent(),
    this.columnName = const Value.absent(),
    this.oldValue = const Value.absent(),
    this.newValue = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChangeLogCompanion.insert({
    required String id,
    required DateTime at,
    required String observer,
    required String targetTable,
    required String rowId,
    required String columnName,
    this.oldValue = const Value.absent(),
    this.newValue = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       at = Value(at),
       observer = Value(observer),
       targetTable = Value(targetTable),
       rowId = Value(rowId),
       columnName = Value(columnName);
  static Insertable<ChangeLogRow> custom({
    Expression<String>? id,
    Expression<DateTime>? at,
    Expression<String>? observer,
    Expression<String>? targetTable,
    Expression<String>? rowId,
    Expression<String>? columnName,
    Expression<String>? oldValue,
    Expression<String>? newValue,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (observer != null) 'observer': observer,
      if (targetTable != null) 'target_table': targetTable,
      if (rowId != null) 'row_id': rowId,
      if (columnName != null) 'column_name': columnName,
      if (oldValue != null) 'old_value': oldValue,
      if (newValue != null) 'new_value': newValue,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChangeLogCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? at,
    Value<String>? observer,
    Value<String>? targetTable,
    Value<String>? rowId,
    Value<String>? columnName,
    Value<String?>? oldValue,
    Value<String?>? newValue,
    Value<int>? rowid,
  }) {
    return ChangeLogCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      observer: observer ?? this.observer,
      targetTable: targetTable ?? this.targetTable,
      rowId: rowId ?? this.rowId,
      columnName: columnName ?? this.columnName,
      oldValue: oldValue ?? this.oldValue,
      newValue: newValue ?? this.newValue,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (observer.present) {
      map['observer'] = Variable<String>(observer.value);
    }
    if (targetTable.present) {
      map['target_table'] = Variable<String>(targetTable.value);
    }
    if (rowId.present) {
      map['row_id'] = Variable<String>(rowId.value);
    }
    if (columnName.present) {
      map['column_name'] = Variable<String>(columnName.value);
    }
    if (oldValue.present) {
      map['old_value'] = Variable<String>(oldValue.value);
    }
    if (newValue.present) {
      map['new_value'] = Variable<String>(newValue.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChangeLogCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('observer: $observer, ')
          ..write('targetTable: $targetTable, ')
          ..write('rowId: $rowId, ')
          ..write('columnName: $columnName, ')
          ..write('oldValue: $oldValue, ')
          ..write('newValue: $newValue, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDb extends GeneratedDatabase {
  _$AppDb(QueryExecutor e) : super(e);
  $AppDbManager get managers => $AppDbManager(this);
  late final $ProjectsTable projects = $ProjectsTable(this);
  late final $SpeciesTable species = $SpeciesTable(this);
  late final $DamageTypesTable damageTypes = $DamageTypesTable(this);
  late final $PeriodsTable periods = $PeriodsTable(this);
  late final $PlotsTable plots = $PlotsTable(this);
  late final $PusTable pus = $PusTable(this);
  late final $WeatherLogsTable weatherLogs = $WeatherLogsTable(this);
  late final $MeasurementsTable measurements = $MeasurementsTable(this);
  late final $StemsTable stems = $StemsTable(this);
  late final $DamagePointsTable damagePoints = $DamagePointsTable(this);
  late final $BaselinesTable baselines = $BaselinesTable(this);
  late final $ChangeLogTable changeLog = $ChangeLogTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    projects,
    species,
    damageTypes,
    periods,
    plots,
    pus,
    weatherLogs,
    measurements,
    stems,
    damagePoints,
    baselines,
    changeLog,
  ];
}

typedef $$ProjectsTableCreateCompanionBuilder = ProjectsCompanion Function({
  required String id,
  required String name,
  Value<String?> institution,
  Value<String?> logoPath,
  required String settingsJson,
  Value<bool> locked,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$ProjectsTableUpdateCompanionBuilder = ProjectsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> institution,
  Value<String?> logoPath,
  Value<String> settingsJson,
  Value<bool> locked,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$ProjectsTableFilterComposer extends Composer<_$AppDb, $ProjectsTable> {
  $$ProjectsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get institution => $composableBuilder(
    column: $table.institution,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoPath => $composableBuilder(
    column: $table.logoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get settingsJson => $composableBuilder(
    column: $table.settingsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get locked => $composableBuilder(
    column: $table.locked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProjectsTableOrderingComposer
    extends Composer<_$AppDb, $ProjectsTable> {
  $$ProjectsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get institution => $composableBuilder(
    column: $table.institution,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoPath => $composableBuilder(
    column: $table.logoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get settingsJson => $composableBuilder(
    column: $table.settingsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get locked => $composableBuilder(
    column: $table.locked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProjectsTableAnnotationComposer
    extends Composer<_$AppDb, $ProjectsTable> {
  $$ProjectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get institution => $composableBuilder(
    column: $table.institution,
    builder: (column) => column,
  );

  GeneratedColumn<String> get logoPath =>
      $composableBuilder(column: $table.logoPath, builder: (column) => column);

  GeneratedColumn<String> get settingsJson => $composableBuilder(
    column: $table.settingsJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get locked =>
      $composableBuilder(column: $table.locked, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ProjectsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $ProjectsTable,
          Project,
          $$ProjectsTableFilterComposer,
          $$ProjectsTableOrderingComposer,
          $$ProjectsTableAnnotationComposer,
          $$ProjectsTableCreateCompanionBuilder,
          $$ProjectsTableUpdateCompanionBuilder,
          (Project, BaseReferences<_$AppDb, $ProjectsTable, Project>),
          Project,
          PrefetchHooks Function()
        > {
  $$ProjectsTableTableManager(_$AppDb db, $ProjectsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> institution = const Value.absent(),
                Value<String?> logoPath = const Value.absent(),
                Value<String> settingsJson = const Value.absent(),
                Value<bool> locked = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectsCompanion(
                id: id,
                name: name,
                institution: institution,
                logoPath: logoPath,
                settingsJson: settingsJson,
                locked: locked,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> institution = const Value.absent(),
                Value<String?> logoPath = const Value.absent(),
                required String settingsJson,
                Value<bool> locked = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ProjectsCompanion.insert(
                id: id,
                name: name,
                institution: institution,
                logoPath: logoPath,
                settingsJson: settingsJson,
                locked: locked,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectsTable, Project>(table),
                  BaseReferences<_$AppDb, $ProjectsTable, Project>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProjectsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $ProjectsTable,
      Project,
      $$ProjectsTableFilterComposer,
      $$ProjectsTableOrderingComposer,
      $$ProjectsTableAnnotationComposer,
      $$ProjectsTableCreateCompanionBuilder,
      $$ProjectsTableUpdateCompanionBuilder,
      (Project, BaseReferences<_$AppDb, $ProjectsTable, Project>),
      Project,
      PrefetchHooks Function()
    >;
typedef $$SpeciesTableCreateCompanionBuilder = SpeciesCompanion Function({
  required String id,
  required String projectId,
  required String name,
  Value<bool> active,
  Value<int> rowid,
});
typedef $$SpeciesTableUpdateCompanionBuilder = SpeciesCompanion Function({
  Value<String> id,
  Value<String> projectId,
  Value<String> name,
  Value<bool> active,
  Value<int> rowid,
});

class $$SpeciesTableFilterComposer extends Composer<_$AppDb, $SpeciesTable> {
  $$SpeciesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectId => $composableBuilder(
    column: $table.projectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SpeciesTableOrderingComposer extends Composer<_$AppDb, $SpeciesTable> {
  $$SpeciesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectId => $composableBuilder(
    column: $table.projectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SpeciesTableAnnotationComposer
    extends Composer<_$AppDb, $SpeciesTable> {
  $$SpeciesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get projectId =>
      $composableBuilder(column: $table.projectId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);
}

class $$SpeciesTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $SpeciesTable,
          SpeciesRow,
          $$SpeciesTableFilterComposer,
          $$SpeciesTableOrderingComposer,
          $$SpeciesTableAnnotationComposer,
          $$SpeciesTableCreateCompanionBuilder,
          $$SpeciesTableUpdateCompanionBuilder,
          (SpeciesRow, BaseReferences<_$AppDb, $SpeciesTable, SpeciesRow>),
          SpeciesRow,
          PrefetchHooks Function()
        > {
  $$SpeciesTableTableManager(_$AppDb db, $SpeciesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpeciesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpeciesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpeciesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SpeciesCompanion(
                id: id,
                projectId: projectId,
                name: name,
                active: active,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                required String name,
                Value<bool> active = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SpeciesCompanion.insert(
                id: id,
                projectId: projectId,
                name: name,
                active: active,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SpeciesTable, SpeciesRow>(table),
                  BaseReferences<_$AppDb, $SpeciesTable, SpeciesRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SpeciesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $SpeciesTable,
      SpeciesRow,
      $$SpeciesTableFilterComposer,
      $$SpeciesTableOrderingComposer,
      $$SpeciesTableAnnotationComposer,
      $$SpeciesTableCreateCompanionBuilder,
      $$SpeciesTableUpdateCompanionBuilder,
      (SpeciesRow, BaseReferences<_$AppDb, $SpeciesTable, SpeciesRow>),
      SpeciesRow,
      PrefetchHooks Function()
    >;
typedef $$DamageTypesTableCreateCompanionBuilder =
    DamageTypesCompanion Function({
      required String id,
      required String projectId,
      required String code,
      required String name,
      Value<double?> threshold,
      required String basis,
      required double weight,
      required bool requiresNote,
      Value<bool> active,
      Value<int> rowid,
    });
typedef $$DamageTypesTableUpdateCompanionBuilder =
    DamageTypesCompanion Function({
      Value<String> id,
      Value<String> projectId,
      Value<String> code,
      Value<String> name,
      Value<double?> threshold,
      Value<String> basis,
      Value<double> weight,
      Value<bool> requiresNote,
      Value<bool> active,
      Value<int> rowid,
    });

class $$DamageTypesTableFilterComposer
    extends Composer<_$AppDb, $DamageTypesTable> {
  $$DamageTypesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectId => $composableBuilder(
    column: $table.projectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get threshold => $composableBuilder(
    column: $table.threshold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get basis => $composableBuilder(
    column: $table.basis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get requiresNote => $composableBuilder(
    column: $table.requiresNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DamageTypesTableOrderingComposer
    extends Composer<_$AppDb, $DamageTypesTable> {
  $$DamageTypesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectId => $composableBuilder(
    column: $table.projectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get threshold => $composableBuilder(
    column: $table.threshold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get basis => $composableBuilder(
    column: $table.basis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get requiresNote => $composableBuilder(
    column: $table.requiresNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DamageTypesTableAnnotationComposer
    extends Composer<_$AppDb, $DamageTypesTable> {
  $$DamageTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get projectId =>
      $composableBuilder(column: $table.projectId, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get threshold =>
      $composableBuilder(column: $table.threshold, builder: (column) => column);

  GeneratedColumn<String> get basis =>
      $composableBuilder(column: $table.basis, builder: (column) => column);

  GeneratedColumn<double> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  GeneratedColumn<bool> get requiresNote => $composableBuilder(
    column: $table.requiresNote,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);
}

class $$DamageTypesTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $DamageTypesTable,
          DamageTypeRow,
          $$DamageTypesTableFilterComposer,
          $$DamageTypesTableOrderingComposer,
          $$DamageTypesTableAnnotationComposer,
          $$DamageTypesTableCreateCompanionBuilder,
          $$DamageTypesTableUpdateCompanionBuilder,
          (
            DamageTypeRow,
            BaseReferences<_$AppDb, $DamageTypesTable, DamageTypeRow>,
          ),
          DamageTypeRow,
          PrefetchHooks Function()
        > {
  $$DamageTypesTableTableManager(_$AppDb db, $DamageTypesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DamageTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DamageTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DamageTypesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double?> threshold = const Value.absent(),
                Value<String> basis = const Value.absent(),
                Value<double> weight = const Value.absent(),
                Value<bool> requiresNote = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DamageTypesCompanion(
                id: id,
                projectId: projectId,
                code: code,
                name: name,
                threshold: threshold,
                basis: basis,
                weight: weight,
                requiresNote: requiresNote,
                active: active,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                required String code,
                required String name,
                Value<double?> threshold = const Value.absent(),
                required String basis,
                required double weight,
                required bool requiresNote,
                Value<bool> active = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DamageTypesCompanion.insert(
                id: id,
                projectId: projectId,
                code: code,
                name: name,
                threshold: threshold,
                basis: basis,
                weight: weight,
                requiresNote: requiresNote,
                active: active,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DamageTypesTable, DamageTypeRow>(table),
                  BaseReferences<_$AppDb, $DamageTypesTable, DamageTypeRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DamageTypesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $DamageTypesTable,
      DamageTypeRow,
      $$DamageTypesTableFilterComposer,
      $$DamageTypesTableOrderingComposer,
      $$DamageTypesTableAnnotationComposer,
      $$DamageTypesTableCreateCompanionBuilder,
      $$DamageTypesTableUpdateCompanionBuilder,
      (
        DamageTypeRow,
        BaseReferences<_$AppDb, $DamageTypesTable, DamageTypeRow>,
      ),
      DamageTypeRow,
      PrefetchHooks Function()
    >;
typedef $$PeriodsTableCreateCompanionBuilder = PeriodsCompanion Function({
  required String id,
  required String projectId,
  required String name,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$PeriodsTableUpdateCompanionBuilder = PeriodsCompanion Function({
  Value<String> id,
  Value<String> projectId,
  Value<String> name,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$PeriodsTableFilterComposer extends Composer<_$AppDb, $PeriodsTable> {
  $$PeriodsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectId => $composableBuilder(
    column: $table.projectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PeriodsTableOrderingComposer extends Composer<_$AppDb, $PeriodsTable> {
  $$PeriodsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectId => $composableBuilder(
    column: $table.projectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PeriodsTableAnnotationComposer
    extends Composer<_$AppDb, $PeriodsTable> {
  $$PeriodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get projectId =>
      $composableBuilder(column: $table.projectId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$PeriodsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $PeriodsTable,
          Period,
          $$PeriodsTableFilterComposer,
          $$PeriodsTableOrderingComposer,
          $$PeriodsTableAnnotationComposer,
          $$PeriodsTableCreateCompanionBuilder,
          $$PeriodsTableUpdateCompanionBuilder,
          (Period, BaseReferences<_$AppDb, $PeriodsTable, Period>),
          Period,
          PrefetchHooks Function()
        > {
  $$PeriodsTableTableManager(_$AppDb db, $PeriodsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PeriodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PeriodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PeriodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PeriodsCompanion(
                id: id,
                projectId: projectId,
                name: name,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                required String name,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => PeriodsCompanion.insert(
                id: id,
                projectId: projectId,
                name: name,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PeriodsTable, Period>(table),
                  BaseReferences<_$AppDb, $PeriodsTable, Period>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PeriodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $PeriodsTable,
      Period,
      $$PeriodsTableFilterComposer,
      $$PeriodsTableOrderingComposer,
      $$PeriodsTableAnnotationComposer,
      $$PeriodsTableCreateCompanionBuilder,
      $$PeriodsTableUpdateCompanionBuilder,
      (Period, BaseReferences<_$AppDb, $PeriodsTable, Period>),
      Period,
      PrefetchHooks Function()
    >;
typedef $$PlotsTableCreateCompanionBuilder = PlotsCompanion Function({
  required String id,
  required String periodId,
  required String code,
  Value<int?> plantingYear,
  Value<String?> dominantSpecies,
  Value<double?> areaHa,
  Value<double?> refLat,
  Value<double?> refLon,
  Value<double?> slopeDeg,
  Value<String?> note,
  Value<String?> boundaryJson,
  Value<double?> gridA,
  Value<double?> gridB,
  Value<double?> gridAzimuth,
  Value<int> rowid,
});
typedef $$PlotsTableUpdateCompanionBuilder = PlotsCompanion Function({
  Value<String> id,
  Value<String> periodId,
  Value<String> code,
  Value<int?> plantingYear,
  Value<String?> dominantSpecies,
  Value<double?> areaHa,
  Value<double?> refLat,
  Value<double?> refLon,
  Value<double?> slopeDeg,
  Value<String?> note,
  Value<String?> boundaryJson,
  Value<double?> gridA,
  Value<double?> gridB,
  Value<double?> gridAzimuth,
  Value<int> rowid,
});

class $$PlotsTableFilterComposer extends Composer<_$AppDb, $PlotsTable> {
  $$PlotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get periodId => $composableBuilder(
    column: $table.periodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get plantingYear => $composableBuilder(
    column: $table.plantingYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dominantSpecies => $composableBuilder(
    column: $table.dominantSpecies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get areaHa => $composableBuilder(
    column: $table.areaHa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get refLat => $composableBuilder(
    column: $table.refLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get refLon => $composableBuilder(
    column: $table.refLon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get slopeDeg => $composableBuilder(
    column: $table.slopeDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get boundaryJson => $composableBuilder(
    column: $table.boundaryJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gridA => $composableBuilder(
    column: $table.gridA,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gridB => $composableBuilder(
    column: $table.gridB,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gridAzimuth => $composableBuilder(
    column: $table.gridAzimuth,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlotsTableOrderingComposer extends Composer<_$AppDb, $PlotsTable> {
  $$PlotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get periodId => $composableBuilder(
    column: $table.periodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plantingYear => $composableBuilder(
    column: $table.plantingYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dominantSpecies => $composableBuilder(
    column: $table.dominantSpecies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get areaHa => $composableBuilder(
    column: $table.areaHa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get refLat => $composableBuilder(
    column: $table.refLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get refLon => $composableBuilder(
    column: $table.refLon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get slopeDeg => $composableBuilder(
    column: $table.slopeDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get boundaryJson => $composableBuilder(
    column: $table.boundaryJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gridA => $composableBuilder(
    column: $table.gridA,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gridB => $composableBuilder(
    column: $table.gridB,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gridAzimuth => $composableBuilder(
    column: $table.gridAzimuth,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlotsTableAnnotationComposer extends Composer<_$AppDb, $PlotsTable> {
  $$PlotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get periodId =>
      $composableBuilder(column: $table.periodId, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<int> get plantingYear => $composableBuilder(
    column: $table.plantingYear,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dominantSpecies => $composableBuilder(
    column: $table.dominantSpecies,
    builder: (column) => column,
  );

  GeneratedColumn<double> get areaHa =>
      $composableBuilder(column: $table.areaHa, builder: (column) => column);

  GeneratedColumn<double> get refLat =>
      $composableBuilder(column: $table.refLat, builder: (column) => column);

  GeneratedColumn<double> get refLon =>
      $composableBuilder(column: $table.refLon, builder: (column) => column);

  GeneratedColumn<double> get slopeDeg =>
      $composableBuilder(column: $table.slopeDeg, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get boundaryJson => $composableBuilder(
    column: $table.boundaryJson,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gridA =>
      $composableBuilder(column: $table.gridA, builder: (column) => column);

  GeneratedColumn<double> get gridB =>
      $composableBuilder(column: $table.gridB, builder: (column) => column);

  GeneratedColumn<double> get gridAzimuth => $composableBuilder(
    column: $table.gridAzimuth,
    builder: (column) => column,
  );
}

class $$PlotsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $PlotsTable,
          Plot,
          $$PlotsTableFilterComposer,
          $$PlotsTableOrderingComposer,
          $$PlotsTableAnnotationComposer,
          $$PlotsTableCreateCompanionBuilder,
          $$PlotsTableUpdateCompanionBuilder,
          (Plot, BaseReferences<_$AppDb, $PlotsTable, Plot>),
          Plot,
          PrefetchHooks Function()
        > {
  $$PlotsTableTableManager(_$AppDb db, $PlotsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> periodId = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<int?> plantingYear = const Value.absent(),
                Value<String?> dominantSpecies = const Value.absent(),
                Value<double?> areaHa = const Value.absent(),
                Value<double?> refLat = const Value.absent(),
                Value<double?> refLon = const Value.absent(),
                Value<double?> slopeDeg = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String?> boundaryJson = const Value.absent(),
                Value<double?> gridA = const Value.absent(),
                Value<double?> gridB = const Value.absent(),
                Value<double?> gridAzimuth = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlotsCompanion(
                id: id,
                periodId: periodId,
                code: code,
                plantingYear: plantingYear,
                dominantSpecies: dominantSpecies,
                areaHa: areaHa,
                refLat: refLat,
                refLon: refLon,
                slopeDeg: slopeDeg,
                note: note,
                boundaryJson: boundaryJson,
                gridA: gridA,
                gridB: gridB,
                gridAzimuth: gridAzimuth,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String periodId,
                required String code,
                Value<int?> plantingYear = const Value.absent(),
                Value<String?> dominantSpecies = const Value.absent(),
                Value<double?> areaHa = const Value.absent(),
                Value<double?> refLat = const Value.absent(),
                Value<double?> refLon = const Value.absent(),
                Value<double?> slopeDeg = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String?> boundaryJson = const Value.absent(),
                Value<double?> gridA = const Value.absent(),
                Value<double?> gridB = const Value.absent(),
                Value<double?> gridAzimuth = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlotsCompanion.insert(
                id: id,
                periodId: periodId,
                code: code,
                plantingYear: plantingYear,
                dominantSpecies: dominantSpecies,
                areaHa: areaHa,
                refLat: refLat,
                refLon: refLon,
                slopeDeg: slopeDeg,
                note: note,
                boundaryJson: boundaryJson,
                gridA: gridA,
                gridB: gridB,
                gridAzimuth: gridAzimuth,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlotsTable, Plot>(table),
                  BaseReferences<_$AppDb, $PlotsTable, Plot>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $PlotsTable,
      Plot,
      $$PlotsTableFilterComposer,
      $$PlotsTableOrderingComposer,
      $$PlotsTableAnnotationComposer,
      $$PlotsTableCreateCompanionBuilder,
      $$PlotsTableUpdateCompanionBuilder,
      (Plot, BaseReferences<_$AppDb, $PlotsTable, Plot>),
      Plot,
      PrefetchHooks Function()
    >;
typedef $$PusTableCreateCompanionBuilder = PusCompanion Function({
  required String id,
  required String plotId,
  required String code,
  Value<double?> lat,
  Value<double?> lon,
  Value<double?> accuracyM,
  Value<double?> slopeDeg,
  required DateTime startedAt,
  required String observer,
  Value<bool> finished,
  Value<bool> planned,
  Value<String?> skipReason,
  Value<int> rowid,
});
typedef $$PusTableUpdateCompanionBuilder = PusCompanion Function({
  Value<String> id,
  Value<String> plotId,
  Value<String> code,
  Value<double?> lat,
  Value<double?> lon,
  Value<double?> accuracyM,
  Value<double?> slopeDeg,
  Value<DateTime> startedAt,
  Value<String> observer,
  Value<bool> finished,
  Value<bool> planned,
  Value<String?> skipReason,
  Value<int> rowid,
});

class $$PusTableFilterComposer extends Composer<_$AppDb, $PusTable> {
  $$PusTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plotId => $composableBuilder(
    column: $table.plotId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lon => $composableBuilder(
    column: $table.lon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracyM => $composableBuilder(
    column: $table.accuracyM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get slopeDeg => $composableBuilder(
    column: $table.slopeDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observer => $composableBuilder(
    column: $table.observer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get finished => $composableBuilder(
    column: $table.finished,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get planned => $composableBuilder(
    column: $table.planned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skipReason => $composableBuilder(
    column: $table.skipReason,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PusTableOrderingComposer extends Composer<_$AppDb, $PusTable> {
  $$PusTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plotId => $composableBuilder(
    column: $table.plotId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lon => $composableBuilder(
    column: $table.lon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracyM => $composableBuilder(
    column: $table.accuracyM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get slopeDeg => $composableBuilder(
    column: $table.slopeDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observer => $composableBuilder(
    column: $table.observer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get finished => $composableBuilder(
    column: $table.finished,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get planned => $composableBuilder(
    column: $table.planned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skipReason => $composableBuilder(
    column: $table.skipReason,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PusTableAnnotationComposer extends Composer<_$AppDb, $PusTable> {
  $$PusTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get plotId =>
      $composableBuilder(column: $table.plotId, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lon =>
      $composableBuilder(column: $table.lon, builder: (column) => column);

  GeneratedColumn<double> get accuracyM =>
      $composableBuilder(column: $table.accuracyM, builder: (column) => column);

  GeneratedColumn<double> get slopeDeg =>
      $composableBuilder(column: $table.slopeDeg, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<String> get observer =>
      $composableBuilder(column: $table.observer, builder: (column) => column);

  GeneratedColumn<bool> get finished =>
      $composableBuilder(column: $table.finished, builder: (column) => column);

  GeneratedColumn<bool> get planned =>
      $composableBuilder(column: $table.planned, builder: (column) => column);

  GeneratedColumn<String> get skipReason => $composableBuilder(
    column: $table.skipReason,
    builder: (column) => column,
  );
}

class $$PusTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $PusTable,
          Pu,
          $$PusTableFilterComposer,
          $$PusTableOrderingComposer,
          $$PusTableAnnotationComposer,
          $$PusTableCreateCompanionBuilder,
          $$PusTableUpdateCompanionBuilder,
          (Pu, BaseReferences<_$AppDb, $PusTable, Pu>),
          Pu,
          PrefetchHooks Function()
        > {
  $$PusTableTableManager(_$AppDb db, $PusTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PusTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PusTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PusTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> plotId = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<double?> lat = const Value.absent(),
                Value<double?> lon = const Value.absent(),
                Value<double?> accuracyM = const Value.absent(),
                Value<double?> slopeDeg = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<String> observer = const Value.absent(),
                Value<bool> finished = const Value.absent(),
                Value<bool> planned = const Value.absent(),
                Value<String?> skipReason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PusCompanion(
                id: id,
                plotId: plotId,
                code: code,
                lat: lat,
                lon: lon,
                accuracyM: accuracyM,
                slopeDeg: slopeDeg,
                startedAt: startedAt,
                observer: observer,
                finished: finished,
                planned: planned,
                skipReason: skipReason,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String plotId,
                required String code,
                Value<double?> lat = const Value.absent(),
                Value<double?> lon = const Value.absent(),
                Value<double?> accuracyM = const Value.absent(),
                Value<double?> slopeDeg = const Value.absent(),
                required DateTime startedAt,
                required String observer,
                Value<bool> finished = const Value.absent(),
                Value<bool> planned = const Value.absent(),
                Value<String?> skipReason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PusCompanion.insert(
                id: id,
                plotId: plotId,
                code: code,
                lat: lat,
                lon: lon,
                accuracyM: accuracyM,
                slopeDeg: slopeDeg,
                startedAt: startedAt,
                observer: observer,
                finished: finished,
                planned: planned,
                skipReason: skipReason,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PusTable, Pu>(table),
                  BaseReferences<_$AppDb, $PusTable, Pu>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PusTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $PusTable,
      Pu,
      $$PusTableFilterComposer,
      $$PusTableOrderingComposer,
      $$PusTableAnnotationComposer,
      $$PusTableCreateCompanionBuilder,
      $$PusTableUpdateCompanionBuilder,
      (Pu, BaseReferences<_$AppDb, $PusTable, Pu>),
      Pu,
      PrefetchHooks Function()
    >;
typedef $$WeatherLogsTableCreateCompanionBuilder =
    WeatherLogsCompanion Function({
      required String id,
      required String puId,
      required DateTime at,
      required String condition,
      Value<int> rowid,
    });
typedef $$WeatherLogsTableUpdateCompanionBuilder =
    WeatherLogsCompanion Function({
      Value<String> id,
      Value<String> puId,
      Value<DateTime> at,
      Value<String> condition,
      Value<int> rowid,
    });

class $$WeatherLogsTableFilterComposer
    extends Composer<_$AppDb, $WeatherLogsTable> {
  $$WeatherLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get puId => $composableBuilder(
    column: $table.puId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WeatherLogsTableOrderingComposer
    extends Composer<_$AppDb, $WeatherLogsTable> {
  $$WeatherLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get puId => $composableBuilder(
    column: $table.puId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WeatherLogsTableAnnotationComposer
    extends Composer<_$AppDb, $WeatherLogsTable> {
  $$WeatherLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get puId =>
      $composableBuilder(column: $table.puId, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);
}

class $$WeatherLogsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $WeatherLogsTable,
          WeatherLog,
          $$WeatherLogsTableFilterComposer,
          $$WeatherLogsTableOrderingComposer,
          $$WeatherLogsTableAnnotationComposer,
          $$WeatherLogsTableCreateCompanionBuilder,
          $$WeatherLogsTableUpdateCompanionBuilder,
          (WeatherLog, BaseReferences<_$AppDb, $WeatherLogsTable, WeatherLog>),
          WeatherLog,
          PrefetchHooks Function()
        > {
  $$WeatherLogsTableTableManager(_$AppDb db, $WeatherLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeatherLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeatherLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeatherLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> puId = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> condition = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WeatherLogsCompanion(
                id: id,
                puId: puId,
                at: at,
                condition: condition,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String puId,
                required DateTime at,
                required String condition,
                Value<int> rowid = const Value.absent(),
              }) => WeatherLogsCompanion.insert(
                id: id,
                puId: puId,
                at: at,
                condition: condition,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WeatherLogsTable, WeatherLog>(table),
                  BaseReferences<_$AppDb, $WeatherLogsTable, WeatherLog>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WeatherLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $WeatherLogsTable,
      WeatherLog,
      $$WeatherLogsTableFilterComposer,
      $$WeatherLogsTableOrderingComposer,
      $$WeatherLogsTableAnnotationComposer,
      $$WeatherLogsTableCreateCompanionBuilder,
      $$WeatherLogsTableUpdateCompanionBuilder,
      (WeatherLog, BaseReferences<_$AppDb, $WeatherLogsTable, WeatherLog>),
      WeatherLog,
      PrefetchHooks Function()
    >;
typedef $$MeasurementsTableCreateCompanionBuilder =
    MeasurementsCompanion Function({
      required String id,
      required String puId,
      required String tagNo,
      Value<String?> speciesId,
      Value<String?> speciesOther,
      Value<double?> distanceM,
      Value<double?> azimuthDeg,
      required String status,
      Value<String?> deathCause,
      Value<double?> heightM,
      Value<double?> crownBaseM,
      Value<String?> heightMethod,
      required String diameterMode,
      Value<String?> measurePoint,
      Value<double?> measureHeightM,
      Value<double?> luxOutside,
      Value<double?> luxUnder,
      Value<DateTime?> luxOutsideAt,
      Value<DateTime?> luxUnderAt,
      Value<String?> luxSource,
      Value<int?> densioSpots,
      Value<bool> densioGrid25,
      Value<double?> dieback,
      Value<double?> rN,
      Value<double?> rE,
      Value<double?> rS,
      Value<double?> rW,
      Value<String?> photoPath,
      Value<String?> note,
      Value<bool> doubtful,
      required String observer,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$MeasurementsTableUpdateCompanionBuilder =
    MeasurementsCompanion Function({
      Value<String> id,
      Value<String> puId,
      Value<String> tagNo,
      Value<String?> speciesId,
      Value<String?> speciesOther,
      Value<double?> distanceM,
      Value<double?> azimuthDeg,
      Value<String> status,
      Value<String?> deathCause,
      Value<double?> heightM,
      Value<double?> crownBaseM,
      Value<String?> heightMethod,
      Value<String> diameterMode,
      Value<String?> measurePoint,
      Value<double?> measureHeightM,
      Value<double?> luxOutside,
      Value<double?> luxUnder,
      Value<DateTime?> luxOutsideAt,
      Value<DateTime?> luxUnderAt,
      Value<String?> luxSource,
      Value<int?> densioSpots,
      Value<bool> densioGrid25,
      Value<double?> dieback,
      Value<double?> rN,
      Value<double?> rE,
      Value<double?> rS,
      Value<double?> rW,
      Value<String?> photoPath,
      Value<String?> note,
      Value<bool> doubtful,
      Value<String> observer,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$MeasurementsTableFilterComposer
    extends Composer<_$AppDb, $MeasurementsTable> {
  $$MeasurementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get puId => $composableBuilder(
    column: $table.puId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagNo => $composableBuilder(
    column: $table.tagNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speciesId => $composableBuilder(
    column: $table.speciesId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speciesOther => $composableBuilder(
    column: $table.speciesOther,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get azimuthDeg => $composableBuilder(
    column: $table.azimuthDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deathCause => $composableBuilder(
    column: $table.deathCause,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightM => $composableBuilder(
    column: $table.heightM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get crownBaseM => $composableBuilder(
    column: $table.crownBaseM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get heightMethod => $composableBuilder(
    column: $table.heightMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diameterMode => $composableBuilder(
    column: $table.diameterMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get measurePoint => $composableBuilder(
    column: $table.measurePoint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get measureHeightM => $composableBuilder(
    column: $table.measureHeightM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get luxOutside => $composableBuilder(
    column: $table.luxOutside,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get luxUnder => $composableBuilder(
    column: $table.luxUnder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get luxOutsideAt => $composableBuilder(
    column: $table.luxOutsideAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get luxUnderAt => $composableBuilder(
    column: $table.luxUnderAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get luxSource => $composableBuilder(
    column: $table.luxSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get densioSpots => $composableBuilder(
    column: $table.densioSpots,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get densioGrid25 => $composableBuilder(
    column: $table.densioGrid25,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dieback => $composableBuilder(
    column: $table.dieback,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rN => $composableBuilder(
    column: $table.rN,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rE => $composableBuilder(
    column: $table.rE,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rS => $composableBuilder(
    column: $table.rS,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rW => $composableBuilder(
    column: $table.rW,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get doubtful => $composableBuilder(
    column: $table.doubtful,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observer => $composableBuilder(
    column: $table.observer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MeasurementsTableOrderingComposer
    extends Composer<_$AppDb, $MeasurementsTable> {
  $$MeasurementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get puId => $composableBuilder(
    column: $table.puId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagNo => $composableBuilder(
    column: $table.tagNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speciesId => $composableBuilder(
    column: $table.speciesId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speciesOther => $composableBuilder(
    column: $table.speciesOther,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get azimuthDeg => $composableBuilder(
    column: $table.azimuthDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deathCause => $composableBuilder(
    column: $table.deathCause,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightM => $composableBuilder(
    column: $table.heightM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get crownBaseM => $composableBuilder(
    column: $table.crownBaseM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get heightMethod => $composableBuilder(
    column: $table.heightMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diameterMode => $composableBuilder(
    column: $table.diameterMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get measurePoint => $composableBuilder(
    column: $table.measurePoint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get measureHeightM => $composableBuilder(
    column: $table.measureHeightM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get luxOutside => $composableBuilder(
    column: $table.luxOutside,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get luxUnder => $composableBuilder(
    column: $table.luxUnder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get luxOutsideAt => $composableBuilder(
    column: $table.luxOutsideAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get luxUnderAt => $composableBuilder(
    column: $table.luxUnderAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get luxSource => $composableBuilder(
    column: $table.luxSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get densioSpots => $composableBuilder(
    column: $table.densioSpots,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get densioGrid25 => $composableBuilder(
    column: $table.densioGrid25,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dieback => $composableBuilder(
    column: $table.dieback,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rN => $composableBuilder(
    column: $table.rN,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rE => $composableBuilder(
    column: $table.rE,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rS => $composableBuilder(
    column: $table.rS,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rW => $composableBuilder(
    column: $table.rW,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get doubtful => $composableBuilder(
    column: $table.doubtful,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observer => $composableBuilder(
    column: $table.observer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MeasurementsTableAnnotationComposer
    extends Composer<_$AppDb, $MeasurementsTable> {
  $$MeasurementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get puId =>
      $composableBuilder(column: $table.puId, builder: (column) => column);

  GeneratedColumn<String> get tagNo =>
      $composableBuilder(column: $table.tagNo, builder: (column) => column);

  GeneratedColumn<String> get speciesId =>
      $composableBuilder(column: $table.speciesId, builder: (column) => column);

  GeneratedColumn<String> get speciesOther => $composableBuilder(
    column: $table.speciesOther,
    builder: (column) => column,
  );

  GeneratedColumn<double> get distanceM =>
      $composableBuilder(column: $table.distanceM, builder: (column) => column);

  GeneratedColumn<double> get azimuthDeg => $composableBuilder(
    column: $table.azimuthDeg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get deathCause => $composableBuilder(
    column: $table.deathCause,
    builder: (column) => column,
  );

  GeneratedColumn<double> get heightM =>
      $composableBuilder(column: $table.heightM, builder: (column) => column);

  GeneratedColumn<double> get crownBaseM => $composableBuilder(
    column: $table.crownBaseM,
    builder: (column) => column,
  );

  GeneratedColumn<String> get heightMethod => $composableBuilder(
    column: $table.heightMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diameterMode => $composableBuilder(
    column: $table.diameterMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get measurePoint => $composableBuilder(
    column: $table.measurePoint,
    builder: (column) => column,
  );

  GeneratedColumn<double> get measureHeightM => $composableBuilder(
    column: $table.measureHeightM,
    builder: (column) => column,
  );

  GeneratedColumn<double> get luxOutside => $composableBuilder(
    column: $table.luxOutside,
    builder: (column) => column,
  );

  GeneratedColumn<double> get luxUnder =>
      $composableBuilder(column: $table.luxUnder, builder: (column) => column);

  GeneratedColumn<DateTime> get luxOutsideAt => $composableBuilder(
    column: $table.luxOutsideAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get luxUnderAt => $composableBuilder(
    column: $table.luxUnderAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get luxSource =>
      $composableBuilder(column: $table.luxSource, builder: (column) => column);

  GeneratedColumn<int> get densioSpots => $composableBuilder(
    column: $table.densioSpots,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get densioGrid25 => $composableBuilder(
    column: $table.densioGrid25,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dieback =>
      $composableBuilder(column: $table.dieback, builder: (column) => column);

  GeneratedColumn<double> get rN =>
      $composableBuilder(column: $table.rN, builder: (column) => column);

  GeneratedColumn<double> get rE =>
      $composableBuilder(column: $table.rE, builder: (column) => column);

  GeneratedColumn<double> get rS =>
      $composableBuilder(column: $table.rS, builder: (column) => column);

  GeneratedColumn<double> get rW =>
      $composableBuilder(column: $table.rW, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get doubtful =>
      $composableBuilder(column: $table.doubtful, builder: (column) => column);

  GeneratedColumn<String> get observer =>
      $composableBuilder(column: $table.observer, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MeasurementsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $MeasurementsTable,
          Measurement,
          $$MeasurementsTableFilterComposer,
          $$MeasurementsTableOrderingComposer,
          $$MeasurementsTableAnnotationComposer,
          $$MeasurementsTableCreateCompanionBuilder,
          $$MeasurementsTableUpdateCompanionBuilder,
          (
            Measurement,
            BaseReferences<_$AppDb, $MeasurementsTable, Measurement>,
          ),
          Measurement,
          PrefetchHooks Function()
        > {
  $$MeasurementsTableTableManager(_$AppDb db, $MeasurementsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MeasurementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MeasurementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MeasurementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> puId = const Value.absent(),
                Value<String> tagNo = const Value.absent(),
                Value<String?> speciesId = const Value.absent(),
                Value<String?> speciesOther = const Value.absent(),
                Value<double?> distanceM = const Value.absent(),
                Value<double?> azimuthDeg = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> deathCause = const Value.absent(),
                Value<double?> heightM = const Value.absent(),
                Value<double?> crownBaseM = const Value.absent(),
                Value<String?> heightMethod = const Value.absent(),
                Value<String> diameterMode = const Value.absent(),
                Value<String?> measurePoint = const Value.absent(),
                Value<double?> measureHeightM = const Value.absent(),
                Value<double?> luxOutside = const Value.absent(),
                Value<double?> luxUnder = const Value.absent(),
                Value<DateTime?> luxOutsideAt = const Value.absent(),
                Value<DateTime?> luxUnderAt = const Value.absent(),
                Value<String?> luxSource = const Value.absent(),
                Value<int?> densioSpots = const Value.absent(),
                Value<bool> densioGrid25 = const Value.absent(),
                Value<double?> dieback = const Value.absent(),
                Value<double?> rN = const Value.absent(),
                Value<double?> rE = const Value.absent(),
                Value<double?> rS = const Value.absent(),
                Value<double?> rW = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<bool> doubtful = const Value.absent(),
                Value<String> observer = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeasurementsCompanion(
                id: id,
                puId: puId,
                tagNo: tagNo,
                speciesId: speciesId,
                speciesOther: speciesOther,
                distanceM: distanceM,
                azimuthDeg: azimuthDeg,
                status: status,
                deathCause: deathCause,
                heightM: heightM,
                crownBaseM: crownBaseM,
                heightMethod: heightMethod,
                diameterMode: diameterMode,
                measurePoint: measurePoint,
                measureHeightM: measureHeightM,
                luxOutside: luxOutside,
                luxUnder: luxUnder,
                luxOutsideAt: luxOutsideAt,
                luxUnderAt: luxUnderAt,
                luxSource: luxSource,
                densioSpots: densioSpots,
                densioGrid25: densioGrid25,
                dieback: dieback,
                rN: rN,
                rE: rE,
                rS: rS,
                rW: rW,
                photoPath: photoPath,
                note: note,
                doubtful: doubtful,
                observer: observer,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String puId,
                required String tagNo,
                Value<String?> speciesId = const Value.absent(),
                Value<String?> speciesOther = const Value.absent(),
                Value<double?> distanceM = const Value.absent(),
                Value<double?> azimuthDeg = const Value.absent(),
                required String status,
                Value<String?> deathCause = const Value.absent(),
                Value<double?> heightM = const Value.absent(),
                Value<double?> crownBaseM = const Value.absent(),
                Value<String?> heightMethod = const Value.absent(),
                required String diameterMode,
                Value<String?> measurePoint = const Value.absent(),
                Value<double?> measureHeightM = const Value.absent(),
                Value<double?> luxOutside = const Value.absent(),
                Value<double?> luxUnder = const Value.absent(),
                Value<DateTime?> luxOutsideAt = const Value.absent(),
                Value<DateTime?> luxUnderAt = const Value.absent(),
                Value<String?> luxSource = const Value.absent(),
                Value<int?> densioSpots = const Value.absent(),
                Value<bool> densioGrid25 = const Value.absent(),
                Value<double?> dieback = const Value.absent(),
                Value<double?> rN = const Value.absent(),
                Value<double?> rE = const Value.absent(),
                Value<double?> rS = const Value.absent(),
                Value<double?> rW = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<bool> doubtful = const Value.absent(),
                required String observer,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => MeasurementsCompanion.insert(
                id: id,
                puId: puId,
                tagNo: tagNo,
                speciesId: speciesId,
                speciesOther: speciesOther,
                distanceM: distanceM,
                azimuthDeg: azimuthDeg,
                status: status,
                deathCause: deathCause,
                heightM: heightM,
                crownBaseM: crownBaseM,
                heightMethod: heightMethod,
                diameterMode: diameterMode,
                measurePoint: measurePoint,
                measureHeightM: measureHeightM,
                luxOutside: luxOutside,
                luxUnder: luxUnder,
                luxOutsideAt: luxOutsideAt,
                luxUnderAt: luxUnderAt,
                luxSource: luxSource,
                densioSpots: densioSpots,
                densioGrid25: densioGrid25,
                dieback: dieback,
                rN: rN,
                rE: rE,
                rS: rS,
                rW: rW,
                photoPath: photoPath,
                note: note,
                doubtful: doubtful,
                observer: observer,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MeasurementsTable, Measurement>(table),
                  BaseReferences<_$AppDb, $MeasurementsTable, Measurement>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MeasurementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $MeasurementsTable,
      Measurement,
      $$MeasurementsTableFilterComposer,
      $$MeasurementsTableOrderingComposer,
      $$MeasurementsTableAnnotationComposer,
      $$MeasurementsTableCreateCompanionBuilder,
      $$MeasurementsTableUpdateCompanionBuilder,
      (Measurement, BaseReferences<_$AppDb, $MeasurementsTable, Measurement>),
      Measurement,
      PrefetchHooks Function()
    >;
typedef $$StemsTableCreateCompanionBuilder = StemsCompanion Function({
  required String id,
  required String measurementId,
  required int idx,
  required double value,
  Value<int> rowid,
});
typedef $$StemsTableUpdateCompanionBuilder = StemsCompanion Function({
  Value<String> id,
  Value<String> measurementId,
  Value<int> idx,
  Value<double> value,
  Value<int> rowid,
});

class $$StemsTableFilterComposer extends Composer<_$AppDb, $StemsTable> {
  $$StemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get measurementId => $composableBuilder(
    column: $table.measurementId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get idx => $composableBuilder(
    column: $table.idx,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StemsTableOrderingComposer extends Composer<_$AppDb, $StemsTable> {
  $$StemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get measurementId => $composableBuilder(
    column: $table.measurementId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get idx => $composableBuilder(
    column: $table.idx,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StemsTableAnnotationComposer extends Composer<_$AppDb, $StemsTable> {
  $$StemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get measurementId => $composableBuilder(
    column: $table.measurementId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get idx =>
      $composableBuilder(column: $table.idx, builder: (column) => column);

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$StemsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $StemsTable,
          Stem,
          $$StemsTableFilterComposer,
          $$StemsTableOrderingComposer,
          $$StemsTableAnnotationComposer,
          $$StemsTableCreateCompanionBuilder,
          $$StemsTableUpdateCompanionBuilder,
          (Stem, BaseReferences<_$AppDb, $StemsTable, Stem>),
          Stem,
          PrefetchHooks Function()
        > {
  $$StemsTableTableManager(_$AppDb db, $StemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> measurementId = const Value.absent(),
                Value<int> idx = const Value.absent(),
                Value<double> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StemsCompanion(
                id: id,
                measurementId: measurementId,
                idx: idx,
                value: value,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String measurementId,
                required int idx,
                required double value,
                Value<int> rowid = const Value.absent(),
              }) => StemsCompanion.insert(
                id: id,
                measurementId: measurementId,
                idx: idx,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StemsTable, Stem>(table),
                  BaseReferences<_$AppDb, $StemsTable, Stem>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $StemsTable,
      Stem,
      $$StemsTableFilterComposer,
      $$StemsTableOrderingComposer,
      $$StemsTableAnnotationComposer,
      $$StemsTableCreateCompanionBuilder,
      $$StemsTableUpdateCompanionBuilder,
      (Stem, BaseReferences<_$AppDb, $StemsTable, Stem>),
      Stem,
      PrefetchHooks Function()
    >;
typedef $$DamagePointsTableCreateCompanionBuilder =
    DamagePointsCompanion Function({
      required String id,
      required String measurementId,
      required int idx,
      required int location,
      required String typeCode,
      required double severity,
      Value<String?> note,
      Value<String?> photoPath,
      Value<int> rowid,
    });
typedef $$DamagePointsTableUpdateCompanionBuilder =
    DamagePointsCompanion Function({
      Value<String> id,
      Value<String> measurementId,
      Value<int> idx,
      Value<int> location,
      Value<String> typeCode,
      Value<double> severity,
      Value<String?> note,
      Value<String?> photoPath,
      Value<int> rowid,
    });

class $$DamagePointsTableFilterComposer
    extends Composer<_$AppDb, $DamagePointsTable> {
  $$DamagePointsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get measurementId => $composableBuilder(
    column: $table.measurementId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get idx => $composableBuilder(
    column: $table.idx,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeCode => $composableBuilder(
    column: $table.typeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DamagePointsTableOrderingComposer
    extends Composer<_$AppDb, $DamagePointsTable> {
  $$DamagePointsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get measurementId => $composableBuilder(
    column: $table.measurementId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get idx => $composableBuilder(
    column: $table.idx,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeCode => $composableBuilder(
    column: $table.typeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DamagePointsTableAnnotationComposer
    extends Composer<_$AppDb, $DamagePointsTable> {
  $$DamagePointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get measurementId => $composableBuilder(
    column: $table.measurementId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get idx =>
      $composableBuilder(column: $table.idx, builder: (column) => column);

  GeneratedColumn<int> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<String> get typeCode =>
      $composableBuilder(column: $table.typeCode, builder: (column) => column);

  GeneratedColumn<double> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);
}

class $$DamagePointsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $DamagePointsTable,
          DamagePointRow,
          $$DamagePointsTableFilterComposer,
          $$DamagePointsTableOrderingComposer,
          $$DamagePointsTableAnnotationComposer,
          $$DamagePointsTableCreateCompanionBuilder,
          $$DamagePointsTableUpdateCompanionBuilder,
          (
            DamagePointRow,
            BaseReferences<_$AppDb, $DamagePointsTable, DamagePointRow>,
          ),
          DamagePointRow,
          PrefetchHooks Function()
        > {
  $$DamagePointsTableTableManager(_$AppDb db, $DamagePointsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DamagePointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DamagePointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DamagePointsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> measurementId = const Value.absent(),
                Value<int> idx = const Value.absent(),
                Value<int> location = const Value.absent(),
                Value<String> typeCode = const Value.absent(),
                Value<double> severity = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DamagePointsCompanion(
                id: id,
                measurementId: measurementId,
                idx: idx,
                location: location,
                typeCode: typeCode,
                severity: severity,
                note: note,
                photoPath: photoPath,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String measurementId,
                required int idx,
                required int location,
                required String typeCode,
                required double severity,
                Value<String?> note = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DamagePointsCompanion.insert(
                id: id,
                measurementId: measurementId,
                idx: idx,
                location: location,
                typeCode: typeCode,
                severity: severity,
                note: note,
                photoPath: photoPath,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DamagePointsTable, DamagePointRow>(table),
                  BaseReferences<_$AppDb, $DamagePointsTable, DamagePointRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DamagePointsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $DamagePointsTable,
      DamagePointRow,
      $$DamagePointsTableFilterComposer,
      $$DamagePointsTableOrderingComposer,
      $$DamagePointsTableAnnotationComposer,
      $$DamagePointsTableCreateCompanionBuilder,
      $$DamagePointsTableUpdateCompanionBuilder,
      (
        DamagePointRow,
        BaseReferences<_$AppDb, $DamagePointsTable, DamagePointRow>,
      ),
      DamagePointRow,
      PrefetchHooks Function()
    >;
typedef $$BaselinesTableCreateCompanionBuilder = BaselinesCompanion Function({
  required String id,
  required String projectId,
  required String plotCode,
  required String periodId,
  required String json,
  Value<int> rowid,
});
typedef $$BaselinesTableUpdateCompanionBuilder = BaselinesCompanion Function({
  Value<String> id,
  Value<String> projectId,
  Value<String> plotCode,
  Value<String> periodId,
  Value<String> json,
  Value<int> rowid,
});

class $$BaselinesTableFilterComposer
    extends Composer<_$AppDb, $BaselinesTable> {
  $$BaselinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectId => $composableBuilder(
    column: $table.projectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plotCode => $composableBuilder(
    column: $table.plotCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get periodId => $composableBuilder(
    column: $table.periodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BaselinesTableOrderingComposer
    extends Composer<_$AppDb, $BaselinesTable> {
  $$BaselinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectId => $composableBuilder(
    column: $table.projectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plotCode => $composableBuilder(
    column: $table.plotCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get periodId => $composableBuilder(
    column: $table.periodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BaselinesTableAnnotationComposer
    extends Composer<_$AppDb, $BaselinesTable> {
  $$BaselinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get projectId =>
      $composableBuilder(column: $table.projectId, builder: (column) => column);

  GeneratedColumn<String> get plotCode =>
      $composableBuilder(column: $table.plotCode, builder: (column) => column);

  GeneratedColumn<String> get periodId =>
      $composableBuilder(column: $table.periodId, builder: (column) => column);

  GeneratedColumn<String> get json =>
      $composableBuilder(column: $table.json, builder: (column) => column);
}

class $$BaselinesTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $BaselinesTable,
          Baseline,
          $$BaselinesTableFilterComposer,
          $$BaselinesTableOrderingComposer,
          $$BaselinesTableAnnotationComposer,
          $$BaselinesTableCreateCompanionBuilder,
          $$BaselinesTableUpdateCompanionBuilder,
          (Baseline, BaseReferences<_$AppDb, $BaselinesTable, Baseline>),
          Baseline,
          PrefetchHooks Function()
        > {
  $$BaselinesTableTableManager(_$AppDb db, $BaselinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BaselinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BaselinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BaselinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> plotCode = const Value.absent(),
                Value<String> periodId = const Value.absent(),
                Value<String> json = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BaselinesCompanion(
                id: id,
                projectId: projectId,
                plotCode: plotCode,
                periodId: periodId,
                json: json,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                required String plotCode,
                required String periodId,
                required String json,
                Value<int> rowid = const Value.absent(),
              }) => BaselinesCompanion.insert(
                id: id,
                projectId: projectId,
                plotCode: plotCode,
                periodId: periodId,
                json: json,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BaselinesTable, Baseline>(table),
                  BaseReferences<_$AppDb, $BaselinesTable, Baseline>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BaselinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $BaselinesTable,
      Baseline,
      $$BaselinesTableFilterComposer,
      $$BaselinesTableOrderingComposer,
      $$BaselinesTableAnnotationComposer,
      $$BaselinesTableCreateCompanionBuilder,
      $$BaselinesTableUpdateCompanionBuilder,
      (Baseline, BaseReferences<_$AppDb, $BaselinesTable, Baseline>),
      Baseline,
      PrefetchHooks Function()
    >;
typedef $$ChangeLogTableCreateCompanionBuilder = ChangeLogCompanion Function({
  required String id,
  required DateTime at,
  required String observer,
  required String targetTable,
  required String rowId,
  required String columnName,
  Value<String?> oldValue,
  Value<String?> newValue,
  Value<int> rowid,
});
typedef $$ChangeLogTableUpdateCompanionBuilder = ChangeLogCompanion Function({
  Value<String> id,
  Value<DateTime> at,
  Value<String> observer,
  Value<String> targetTable,
  Value<String> rowId,
  Value<String> columnName,
  Value<String?> oldValue,
  Value<String?> newValue,
  Value<int> rowid,
});

class $$ChangeLogTableFilterComposer
    extends Composer<_$AppDb, $ChangeLogTable> {
  $$ChangeLogTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observer => $composableBuilder(
    column: $table.observer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetTable => $composableBuilder(
    column: $table.targetTable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rowId => $composableBuilder(
    column: $table.rowId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get columnName => $composableBuilder(
    column: $table.columnName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oldValue => $composableBuilder(
    column: $table.oldValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newValue => $composableBuilder(
    column: $table.newValue,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChangeLogTableOrderingComposer
    extends Composer<_$AppDb, $ChangeLogTable> {
  $$ChangeLogTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observer => $composableBuilder(
    column: $table.observer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetTable => $composableBuilder(
    column: $table.targetTable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rowId => $composableBuilder(
    column: $table.rowId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get columnName => $composableBuilder(
    column: $table.columnName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oldValue => $composableBuilder(
    column: $table.oldValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newValue => $composableBuilder(
    column: $table.newValue,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChangeLogTableAnnotationComposer
    extends Composer<_$AppDb, $ChangeLogTable> {
  $$ChangeLogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get observer =>
      $composableBuilder(column: $table.observer, builder: (column) => column);

  GeneratedColumn<String> get targetTable => $composableBuilder(
    column: $table.targetTable,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rowId =>
      $composableBuilder(column: $table.rowId, builder: (column) => column);

  GeneratedColumn<String> get columnName => $composableBuilder(
    column: $table.columnName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get oldValue =>
      $composableBuilder(column: $table.oldValue, builder: (column) => column);

  GeneratedColumn<String> get newValue =>
      $composableBuilder(column: $table.newValue, builder: (column) => column);
}

class $$ChangeLogTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $ChangeLogTable,
          ChangeLogRow,
          $$ChangeLogTableFilterComposer,
          $$ChangeLogTableOrderingComposer,
          $$ChangeLogTableAnnotationComposer,
          $$ChangeLogTableCreateCompanionBuilder,
          $$ChangeLogTableUpdateCompanionBuilder,
          (
            ChangeLogRow,
            BaseReferences<_$AppDb, $ChangeLogTable, ChangeLogRow>,
          ),
          ChangeLogRow,
          PrefetchHooks Function()
        > {
  $$ChangeLogTableTableManager(_$AppDb db, $ChangeLogTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChangeLogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChangeLogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChangeLogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> observer = const Value.absent(),
                Value<String> targetTable = const Value.absent(),
                Value<String> rowId = const Value.absent(),
                Value<String> columnName = const Value.absent(),
                Value<String?> oldValue = const Value.absent(),
                Value<String?> newValue = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChangeLogCompanion(
                id: id,
                at: at,
                observer: observer,
                targetTable: targetTable,
                rowId: rowId,
                columnName: columnName,
                oldValue: oldValue,
                newValue: newValue,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime at,
                required String observer,
                required String targetTable,
                required String rowId,
                required String columnName,
                Value<String?> oldValue = const Value.absent(),
                Value<String?> newValue = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChangeLogCompanion.insert(
                id: id,
                at: at,
                observer: observer,
                targetTable: targetTable,
                rowId: rowId,
                columnName: columnName,
                oldValue: oldValue,
                newValue: newValue,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChangeLogTable, ChangeLogRow>(table),
                  BaseReferences<_$AppDb, $ChangeLogTable, ChangeLogRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChangeLogTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $ChangeLogTable,
      ChangeLogRow,
      $$ChangeLogTableFilterComposer,
      $$ChangeLogTableOrderingComposer,
      $$ChangeLogTableAnnotationComposer,
      $$ChangeLogTableCreateCompanionBuilder,
      $$ChangeLogTableUpdateCompanionBuilder,
      (ChangeLogRow, BaseReferences<_$AppDb, $ChangeLogTable, ChangeLogRow>),
      ChangeLogRow,
      PrefetchHooks Function()
    >;

class $AppDbManager {
  final _$AppDb _db;
  $AppDbManager(this._db);
  $$ProjectsTableTableManager get projects =>
      $$ProjectsTableTableManager(_db, _db.projects);
  $$SpeciesTableTableManager get species =>
      $$SpeciesTableTableManager(_db, _db.species);
  $$DamageTypesTableTableManager get damageTypes =>
      $$DamageTypesTableTableManager(_db, _db.damageTypes);
  $$PeriodsTableTableManager get periods =>
      $$PeriodsTableTableManager(_db, _db.periods);
  $$PlotsTableTableManager get plots =>
      $$PlotsTableTableManager(_db, _db.plots);
  $$PusTableTableManager get pus => $$PusTableTableManager(_db, _db.pus);
  $$WeatherLogsTableTableManager get weatherLogs =>
      $$WeatherLogsTableTableManager(_db, _db.weatherLogs);
  $$MeasurementsTableTableManager get measurements =>
      $$MeasurementsTableTableManager(_db, _db.measurements);
  $$StemsTableTableManager get stems =>
      $$StemsTableTableManager(_db, _db.stems);
  $$DamagePointsTableTableManager get damagePoints =>
      $$DamagePointsTableTableManager(_db, _db.damagePoints);
  $$BaselinesTableTableManager get baselines =>
      $$BaselinesTableTableManager(_db, _db.baselines);
  $$ChangeLogTableTableManager get changeLog =>
      $$ChangeLogTableTableManager(_db, _db.changeLog);
}
