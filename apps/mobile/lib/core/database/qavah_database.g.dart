// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qavah_database.dart';

// ignore_for_file: type=lint
class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverUpdatedAtMeta = const VerificationMeta(
    'serverUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> serverUpdatedAt = GeneratedColumn<int>(
    'server_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_upsert'),
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _dateOfBirthIsoMeta = const VerificationMeta(
    'dateOfBirthIso',
  );
  @override
  late final GeneratedColumn<String> dateOfBirthIso = GeneratedColumn<String>(
    'date_of_birth_iso',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    displayName,
    email,
    dateOfBirthIso,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('server_updated_at')) {
      context.handle(
        _serverUpdatedAtMeta,
        serverUpdatedAt.isAcceptableOrUnknown(
          data['server_updated_at']!,
          _serverUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('date_of_birth_iso')) {
      context.handle(
        _dateOfBirthIsoMeta,
        dateOfBirthIso.isAcceptableOrUnknown(
          data['date_of_birth_iso']!,
          _dateOfBirthIsoMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      serverUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      dateOfBirthIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_of_birth_iso'],
      ),
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }
}

class UserProfile extends DataClass implements Insertable<UserProfile> {
  final String id;
  final String userId;
  final int createdAt;
  final int updatedAt;
  final int? serverUpdatedAt;
  final int? deletedAt;
  final String syncStatus;
  final int schemaVersion;
  final String displayName;
  final String email;
  final String? dateOfBirthIso;
  const UserProfile({
    required this.id,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.serverUpdatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.schemaVersion,
    required this.displayName,
    required this.email,
    this.dateOfBirthIso,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || serverUpdatedAt != null) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['display_name'] = Variable<String>(displayName);
    map['email'] = Variable<String>(email);
    if (!nullToAbsent || dateOfBirthIso != null) {
      map['date_of_birth_iso'] = Variable<String>(dateOfBirthIso);
    }
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      id: Value(id),
      userId: Value(userId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      serverUpdatedAt: serverUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      schemaVersion: Value(schemaVersion),
      displayName: Value(displayName),
      email: Value(email),
      dateOfBirthIso: dateOfBirthIso == null && nullToAbsent
          ? const Value.absent()
          : Value(dateOfBirthIso),
    );
  }

  factory UserProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfile(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      serverUpdatedAt: serializer.fromJson<int?>(json['serverUpdatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      displayName: serializer.fromJson<String>(json['displayName']),
      email: serializer.fromJson<String>(json['email']),
      dateOfBirthIso: serializer.fromJson<String?>(json['dateOfBirthIso']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'serverUpdatedAt': serializer.toJson<int?>(serverUpdatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'displayName': serializer.toJson<String>(displayName),
      'email': serializer.toJson<String>(email),
      'dateOfBirthIso': serializer.toJson<String?>(dateOfBirthIso),
    };
  }

  UserProfile copyWith({
    String? id,
    String? userId,
    int? createdAt,
    int? updatedAt,
    Value<int?> serverUpdatedAt = const Value.absent(),
    Value<int?> deletedAt = const Value.absent(),
    String? syncStatus,
    int? schemaVersion,
    String? displayName,
    String? email,
    Value<String?> dateOfBirthIso = const Value.absent(),
  }) => UserProfile(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    serverUpdatedAt: serverUpdatedAt.present
        ? serverUpdatedAt.value
        : this.serverUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    displayName: displayName ?? this.displayName,
    email: email ?? this.email,
    dateOfBirthIso: dateOfBirthIso.present
        ? dateOfBirthIso.value
        : this.dateOfBirthIso,
  );
  UserProfile copyWithCompanion(UserProfilesCompanion data) {
    return UserProfile(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      serverUpdatedAt: data.serverUpdatedAt.present
          ? data.serverUpdatedAt.value
          : this.serverUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      email: data.email.present ? data.email.value : this.email,
      dateOfBirthIso: data.dateOfBirthIso.present
          ? data.dateOfBirthIso.value
          : this.dateOfBirthIso,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfile(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('displayName: $displayName, ')
          ..write('email: $email, ')
          ..write('dateOfBirthIso: $dateOfBirthIso')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    displayName,
    email,
    dateOfBirthIso,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfile &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.serverUpdatedAt == this.serverUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.schemaVersion == this.schemaVersion &&
          other.displayName == this.displayName &&
          other.email == this.email &&
          other.dateOfBirthIso == this.dateOfBirthIso);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfile> {
  final Value<String> id;
  final Value<String> userId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> serverUpdatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> schemaVersion;
  final Value<String> displayName;
  final Value<String> email;
  final Value<String?> dateOfBirthIso;
  final Value<int> rowid;
  const UserProfilesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.displayName = const Value.absent(),
    this.email = const Value.absent(),
    this.dateOfBirthIso = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    required String id,
    required String userId,
    required int createdAt,
    required int updatedAt,
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.displayName = const Value.absent(),
    this.email = const Value.absent(),
    this.dateOfBirthIso = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<UserProfile> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? serverUpdatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? schemaVersion,
    Expression<String>? displayName,
    Expression<String>? email,
    Expression<String>? dateOfBirthIso,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (serverUpdatedAt != null) 'server_updated_at': serverUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (displayName != null) 'display_name': displayName,
      if (email != null) 'email': email,
      if (dateOfBirthIso != null) 'date_of_birth_iso': dateOfBirthIso,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? serverUpdatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? schemaVersion,
    Value<String>? displayName,
    Value<String>? email,
    Value<String?>? dateOfBirthIso,
    Value<int>? rowid,
  }) {
    return UserProfilesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      serverUpdatedAt: serverUpdatedAt ?? this.serverUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      dateOfBirthIso: dateOfBirthIso ?? this.dateOfBirthIso,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (serverUpdatedAt.present) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (dateOfBirthIso.present) {
      map['date_of_birth_iso'] = Variable<String>(dateOfBirthIso.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('displayName: $displayName, ')
          ..write('email: $email, ')
          ..write('dateOfBirthIso: $dateOfBirthIso, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserSettingsTableTable extends UserSettingsTable
    with TableInfo<$UserSettingsTableTable, UserSettingsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserSettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('light'),
  );
  static const VerificationMeta _appLocaleMeta = const VerificationMeta(
    'appLocale',
  );
  @override
  late final GeneratedColumn<String> appLocale = GeneratedColumn<String>(
    'app_locale',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('en'),
  );
  static const VerificationMeta _defaultTranslationMeta =
      const VerificationMeta('defaultTranslation');
  @override
  late final GeneratedColumn<String> defaultTranslation =
      GeneratedColumn<String>(
        'default_translation',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('KJV'),
      );
  static const VerificationMeta _bibleFontSizeMeta = const VerificationMeta(
    'bibleFontSize',
  );
  @override
  late final GeneratedColumn<double> bibleFontSize = GeneratedColumn<double>(
    'bible_font_size',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(20.0),
  );
  static const VerificationMeta _bibleLineSpacingMeta = const VerificationMeta(
    'bibleLineSpacing',
  );
  @override
  late final GeneratedColumn<double> bibleLineSpacing = GeneratedColumn<double>(
    'bible_line_spacing',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.6),
  );
  static const VerificationMeta _showVerseNumbersMeta = const VerificationMeta(
    'showVerseNumbers',
  );
  @override
  late final GeneratedColumn<bool> showVerseNumbers = GeneratedColumn<bool>(
    'show_verse_numbers',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_verse_numbers" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _firstDayOfWeekMeta = const VerificationMeta(
    'firstDayOfWeek',
  );
  @override
  late final GeneratedColumn<int> firstDayOfWeek = GeneratedColumn<int>(
    'first_day_of_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  @override
  late final GeneratedColumn<bool> notificationsEnabled = GeneratedColumn<bool>(
    'notifications_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hapticsEnabledMeta = const VerificationMeta(
    'hapticsEnabled',
  );
  @override
  late final GeneratedColumn<bool> hapticsEnabled = GeneratedColumn<bool>(
    'haptics_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("haptics_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _biometricJournalLockMeta =
      const VerificationMeta('biometricJournalLock');
  @override
  late final GeneratedColumn<bool> biometricJournalLock = GeneratedColumn<bool>(
    'biometric_journal_lock',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("biometric_journal_lock" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _journalCloudSyncOptInMeta =
      const VerificationMeta('journalCloudSyncOptIn');
  @override
  late final GeneratedColumn<bool> journalCloudSyncOptIn =
      GeneratedColumn<bool>(
        'journal_cloud_sync_opt_in',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("journal_cloud_sync_opt_in" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _aiMoodConsentOptInMeta =
      const VerificationMeta('aiMoodConsentOptIn');
  @override
  late final GeneratedColumn<bool> aiMoodConsentOptIn = GeneratedColumn<bool>(
    'ai_mood_consent_opt_in',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ai_mood_consent_opt_in" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _googleCalendarSyncEnabledMeta =
      const VerificationMeta('googleCalendarSyncEnabled');
  @override
  late final GeneratedColumn<bool> googleCalendarSyncEnabled =
      GeneratedColumn<bool>(
        'google_calendar_sync_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("google_calendar_sync_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _deviceCalendarSyncEnabledMeta =
      const VerificationMeta('deviceCalendarSyncEnabled');
  @override
  late final GeneratedColumn<bool> deviceCalendarSyncEnabled =
      GeneratedColumn<bool>(
        'device_calendar_sync_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("device_calendar_sync_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    themeMode,
    appLocale,
    defaultTranslation,
    bibleFontSize,
    bibleLineSpacing,
    showVerseNumbers,
    firstDayOfWeek,
    notificationsEnabled,
    hapticsEnabled,
    biometricJournalLock,
    journalCloudSyncOptIn,
    aiMoodConsentOptIn,
    googleCalendarSyncEnabled,
    deviceCalendarSyncEnabled,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_settings_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserSettingsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('app_locale')) {
      context.handle(
        _appLocaleMeta,
        appLocale.isAcceptableOrUnknown(data['app_locale']!, _appLocaleMeta),
      );
    }
    if (data.containsKey('default_translation')) {
      context.handle(
        _defaultTranslationMeta,
        defaultTranslation.isAcceptableOrUnknown(
          data['default_translation']!,
          _defaultTranslationMeta,
        ),
      );
    }
    if (data.containsKey('bible_font_size')) {
      context.handle(
        _bibleFontSizeMeta,
        bibleFontSize.isAcceptableOrUnknown(
          data['bible_font_size']!,
          _bibleFontSizeMeta,
        ),
      );
    }
    if (data.containsKey('bible_line_spacing')) {
      context.handle(
        _bibleLineSpacingMeta,
        bibleLineSpacing.isAcceptableOrUnknown(
          data['bible_line_spacing']!,
          _bibleLineSpacingMeta,
        ),
      );
    }
    if (data.containsKey('show_verse_numbers')) {
      context.handle(
        _showVerseNumbersMeta,
        showVerseNumbers.isAcceptableOrUnknown(
          data['show_verse_numbers']!,
          _showVerseNumbersMeta,
        ),
      );
    }
    if (data.containsKey('first_day_of_week')) {
      context.handle(
        _firstDayOfWeekMeta,
        firstDayOfWeek.isAcceptableOrUnknown(
          data['first_day_of_week']!,
          _firstDayOfWeekMeta,
        ),
      );
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
        _notificationsEnabledMeta,
        notificationsEnabled.isAcceptableOrUnknown(
          data['notifications_enabled']!,
          _notificationsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('haptics_enabled')) {
      context.handle(
        _hapticsEnabledMeta,
        hapticsEnabled.isAcceptableOrUnknown(
          data['haptics_enabled']!,
          _hapticsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('biometric_journal_lock')) {
      context.handle(
        _biometricJournalLockMeta,
        biometricJournalLock.isAcceptableOrUnknown(
          data['biometric_journal_lock']!,
          _biometricJournalLockMeta,
        ),
      );
    }
    if (data.containsKey('journal_cloud_sync_opt_in')) {
      context.handle(
        _journalCloudSyncOptInMeta,
        journalCloudSyncOptIn.isAcceptableOrUnknown(
          data['journal_cloud_sync_opt_in']!,
          _journalCloudSyncOptInMeta,
        ),
      );
    }
    if (data.containsKey('ai_mood_consent_opt_in')) {
      context.handle(
        _aiMoodConsentOptInMeta,
        aiMoodConsentOptIn.isAcceptableOrUnknown(
          data['ai_mood_consent_opt_in']!,
          _aiMoodConsentOptInMeta,
        ),
      );
    }
    if (data.containsKey('google_calendar_sync_enabled')) {
      context.handle(
        _googleCalendarSyncEnabledMeta,
        googleCalendarSyncEnabled.isAcceptableOrUnknown(
          data['google_calendar_sync_enabled']!,
          _googleCalendarSyncEnabledMeta,
        ),
      );
    }
    if (data.containsKey('device_calendar_sync_enabled')) {
      context.handle(
        _deviceCalendarSyncEnabledMeta,
        deviceCalendarSyncEnabled.isAcceptableOrUnknown(
          data['device_calendar_sync_enabled']!,
          _deviceCalendarSyncEnabledMeta,
        ),
      );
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
  Set<GeneratedColumn> get $primaryKey => {userId};
  @override
  UserSettingsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserSettingsTableData(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      appLocale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}app_locale'],
      )!,
      defaultTranslation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_translation'],
      )!,
      bibleFontSize: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bible_font_size'],
      )!,
      bibleLineSpacing: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bible_line_spacing'],
      )!,
      showVerseNumbers: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_verse_numbers'],
      )!,
      firstDayOfWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}first_day_of_week'],
      )!,
      notificationsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_enabled'],
      )!,
      hapticsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}haptics_enabled'],
      )!,
      biometricJournalLock: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}biometric_journal_lock'],
      )!,
      journalCloudSyncOptIn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}journal_cloud_sync_opt_in'],
      )!,
      aiMoodConsentOptIn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ai_mood_consent_opt_in'],
      )!,
      googleCalendarSyncEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}google_calendar_sync_enabled'],
      )!,
      deviceCalendarSyncEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}device_calendar_sync_enabled'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserSettingsTableTable createAlias(String alias) {
    return $UserSettingsTableTable(attachedDatabase, alias);
  }
}

class UserSettingsTableData extends DataClass
    implements Insertable<UserSettingsTableData> {
  final String userId;
  final String themeMode;
  final String appLocale;
  final String defaultTranslation;
  final double bibleFontSize;
  final double bibleLineSpacing;
  final bool showVerseNumbers;
  final int firstDayOfWeek;
  final bool notificationsEnabled;
  final bool hapticsEnabled;
  final bool biometricJournalLock;
  final bool journalCloudSyncOptIn;
  final bool aiMoodConsentOptIn;
  final bool googleCalendarSyncEnabled;
  final bool deviceCalendarSyncEnabled;
  final int updatedAt;
  const UserSettingsTableData({
    required this.userId,
    required this.themeMode,
    required this.appLocale,
    required this.defaultTranslation,
    required this.bibleFontSize,
    required this.bibleLineSpacing,
    required this.showVerseNumbers,
    required this.firstDayOfWeek,
    required this.notificationsEnabled,
    required this.hapticsEnabled,
    required this.biometricJournalLock,
    required this.journalCloudSyncOptIn,
    required this.aiMoodConsentOptIn,
    required this.googleCalendarSyncEnabled,
    required this.deviceCalendarSyncEnabled,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['theme_mode'] = Variable<String>(themeMode);
    map['app_locale'] = Variable<String>(appLocale);
    map['default_translation'] = Variable<String>(defaultTranslation);
    map['bible_font_size'] = Variable<double>(bibleFontSize);
    map['bible_line_spacing'] = Variable<double>(bibleLineSpacing);
    map['show_verse_numbers'] = Variable<bool>(showVerseNumbers);
    map['first_day_of_week'] = Variable<int>(firstDayOfWeek);
    map['notifications_enabled'] = Variable<bool>(notificationsEnabled);
    map['haptics_enabled'] = Variable<bool>(hapticsEnabled);
    map['biometric_journal_lock'] = Variable<bool>(biometricJournalLock);
    map['journal_cloud_sync_opt_in'] = Variable<bool>(journalCloudSyncOptIn);
    map['ai_mood_consent_opt_in'] = Variable<bool>(aiMoodConsentOptIn);
    map['google_calendar_sync_enabled'] = Variable<bool>(
      googleCalendarSyncEnabled,
    );
    map['device_calendar_sync_enabled'] = Variable<bool>(
      deviceCalendarSyncEnabled,
    );
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  UserSettingsTableCompanion toCompanion(bool nullToAbsent) {
    return UserSettingsTableCompanion(
      userId: Value(userId),
      themeMode: Value(themeMode),
      appLocale: Value(appLocale),
      defaultTranslation: Value(defaultTranslation),
      bibleFontSize: Value(bibleFontSize),
      bibleLineSpacing: Value(bibleLineSpacing),
      showVerseNumbers: Value(showVerseNumbers),
      firstDayOfWeek: Value(firstDayOfWeek),
      notificationsEnabled: Value(notificationsEnabled),
      hapticsEnabled: Value(hapticsEnabled),
      biometricJournalLock: Value(biometricJournalLock),
      journalCloudSyncOptIn: Value(journalCloudSyncOptIn),
      aiMoodConsentOptIn: Value(aiMoodConsentOptIn),
      googleCalendarSyncEnabled: Value(googleCalendarSyncEnabled),
      deviceCalendarSyncEnabled: Value(deviceCalendarSyncEnabled),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserSettingsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserSettingsTableData(
      userId: serializer.fromJson<String>(json['userId']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      appLocale: serializer.fromJson<String>(json['appLocale']),
      defaultTranslation: serializer.fromJson<String>(
        json['defaultTranslation'],
      ),
      bibleFontSize: serializer.fromJson<double>(json['bibleFontSize']),
      bibleLineSpacing: serializer.fromJson<double>(json['bibleLineSpacing']),
      showVerseNumbers: serializer.fromJson<bool>(json['showVerseNumbers']),
      firstDayOfWeek: serializer.fromJson<int>(json['firstDayOfWeek']),
      notificationsEnabled: serializer.fromJson<bool>(
        json['notificationsEnabled'],
      ),
      hapticsEnabled: serializer.fromJson<bool>(json['hapticsEnabled']),
      biometricJournalLock: serializer.fromJson<bool>(
        json['biometricJournalLock'],
      ),
      journalCloudSyncOptIn: serializer.fromJson<bool>(
        json['journalCloudSyncOptIn'],
      ),
      aiMoodConsentOptIn: serializer.fromJson<bool>(json['aiMoodConsentOptIn']),
      googleCalendarSyncEnabled: serializer.fromJson<bool>(
        json['googleCalendarSyncEnabled'],
      ),
      deviceCalendarSyncEnabled: serializer.fromJson<bool>(
        json['deviceCalendarSyncEnabled'],
      ),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'themeMode': serializer.toJson<String>(themeMode),
      'appLocale': serializer.toJson<String>(appLocale),
      'defaultTranslation': serializer.toJson<String>(defaultTranslation),
      'bibleFontSize': serializer.toJson<double>(bibleFontSize),
      'bibleLineSpacing': serializer.toJson<double>(bibleLineSpacing),
      'showVerseNumbers': serializer.toJson<bool>(showVerseNumbers),
      'firstDayOfWeek': serializer.toJson<int>(firstDayOfWeek),
      'notificationsEnabled': serializer.toJson<bool>(notificationsEnabled),
      'hapticsEnabled': serializer.toJson<bool>(hapticsEnabled),
      'biometricJournalLock': serializer.toJson<bool>(biometricJournalLock),
      'journalCloudSyncOptIn': serializer.toJson<bool>(journalCloudSyncOptIn),
      'aiMoodConsentOptIn': serializer.toJson<bool>(aiMoodConsentOptIn),
      'googleCalendarSyncEnabled': serializer.toJson<bool>(
        googleCalendarSyncEnabled,
      ),
      'deviceCalendarSyncEnabled': serializer.toJson<bool>(
        deviceCalendarSyncEnabled,
      ),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  UserSettingsTableData copyWith({
    String? userId,
    String? themeMode,
    String? appLocale,
    String? defaultTranslation,
    double? bibleFontSize,
    double? bibleLineSpacing,
    bool? showVerseNumbers,
    int? firstDayOfWeek,
    bool? notificationsEnabled,
    bool? hapticsEnabled,
    bool? biometricJournalLock,
    bool? journalCloudSyncOptIn,
    bool? aiMoodConsentOptIn,
    bool? googleCalendarSyncEnabled,
    bool? deviceCalendarSyncEnabled,
    int? updatedAt,
  }) => UserSettingsTableData(
    userId: userId ?? this.userId,
    themeMode: themeMode ?? this.themeMode,
    appLocale: appLocale ?? this.appLocale,
    defaultTranslation: defaultTranslation ?? this.defaultTranslation,
    bibleFontSize: bibleFontSize ?? this.bibleFontSize,
    bibleLineSpacing: bibleLineSpacing ?? this.bibleLineSpacing,
    showVerseNumbers: showVerseNumbers ?? this.showVerseNumbers,
    firstDayOfWeek: firstDayOfWeek ?? this.firstDayOfWeek,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
    biometricJournalLock: biometricJournalLock ?? this.biometricJournalLock,
    journalCloudSyncOptIn: journalCloudSyncOptIn ?? this.journalCloudSyncOptIn,
    aiMoodConsentOptIn: aiMoodConsentOptIn ?? this.aiMoodConsentOptIn,
    googleCalendarSyncEnabled:
        googleCalendarSyncEnabled ?? this.googleCalendarSyncEnabled,
    deviceCalendarSyncEnabled:
        deviceCalendarSyncEnabled ?? this.deviceCalendarSyncEnabled,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserSettingsTableData copyWithCompanion(UserSettingsTableCompanion data) {
    return UserSettingsTableData(
      userId: data.userId.present ? data.userId.value : this.userId,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      appLocale: data.appLocale.present ? data.appLocale.value : this.appLocale,
      defaultTranslation: data.defaultTranslation.present
          ? data.defaultTranslation.value
          : this.defaultTranslation,
      bibleFontSize: data.bibleFontSize.present
          ? data.bibleFontSize.value
          : this.bibleFontSize,
      bibleLineSpacing: data.bibleLineSpacing.present
          ? data.bibleLineSpacing.value
          : this.bibleLineSpacing,
      showVerseNumbers: data.showVerseNumbers.present
          ? data.showVerseNumbers.value
          : this.showVerseNumbers,
      firstDayOfWeek: data.firstDayOfWeek.present
          ? data.firstDayOfWeek.value
          : this.firstDayOfWeek,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
      hapticsEnabled: data.hapticsEnabled.present
          ? data.hapticsEnabled.value
          : this.hapticsEnabled,
      biometricJournalLock: data.biometricJournalLock.present
          ? data.biometricJournalLock.value
          : this.biometricJournalLock,
      journalCloudSyncOptIn: data.journalCloudSyncOptIn.present
          ? data.journalCloudSyncOptIn.value
          : this.journalCloudSyncOptIn,
      aiMoodConsentOptIn: data.aiMoodConsentOptIn.present
          ? data.aiMoodConsentOptIn.value
          : this.aiMoodConsentOptIn,
      googleCalendarSyncEnabled: data.googleCalendarSyncEnabled.present
          ? data.googleCalendarSyncEnabled.value
          : this.googleCalendarSyncEnabled,
      deviceCalendarSyncEnabled: data.deviceCalendarSyncEnabled.present
          ? data.deviceCalendarSyncEnabled.value
          : this.deviceCalendarSyncEnabled,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserSettingsTableData(')
          ..write('userId: $userId, ')
          ..write('themeMode: $themeMode, ')
          ..write('appLocale: $appLocale, ')
          ..write('defaultTranslation: $defaultTranslation, ')
          ..write('bibleFontSize: $bibleFontSize, ')
          ..write('bibleLineSpacing: $bibleLineSpacing, ')
          ..write('showVerseNumbers: $showVerseNumbers, ')
          ..write('firstDayOfWeek: $firstDayOfWeek, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('hapticsEnabled: $hapticsEnabled, ')
          ..write('biometricJournalLock: $biometricJournalLock, ')
          ..write('journalCloudSyncOptIn: $journalCloudSyncOptIn, ')
          ..write('aiMoodConsentOptIn: $aiMoodConsentOptIn, ')
          ..write('googleCalendarSyncEnabled: $googleCalendarSyncEnabled, ')
          ..write('deviceCalendarSyncEnabled: $deviceCalendarSyncEnabled, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    themeMode,
    appLocale,
    defaultTranslation,
    bibleFontSize,
    bibleLineSpacing,
    showVerseNumbers,
    firstDayOfWeek,
    notificationsEnabled,
    hapticsEnabled,
    biometricJournalLock,
    journalCloudSyncOptIn,
    aiMoodConsentOptIn,
    googleCalendarSyncEnabled,
    deviceCalendarSyncEnabled,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserSettingsTableData &&
          other.userId == this.userId &&
          other.themeMode == this.themeMode &&
          other.appLocale == this.appLocale &&
          other.defaultTranslation == this.defaultTranslation &&
          other.bibleFontSize == this.bibleFontSize &&
          other.bibleLineSpacing == this.bibleLineSpacing &&
          other.showVerseNumbers == this.showVerseNumbers &&
          other.firstDayOfWeek == this.firstDayOfWeek &&
          other.notificationsEnabled == this.notificationsEnabled &&
          other.hapticsEnabled == this.hapticsEnabled &&
          other.biometricJournalLock == this.biometricJournalLock &&
          other.journalCloudSyncOptIn == this.journalCloudSyncOptIn &&
          other.aiMoodConsentOptIn == this.aiMoodConsentOptIn &&
          other.googleCalendarSyncEnabled == this.googleCalendarSyncEnabled &&
          other.deviceCalendarSyncEnabled == this.deviceCalendarSyncEnabled &&
          other.updatedAt == this.updatedAt);
}

class UserSettingsTableCompanion
    extends UpdateCompanion<UserSettingsTableData> {
  final Value<String> userId;
  final Value<String> themeMode;
  final Value<String> appLocale;
  final Value<String> defaultTranslation;
  final Value<double> bibleFontSize;
  final Value<double> bibleLineSpacing;
  final Value<bool> showVerseNumbers;
  final Value<int> firstDayOfWeek;
  final Value<bool> notificationsEnabled;
  final Value<bool> hapticsEnabled;
  final Value<bool> biometricJournalLock;
  final Value<bool> journalCloudSyncOptIn;
  final Value<bool> aiMoodConsentOptIn;
  final Value<bool> googleCalendarSyncEnabled;
  final Value<bool> deviceCalendarSyncEnabled;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const UserSettingsTableCompanion({
    this.userId = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.appLocale = const Value.absent(),
    this.defaultTranslation = const Value.absent(),
    this.bibleFontSize = const Value.absent(),
    this.bibleLineSpacing = const Value.absent(),
    this.showVerseNumbers = const Value.absent(),
    this.firstDayOfWeek = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.hapticsEnabled = const Value.absent(),
    this.biometricJournalLock = const Value.absent(),
    this.journalCloudSyncOptIn = const Value.absent(),
    this.aiMoodConsentOptIn = const Value.absent(),
    this.googleCalendarSyncEnabled = const Value.absent(),
    this.deviceCalendarSyncEnabled = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserSettingsTableCompanion.insert({
    required String userId,
    this.themeMode = const Value.absent(),
    this.appLocale = const Value.absent(),
    this.defaultTranslation = const Value.absent(),
    this.bibleFontSize = const Value.absent(),
    this.bibleLineSpacing = const Value.absent(),
    this.showVerseNumbers = const Value.absent(),
    this.firstDayOfWeek = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.hapticsEnabled = const Value.absent(),
    this.biometricJournalLock = const Value.absent(),
    this.journalCloudSyncOptIn = const Value.absent(),
    this.aiMoodConsentOptIn = const Value.absent(),
    this.googleCalendarSyncEnabled = const Value.absent(),
    this.deviceCalendarSyncEnabled = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       updatedAt = Value(updatedAt);
  static Insertable<UserSettingsTableData> custom({
    Expression<String>? userId,
    Expression<String>? themeMode,
    Expression<String>? appLocale,
    Expression<String>? defaultTranslation,
    Expression<double>? bibleFontSize,
    Expression<double>? bibleLineSpacing,
    Expression<bool>? showVerseNumbers,
    Expression<int>? firstDayOfWeek,
    Expression<bool>? notificationsEnabled,
    Expression<bool>? hapticsEnabled,
    Expression<bool>? biometricJournalLock,
    Expression<bool>? journalCloudSyncOptIn,
    Expression<bool>? aiMoodConsentOptIn,
    Expression<bool>? googleCalendarSyncEnabled,
    Expression<bool>? deviceCalendarSyncEnabled,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (themeMode != null) 'theme_mode': themeMode,
      if (appLocale != null) 'app_locale': appLocale,
      if (defaultTranslation != null) 'default_translation': defaultTranslation,
      if (bibleFontSize != null) 'bible_font_size': bibleFontSize,
      if (bibleLineSpacing != null) 'bible_line_spacing': bibleLineSpacing,
      if (showVerseNumbers != null) 'show_verse_numbers': showVerseNumbers,
      if (firstDayOfWeek != null) 'first_day_of_week': firstDayOfWeek,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (hapticsEnabled != null) 'haptics_enabled': hapticsEnabled,
      if (biometricJournalLock != null)
        'biometric_journal_lock': biometricJournalLock,
      if (journalCloudSyncOptIn != null)
        'journal_cloud_sync_opt_in': journalCloudSyncOptIn,
      if (aiMoodConsentOptIn != null)
        'ai_mood_consent_opt_in': aiMoodConsentOptIn,
      if (googleCalendarSyncEnabled != null)
        'google_calendar_sync_enabled': googleCalendarSyncEnabled,
      if (deviceCalendarSyncEnabled != null)
        'device_calendar_sync_enabled': deviceCalendarSyncEnabled,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserSettingsTableCompanion copyWith({
    Value<String>? userId,
    Value<String>? themeMode,
    Value<String>? appLocale,
    Value<String>? defaultTranslation,
    Value<double>? bibleFontSize,
    Value<double>? bibleLineSpacing,
    Value<bool>? showVerseNumbers,
    Value<int>? firstDayOfWeek,
    Value<bool>? notificationsEnabled,
    Value<bool>? hapticsEnabled,
    Value<bool>? biometricJournalLock,
    Value<bool>? journalCloudSyncOptIn,
    Value<bool>? aiMoodConsentOptIn,
    Value<bool>? googleCalendarSyncEnabled,
    Value<bool>? deviceCalendarSyncEnabled,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserSettingsTableCompanion(
      userId: userId ?? this.userId,
      themeMode: themeMode ?? this.themeMode,
      appLocale: appLocale ?? this.appLocale,
      defaultTranslation: defaultTranslation ?? this.defaultTranslation,
      bibleFontSize: bibleFontSize ?? this.bibleFontSize,
      bibleLineSpacing: bibleLineSpacing ?? this.bibleLineSpacing,
      showVerseNumbers: showVerseNumbers ?? this.showVerseNumbers,
      firstDayOfWeek: firstDayOfWeek ?? this.firstDayOfWeek,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
      biometricJournalLock: biometricJournalLock ?? this.biometricJournalLock,
      journalCloudSyncOptIn:
          journalCloudSyncOptIn ?? this.journalCloudSyncOptIn,
      aiMoodConsentOptIn: aiMoodConsentOptIn ?? this.aiMoodConsentOptIn,
      googleCalendarSyncEnabled:
          googleCalendarSyncEnabled ?? this.googleCalendarSyncEnabled,
      deviceCalendarSyncEnabled:
          deviceCalendarSyncEnabled ?? this.deviceCalendarSyncEnabled,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (appLocale.present) {
      map['app_locale'] = Variable<String>(appLocale.value);
    }
    if (defaultTranslation.present) {
      map['default_translation'] = Variable<String>(defaultTranslation.value);
    }
    if (bibleFontSize.present) {
      map['bible_font_size'] = Variable<double>(bibleFontSize.value);
    }
    if (bibleLineSpacing.present) {
      map['bible_line_spacing'] = Variable<double>(bibleLineSpacing.value);
    }
    if (showVerseNumbers.present) {
      map['show_verse_numbers'] = Variable<bool>(showVerseNumbers.value);
    }
    if (firstDayOfWeek.present) {
      map['first_day_of_week'] = Variable<int>(firstDayOfWeek.value);
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<bool>(notificationsEnabled.value);
    }
    if (hapticsEnabled.present) {
      map['haptics_enabled'] = Variable<bool>(hapticsEnabled.value);
    }
    if (biometricJournalLock.present) {
      map['biometric_journal_lock'] = Variable<bool>(
        biometricJournalLock.value,
      );
    }
    if (journalCloudSyncOptIn.present) {
      map['journal_cloud_sync_opt_in'] = Variable<bool>(
        journalCloudSyncOptIn.value,
      );
    }
    if (aiMoodConsentOptIn.present) {
      map['ai_mood_consent_opt_in'] = Variable<bool>(aiMoodConsentOptIn.value);
    }
    if (googleCalendarSyncEnabled.present) {
      map['google_calendar_sync_enabled'] = Variable<bool>(
        googleCalendarSyncEnabled.value,
      );
    }
    if (deviceCalendarSyncEnabled.present) {
      map['device_calendar_sync_enabled'] = Variable<bool>(
        deviceCalendarSyncEnabled.value,
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserSettingsTableCompanion(')
          ..write('userId: $userId, ')
          ..write('themeMode: $themeMode, ')
          ..write('appLocale: $appLocale, ')
          ..write('defaultTranslation: $defaultTranslation, ')
          ..write('bibleFontSize: $bibleFontSize, ')
          ..write('bibleLineSpacing: $bibleLineSpacing, ')
          ..write('showVerseNumbers: $showVerseNumbers, ')
          ..write('firstDayOfWeek: $firstDayOfWeek, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('hapticsEnabled: $hapticsEnabled, ')
          ..write('biometricJournalLock: $biometricJournalLock, ')
          ..write('journalCloudSyncOptIn: $journalCloudSyncOptIn, ')
          ..write('aiMoodConsentOptIn: $aiMoodConsentOptIn, ')
          ..write('googleCalendarSyncEnabled: $googleCalendarSyncEnabled, ')
          ..write('deviceCalendarSyncEnabled: $deviceCalendarSyncEnabled, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrayersTable extends Prayers with TableInfo<$PrayersTable, Prayer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrayersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverUpdatedAtMeta = const VerificationMeta(
    'serverUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> serverUpdatedAt = GeneratedColumn<int>(
    'server_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_upsert'),
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _timeOfDayMinutesMeta = const VerificationMeta(
    'timeOfDayMinutes',
  );
  @override
  late final GeneratedColumn<int> timeOfDayMinutes = GeneratedColumn<int>(
    'time_of_day_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recurrenceRuleMeta = const VerificationMeta(
    'recurrenceRule',
  );
  @override
  late final GeneratedColumn<String> recurrenceRule = GeneratedColumn<String>(
    'recurrence_rule',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('daily'),
  );
  static const VerificationMeta _recurrenceEndDateIsoMeta =
      const VerificationMeta('recurrenceEndDateIso');
  @override
  late final GeneratedColumn<String> recurrenceEndDateIso =
      GeneratedColumn<String>(
        'recurrence_end_date_iso',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _reminderMinutesBeforeMeta =
      const VerificationMeta('reminderMinutesBefore');
  @override
  late final GeneratedColumn<int> reminderMinutesBefore = GeneratedColumn<int>(
    'reminder_minutes_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _soundKeyMeta = const VerificationMeta(
    'soundKey',
  );
  @override
  late final GeneratedColumn<String> soundKey = GeneratedColumn<String>(
    'sound_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('gentle_chime'),
  );
  static const VerificationMeta _reminderEnabledMeta = const VerificationMeta(
    'reminderEnabled',
  );
  @override
  late final GeneratedColumn<bool> reminderEnabled = GeneratedColumn<bool>(
    'reminder_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reminder_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    title,
    description,
    timeOfDayMinutes,
    recurrenceRule,
    recurrenceEndDateIso,
    reminderMinutesBefore,
    soundKey,
    reminderEnabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prayers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Prayer> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('server_updated_at')) {
      context.handle(
        _serverUpdatedAtMeta,
        serverUpdatedAt.isAcceptableOrUnknown(
          data['server_updated_at']!,
          _serverUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('time_of_day_minutes')) {
      context.handle(
        _timeOfDayMinutesMeta,
        timeOfDayMinutes.isAcceptableOrUnknown(
          data['time_of_day_minutes']!,
          _timeOfDayMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timeOfDayMinutesMeta);
    }
    if (data.containsKey('recurrence_rule')) {
      context.handle(
        _recurrenceRuleMeta,
        recurrenceRule.isAcceptableOrUnknown(
          data['recurrence_rule']!,
          _recurrenceRuleMeta,
        ),
      );
    }
    if (data.containsKey('recurrence_end_date_iso')) {
      context.handle(
        _recurrenceEndDateIsoMeta,
        recurrenceEndDateIso.isAcceptableOrUnknown(
          data['recurrence_end_date_iso']!,
          _recurrenceEndDateIsoMeta,
        ),
      );
    }
    if (data.containsKey('reminder_minutes_before')) {
      context.handle(
        _reminderMinutesBeforeMeta,
        reminderMinutesBefore.isAcceptableOrUnknown(
          data['reminder_minutes_before']!,
          _reminderMinutesBeforeMeta,
        ),
      );
    }
    if (data.containsKey('sound_key')) {
      context.handle(
        _soundKeyMeta,
        soundKey.isAcceptableOrUnknown(data['sound_key']!, _soundKeyMeta),
      );
    }
    if (data.containsKey('reminder_enabled')) {
      context.handle(
        _reminderEnabledMeta,
        reminderEnabled.isAcceptableOrUnknown(
          data['reminder_enabled']!,
          _reminderEnabledMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Prayer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Prayer(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      serverUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      timeOfDayMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}time_of_day_minutes'],
      )!,
      recurrenceRule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recurrence_rule'],
      )!,
      recurrenceEndDateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recurrence_end_date_iso'],
      ),
      reminderMinutesBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_minutes_before'],
      )!,
      soundKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sound_key'],
      )!,
      reminderEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reminder_enabled'],
      )!,
    );
  }

  @override
  $PrayersTable createAlias(String alias) {
    return $PrayersTable(attachedDatabase, alias);
  }
}

class Prayer extends DataClass implements Insertable<Prayer> {
  final String id;
  final String userId;
  final int createdAt;
  final int updatedAt;
  final int? serverUpdatedAt;
  final int? deletedAt;
  final String syncStatus;
  final int schemaVersion;
  final String title;
  final String description;
  final int timeOfDayMinutes;
  final String recurrenceRule;
  final String? recurrenceEndDateIso;
  final int reminderMinutesBefore;
  final String soundKey;
  final bool reminderEnabled;
  const Prayer({
    required this.id,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.serverUpdatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.schemaVersion,
    required this.title,
    required this.description,
    required this.timeOfDayMinutes,
    required this.recurrenceRule,
    this.recurrenceEndDateIso,
    required this.reminderMinutesBefore,
    required this.soundKey,
    required this.reminderEnabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || serverUpdatedAt != null) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['time_of_day_minutes'] = Variable<int>(timeOfDayMinutes);
    map['recurrence_rule'] = Variable<String>(recurrenceRule);
    if (!nullToAbsent || recurrenceEndDateIso != null) {
      map['recurrence_end_date_iso'] = Variable<String>(recurrenceEndDateIso);
    }
    map['reminder_minutes_before'] = Variable<int>(reminderMinutesBefore);
    map['sound_key'] = Variable<String>(soundKey);
    map['reminder_enabled'] = Variable<bool>(reminderEnabled);
    return map;
  }

  PrayersCompanion toCompanion(bool nullToAbsent) {
    return PrayersCompanion(
      id: Value(id),
      userId: Value(userId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      serverUpdatedAt: serverUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      schemaVersion: Value(schemaVersion),
      title: Value(title),
      description: Value(description),
      timeOfDayMinutes: Value(timeOfDayMinutes),
      recurrenceRule: Value(recurrenceRule),
      recurrenceEndDateIso: recurrenceEndDateIso == null && nullToAbsent
          ? const Value.absent()
          : Value(recurrenceEndDateIso),
      reminderMinutesBefore: Value(reminderMinutesBefore),
      soundKey: Value(soundKey),
      reminderEnabled: Value(reminderEnabled),
    );
  }

  factory Prayer.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Prayer(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      serverUpdatedAt: serializer.fromJson<int?>(json['serverUpdatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      timeOfDayMinutes: serializer.fromJson<int>(json['timeOfDayMinutes']),
      recurrenceRule: serializer.fromJson<String>(json['recurrenceRule']),
      recurrenceEndDateIso: serializer.fromJson<String?>(
        json['recurrenceEndDateIso'],
      ),
      reminderMinutesBefore: serializer.fromJson<int>(
        json['reminderMinutesBefore'],
      ),
      soundKey: serializer.fromJson<String>(json['soundKey']),
      reminderEnabled: serializer.fromJson<bool>(json['reminderEnabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'serverUpdatedAt': serializer.toJson<int?>(serverUpdatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'timeOfDayMinutes': serializer.toJson<int>(timeOfDayMinutes),
      'recurrenceRule': serializer.toJson<String>(recurrenceRule),
      'recurrenceEndDateIso': serializer.toJson<String?>(recurrenceEndDateIso),
      'reminderMinutesBefore': serializer.toJson<int>(reminderMinutesBefore),
      'soundKey': serializer.toJson<String>(soundKey),
      'reminderEnabled': serializer.toJson<bool>(reminderEnabled),
    };
  }

  Prayer copyWith({
    String? id,
    String? userId,
    int? createdAt,
    int? updatedAt,
    Value<int?> serverUpdatedAt = const Value.absent(),
    Value<int?> deletedAt = const Value.absent(),
    String? syncStatus,
    int? schemaVersion,
    String? title,
    String? description,
    int? timeOfDayMinutes,
    String? recurrenceRule,
    Value<String?> recurrenceEndDateIso = const Value.absent(),
    int? reminderMinutesBefore,
    String? soundKey,
    bool? reminderEnabled,
  }) => Prayer(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    serverUpdatedAt: serverUpdatedAt.present
        ? serverUpdatedAt.value
        : this.serverUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    title: title ?? this.title,
    description: description ?? this.description,
    timeOfDayMinutes: timeOfDayMinutes ?? this.timeOfDayMinutes,
    recurrenceRule: recurrenceRule ?? this.recurrenceRule,
    recurrenceEndDateIso: recurrenceEndDateIso.present
        ? recurrenceEndDateIso.value
        : this.recurrenceEndDateIso,
    reminderMinutesBefore: reminderMinutesBefore ?? this.reminderMinutesBefore,
    soundKey: soundKey ?? this.soundKey,
    reminderEnabled: reminderEnabled ?? this.reminderEnabled,
  );
  Prayer copyWithCompanion(PrayersCompanion data) {
    return Prayer(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      serverUpdatedAt: data.serverUpdatedAt.present
          ? data.serverUpdatedAt.value
          : this.serverUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      timeOfDayMinutes: data.timeOfDayMinutes.present
          ? data.timeOfDayMinutes.value
          : this.timeOfDayMinutes,
      recurrenceRule: data.recurrenceRule.present
          ? data.recurrenceRule.value
          : this.recurrenceRule,
      recurrenceEndDateIso: data.recurrenceEndDateIso.present
          ? data.recurrenceEndDateIso.value
          : this.recurrenceEndDateIso,
      reminderMinutesBefore: data.reminderMinutesBefore.present
          ? data.reminderMinutesBefore.value
          : this.reminderMinutesBefore,
      soundKey: data.soundKey.present ? data.soundKey.value : this.soundKey,
      reminderEnabled: data.reminderEnabled.present
          ? data.reminderEnabled.value
          : this.reminderEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Prayer(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('timeOfDayMinutes: $timeOfDayMinutes, ')
          ..write('recurrenceRule: $recurrenceRule, ')
          ..write('recurrenceEndDateIso: $recurrenceEndDateIso, ')
          ..write('reminderMinutesBefore: $reminderMinutesBefore, ')
          ..write('soundKey: $soundKey, ')
          ..write('reminderEnabled: $reminderEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    title,
    description,
    timeOfDayMinutes,
    recurrenceRule,
    recurrenceEndDateIso,
    reminderMinutesBefore,
    soundKey,
    reminderEnabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Prayer &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.serverUpdatedAt == this.serverUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.schemaVersion == this.schemaVersion &&
          other.title == this.title &&
          other.description == this.description &&
          other.timeOfDayMinutes == this.timeOfDayMinutes &&
          other.recurrenceRule == this.recurrenceRule &&
          other.recurrenceEndDateIso == this.recurrenceEndDateIso &&
          other.reminderMinutesBefore == this.reminderMinutesBefore &&
          other.soundKey == this.soundKey &&
          other.reminderEnabled == this.reminderEnabled);
}

class PrayersCompanion extends UpdateCompanion<Prayer> {
  final Value<String> id;
  final Value<String> userId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> serverUpdatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> schemaVersion;
  final Value<String> title;
  final Value<String> description;
  final Value<int> timeOfDayMinutes;
  final Value<String> recurrenceRule;
  final Value<String?> recurrenceEndDateIso;
  final Value<int> reminderMinutesBefore;
  final Value<String> soundKey;
  final Value<bool> reminderEnabled;
  final Value<int> rowid;
  const PrayersCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.timeOfDayMinutes = const Value.absent(),
    this.recurrenceRule = const Value.absent(),
    this.recurrenceEndDateIso = const Value.absent(),
    this.reminderMinutesBefore = const Value.absent(),
    this.soundKey = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrayersCompanion.insert({
    required String id,
    required String userId,
    required int createdAt,
    required int updatedAt,
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    required int timeOfDayMinutes,
    this.recurrenceRule = const Value.absent(),
    this.recurrenceEndDateIso = const Value.absent(),
    this.reminderMinutesBefore = const Value.absent(),
    this.soundKey = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       title = Value(title),
       timeOfDayMinutes = Value(timeOfDayMinutes);
  static Insertable<Prayer> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? serverUpdatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? schemaVersion,
    Expression<String>? title,
    Expression<String>? description,
    Expression<int>? timeOfDayMinutes,
    Expression<String>? recurrenceRule,
    Expression<String>? recurrenceEndDateIso,
    Expression<int>? reminderMinutesBefore,
    Expression<String>? soundKey,
    Expression<bool>? reminderEnabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (serverUpdatedAt != null) 'server_updated_at': serverUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (timeOfDayMinutes != null) 'time_of_day_minutes': timeOfDayMinutes,
      if (recurrenceRule != null) 'recurrence_rule': recurrenceRule,
      if (recurrenceEndDateIso != null)
        'recurrence_end_date_iso': recurrenceEndDateIso,
      if (reminderMinutesBefore != null)
        'reminder_minutes_before': reminderMinutesBefore,
      if (soundKey != null) 'sound_key': soundKey,
      if (reminderEnabled != null) 'reminder_enabled': reminderEnabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrayersCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? serverUpdatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? schemaVersion,
    Value<String>? title,
    Value<String>? description,
    Value<int>? timeOfDayMinutes,
    Value<String>? recurrenceRule,
    Value<String?>? recurrenceEndDateIso,
    Value<int>? reminderMinutesBefore,
    Value<String>? soundKey,
    Value<bool>? reminderEnabled,
    Value<int>? rowid,
  }) {
    return PrayersCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      serverUpdatedAt: serverUpdatedAt ?? this.serverUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      title: title ?? this.title,
      description: description ?? this.description,
      timeOfDayMinutes: timeOfDayMinutes ?? this.timeOfDayMinutes,
      recurrenceRule: recurrenceRule ?? this.recurrenceRule,
      recurrenceEndDateIso: recurrenceEndDateIso ?? this.recurrenceEndDateIso,
      reminderMinutesBefore:
          reminderMinutesBefore ?? this.reminderMinutesBefore,
      soundKey: soundKey ?? this.soundKey,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (serverUpdatedAt.present) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (timeOfDayMinutes.present) {
      map['time_of_day_minutes'] = Variable<int>(timeOfDayMinutes.value);
    }
    if (recurrenceRule.present) {
      map['recurrence_rule'] = Variable<String>(recurrenceRule.value);
    }
    if (recurrenceEndDateIso.present) {
      map['recurrence_end_date_iso'] = Variable<String>(
        recurrenceEndDateIso.value,
      );
    }
    if (reminderMinutesBefore.present) {
      map['reminder_minutes_before'] = Variable<int>(
        reminderMinutesBefore.value,
      );
    }
    if (soundKey.present) {
      map['sound_key'] = Variable<String>(soundKey.value);
    }
    if (reminderEnabled.present) {
      map['reminder_enabled'] = Variable<bool>(reminderEnabled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrayersCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('timeOfDayMinutes: $timeOfDayMinutes, ')
          ..write('recurrenceRule: $recurrenceRule, ')
          ..write('recurrenceEndDateIso: $recurrenceEndDateIso, ')
          ..write('reminderMinutesBefore: $reminderMinutesBefore, ')
          ..write('soundKey: $soundKey, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrayerExceptionsTable extends PrayerExceptions
    with TableInfo<$PrayerExceptionsTable, PrayerException> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrayerExceptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverUpdatedAtMeta = const VerificationMeta(
    'serverUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> serverUpdatedAt = GeneratedColumn<int>(
    'server_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_upsert'),
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _prayerIdMeta = const VerificationMeta(
    'prayerId',
  );
  @override
  late final GeneratedColumn<String> prayerId = GeneratedColumn<String>(
    'prayer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateIsoMeta = const VerificationMeta(
    'dateIso',
  );
  @override
  late final GeneratedColumn<String> dateIso = GeneratedColumn<String>(
    'date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSkippedMeta = const VerificationMeta(
    'isSkipped',
  );
  @override
  late final GeneratedColumn<bool> isSkipped = GeneratedColumn<bool>(
    'is_skipped',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_skipped" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _overrideTimeMinutesMeta =
      const VerificationMeta('overrideTimeMinutes');
  @override
  late final GeneratedColumn<int> overrideTimeMinutes = GeneratedColumn<int>(
    'override_time_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _overrideTitleMeta = const VerificationMeta(
    'overrideTitle',
  );
  @override
  late final GeneratedColumn<String> overrideTitle = GeneratedColumn<String>(
    'override_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    prayerId,
    dateIso,
    isSkipped,
    overrideTimeMinutes,
    overrideTitle,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prayer_exceptions';
  @override
  VerificationContext validateIntegrity(
    Insertable<PrayerException> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('server_updated_at')) {
      context.handle(
        _serverUpdatedAtMeta,
        serverUpdatedAt.isAcceptableOrUnknown(
          data['server_updated_at']!,
          _serverUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('prayer_id')) {
      context.handle(
        _prayerIdMeta,
        prayerId.isAcceptableOrUnknown(data['prayer_id']!, _prayerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_prayerIdMeta);
    }
    if (data.containsKey('date_iso')) {
      context.handle(
        _dateIsoMeta,
        dateIso.isAcceptableOrUnknown(data['date_iso']!, _dateIsoMeta),
      );
    } else if (isInserting) {
      context.missing(_dateIsoMeta);
    }
    if (data.containsKey('is_skipped')) {
      context.handle(
        _isSkippedMeta,
        isSkipped.isAcceptableOrUnknown(data['is_skipped']!, _isSkippedMeta),
      );
    }
    if (data.containsKey('override_time_minutes')) {
      context.handle(
        _overrideTimeMinutesMeta,
        overrideTimeMinutes.isAcceptableOrUnknown(
          data['override_time_minutes']!,
          _overrideTimeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('override_title')) {
      context.handle(
        _overrideTitleMeta,
        overrideTitle.isAcceptableOrUnknown(
          data['override_title']!,
          _overrideTitleMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PrayerException map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PrayerException(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      serverUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      prayerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prayer_id'],
      )!,
      dateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_iso'],
      )!,
      isSkipped: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_skipped'],
      )!,
      overrideTimeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}override_time_minutes'],
      ),
      overrideTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}override_title'],
      ),
    );
  }

  @override
  $PrayerExceptionsTable createAlias(String alias) {
    return $PrayerExceptionsTable(attachedDatabase, alias);
  }
}

class PrayerException extends DataClass implements Insertable<PrayerException> {
  final String id;
  final String userId;
  final int createdAt;
  final int updatedAt;
  final int? serverUpdatedAt;
  final int? deletedAt;
  final String syncStatus;
  final int schemaVersion;
  final String prayerId;
  final String dateIso;
  final bool isSkipped;
  final int? overrideTimeMinutes;
  final String? overrideTitle;
  const PrayerException({
    required this.id,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.serverUpdatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.schemaVersion,
    required this.prayerId,
    required this.dateIso,
    required this.isSkipped,
    this.overrideTimeMinutes,
    this.overrideTitle,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || serverUpdatedAt != null) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['prayer_id'] = Variable<String>(prayerId);
    map['date_iso'] = Variable<String>(dateIso);
    map['is_skipped'] = Variable<bool>(isSkipped);
    if (!nullToAbsent || overrideTimeMinutes != null) {
      map['override_time_minutes'] = Variable<int>(overrideTimeMinutes);
    }
    if (!nullToAbsent || overrideTitle != null) {
      map['override_title'] = Variable<String>(overrideTitle);
    }
    return map;
  }

  PrayerExceptionsCompanion toCompanion(bool nullToAbsent) {
    return PrayerExceptionsCompanion(
      id: Value(id),
      userId: Value(userId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      serverUpdatedAt: serverUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      schemaVersion: Value(schemaVersion),
      prayerId: Value(prayerId),
      dateIso: Value(dateIso),
      isSkipped: Value(isSkipped),
      overrideTimeMinutes: overrideTimeMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(overrideTimeMinutes),
      overrideTitle: overrideTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(overrideTitle),
    );
  }

  factory PrayerException.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PrayerException(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      serverUpdatedAt: serializer.fromJson<int?>(json['serverUpdatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      prayerId: serializer.fromJson<String>(json['prayerId']),
      dateIso: serializer.fromJson<String>(json['dateIso']),
      isSkipped: serializer.fromJson<bool>(json['isSkipped']),
      overrideTimeMinutes: serializer.fromJson<int?>(
        json['overrideTimeMinutes'],
      ),
      overrideTitle: serializer.fromJson<String?>(json['overrideTitle']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'serverUpdatedAt': serializer.toJson<int?>(serverUpdatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'prayerId': serializer.toJson<String>(prayerId),
      'dateIso': serializer.toJson<String>(dateIso),
      'isSkipped': serializer.toJson<bool>(isSkipped),
      'overrideTimeMinutes': serializer.toJson<int?>(overrideTimeMinutes),
      'overrideTitle': serializer.toJson<String?>(overrideTitle),
    };
  }

  PrayerException copyWith({
    String? id,
    String? userId,
    int? createdAt,
    int? updatedAt,
    Value<int?> serverUpdatedAt = const Value.absent(),
    Value<int?> deletedAt = const Value.absent(),
    String? syncStatus,
    int? schemaVersion,
    String? prayerId,
    String? dateIso,
    bool? isSkipped,
    Value<int?> overrideTimeMinutes = const Value.absent(),
    Value<String?> overrideTitle = const Value.absent(),
  }) => PrayerException(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    serverUpdatedAt: serverUpdatedAt.present
        ? serverUpdatedAt.value
        : this.serverUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    prayerId: prayerId ?? this.prayerId,
    dateIso: dateIso ?? this.dateIso,
    isSkipped: isSkipped ?? this.isSkipped,
    overrideTimeMinutes: overrideTimeMinutes.present
        ? overrideTimeMinutes.value
        : this.overrideTimeMinutes,
    overrideTitle: overrideTitle.present
        ? overrideTitle.value
        : this.overrideTitle,
  );
  PrayerException copyWithCompanion(PrayerExceptionsCompanion data) {
    return PrayerException(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      serverUpdatedAt: data.serverUpdatedAt.present
          ? data.serverUpdatedAt.value
          : this.serverUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      prayerId: data.prayerId.present ? data.prayerId.value : this.prayerId,
      dateIso: data.dateIso.present ? data.dateIso.value : this.dateIso,
      isSkipped: data.isSkipped.present ? data.isSkipped.value : this.isSkipped,
      overrideTimeMinutes: data.overrideTimeMinutes.present
          ? data.overrideTimeMinutes.value
          : this.overrideTimeMinutes,
      overrideTitle: data.overrideTitle.present
          ? data.overrideTitle.value
          : this.overrideTitle,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PrayerException(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('prayerId: $prayerId, ')
          ..write('dateIso: $dateIso, ')
          ..write('isSkipped: $isSkipped, ')
          ..write('overrideTimeMinutes: $overrideTimeMinutes, ')
          ..write('overrideTitle: $overrideTitle')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    prayerId,
    dateIso,
    isSkipped,
    overrideTimeMinutes,
    overrideTitle,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrayerException &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.serverUpdatedAt == this.serverUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.schemaVersion == this.schemaVersion &&
          other.prayerId == this.prayerId &&
          other.dateIso == this.dateIso &&
          other.isSkipped == this.isSkipped &&
          other.overrideTimeMinutes == this.overrideTimeMinutes &&
          other.overrideTitle == this.overrideTitle);
}

class PrayerExceptionsCompanion extends UpdateCompanion<PrayerException> {
  final Value<String> id;
  final Value<String> userId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> serverUpdatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> schemaVersion;
  final Value<String> prayerId;
  final Value<String> dateIso;
  final Value<bool> isSkipped;
  final Value<int?> overrideTimeMinutes;
  final Value<String?> overrideTitle;
  final Value<int> rowid;
  const PrayerExceptionsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.prayerId = const Value.absent(),
    this.dateIso = const Value.absent(),
    this.isSkipped = const Value.absent(),
    this.overrideTimeMinutes = const Value.absent(),
    this.overrideTitle = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrayerExceptionsCompanion.insert({
    required String id,
    required String userId,
    required int createdAt,
    required int updatedAt,
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    required String prayerId,
    required String dateIso,
    this.isSkipped = const Value.absent(),
    this.overrideTimeMinutes = const Value.absent(),
    this.overrideTitle = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       prayerId = Value(prayerId),
       dateIso = Value(dateIso);
  static Insertable<PrayerException> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? serverUpdatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? schemaVersion,
    Expression<String>? prayerId,
    Expression<String>? dateIso,
    Expression<bool>? isSkipped,
    Expression<int>? overrideTimeMinutes,
    Expression<String>? overrideTitle,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (serverUpdatedAt != null) 'server_updated_at': serverUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (prayerId != null) 'prayer_id': prayerId,
      if (dateIso != null) 'date_iso': dateIso,
      if (isSkipped != null) 'is_skipped': isSkipped,
      if (overrideTimeMinutes != null)
        'override_time_minutes': overrideTimeMinutes,
      if (overrideTitle != null) 'override_title': overrideTitle,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrayerExceptionsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? serverUpdatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? schemaVersion,
    Value<String>? prayerId,
    Value<String>? dateIso,
    Value<bool>? isSkipped,
    Value<int?>? overrideTimeMinutes,
    Value<String?>? overrideTitle,
    Value<int>? rowid,
  }) {
    return PrayerExceptionsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      serverUpdatedAt: serverUpdatedAt ?? this.serverUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      prayerId: prayerId ?? this.prayerId,
      dateIso: dateIso ?? this.dateIso,
      isSkipped: isSkipped ?? this.isSkipped,
      overrideTimeMinutes: overrideTimeMinutes ?? this.overrideTimeMinutes,
      overrideTitle: overrideTitle ?? this.overrideTitle,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (serverUpdatedAt.present) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (prayerId.present) {
      map['prayer_id'] = Variable<String>(prayerId.value);
    }
    if (dateIso.present) {
      map['date_iso'] = Variable<String>(dateIso.value);
    }
    if (isSkipped.present) {
      map['is_skipped'] = Variable<bool>(isSkipped.value);
    }
    if (overrideTimeMinutes.present) {
      map['override_time_minutes'] = Variable<int>(overrideTimeMinutes.value);
    }
    if (overrideTitle.present) {
      map['override_title'] = Variable<String>(overrideTitle.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrayerExceptionsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('prayerId: $prayerId, ')
          ..write('dateIso: $dateIso, ')
          ..write('isSkipped: $isSkipped, ')
          ..write('overrideTimeMinutes: $overrideTimeMinutes, ')
          ..write('overrideTitle: $overrideTitle, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrayerCompletionsTable extends PrayerCompletions
    with TableInfo<$PrayerCompletionsTable, PrayerCompletion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrayerCompletionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverUpdatedAtMeta = const VerificationMeta(
    'serverUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> serverUpdatedAt = GeneratedColumn<int>(
    'server_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_upsert'),
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _prayerIdMeta = const VerificationMeta(
    'prayerId',
  );
  @override
  late final GeneratedColumn<String> prayerId = GeneratedColumn<String>(
    'prayer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateIsoMeta = const VerificationMeta(
    'dateIso',
  );
  @override
  late final GeneratedColumn<String> dateIso = GeneratedColumn<String>(
    'date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<int> completedAt = GeneratedColumn<int>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    prayerId,
    dateIso,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prayer_completions';
  @override
  VerificationContext validateIntegrity(
    Insertable<PrayerCompletion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('server_updated_at')) {
      context.handle(
        _serverUpdatedAtMeta,
        serverUpdatedAt.isAcceptableOrUnknown(
          data['server_updated_at']!,
          _serverUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('prayer_id')) {
      context.handle(
        _prayerIdMeta,
        prayerId.isAcceptableOrUnknown(data['prayer_id']!, _prayerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_prayerIdMeta);
    }
    if (data.containsKey('date_iso')) {
      context.handle(
        _dateIsoMeta,
        dateIso.isAcceptableOrUnknown(data['date_iso']!, _dateIsoMeta),
      );
    } else if (isInserting) {
      context.missing(_dateIsoMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PrayerCompletion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PrayerCompletion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      serverUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      prayerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prayer_id'],
      )!,
      dateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_iso'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_at'],
      )!,
    );
  }

  @override
  $PrayerCompletionsTable createAlias(String alias) {
    return $PrayerCompletionsTable(attachedDatabase, alias);
  }
}

class PrayerCompletion extends DataClass
    implements Insertable<PrayerCompletion> {
  final String id;
  final String userId;
  final int createdAt;
  final int updatedAt;
  final int? serverUpdatedAt;
  final int? deletedAt;
  final String syncStatus;
  final int schemaVersion;
  final String prayerId;
  final String dateIso;
  final int completedAt;
  const PrayerCompletion({
    required this.id,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.serverUpdatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.schemaVersion,
    required this.prayerId,
    required this.dateIso,
    required this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || serverUpdatedAt != null) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['prayer_id'] = Variable<String>(prayerId);
    map['date_iso'] = Variable<String>(dateIso);
    map['completed_at'] = Variable<int>(completedAt);
    return map;
  }

  PrayerCompletionsCompanion toCompanion(bool nullToAbsent) {
    return PrayerCompletionsCompanion(
      id: Value(id),
      userId: Value(userId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      serverUpdatedAt: serverUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      schemaVersion: Value(schemaVersion),
      prayerId: Value(prayerId),
      dateIso: Value(dateIso),
      completedAt: Value(completedAt),
    );
  }

  factory PrayerCompletion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PrayerCompletion(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      serverUpdatedAt: serializer.fromJson<int?>(json['serverUpdatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      prayerId: serializer.fromJson<String>(json['prayerId']),
      dateIso: serializer.fromJson<String>(json['dateIso']),
      completedAt: serializer.fromJson<int>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'serverUpdatedAt': serializer.toJson<int?>(serverUpdatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'prayerId': serializer.toJson<String>(prayerId),
      'dateIso': serializer.toJson<String>(dateIso),
      'completedAt': serializer.toJson<int>(completedAt),
    };
  }

  PrayerCompletion copyWith({
    String? id,
    String? userId,
    int? createdAt,
    int? updatedAt,
    Value<int?> serverUpdatedAt = const Value.absent(),
    Value<int?> deletedAt = const Value.absent(),
    String? syncStatus,
    int? schemaVersion,
    String? prayerId,
    String? dateIso,
    int? completedAt,
  }) => PrayerCompletion(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    serverUpdatedAt: serverUpdatedAt.present
        ? serverUpdatedAt.value
        : this.serverUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    prayerId: prayerId ?? this.prayerId,
    dateIso: dateIso ?? this.dateIso,
    completedAt: completedAt ?? this.completedAt,
  );
  PrayerCompletion copyWithCompanion(PrayerCompletionsCompanion data) {
    return PrayerCompletion(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      serverUpdatedAt: data.serverUpdatedAt.present
          ? data.serverUpdatedAt.value
          : this.serverUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      prayerId: data.prayerId.present ? data.prayerId.value : this.prayerId,
      dateIso: data.dateIso.present ? data.dateIso.value : this.dateIso,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PrayerCompletion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('prayerId: $prayerId, ')
          ..write('dateIso: $dateIso, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    prayerId,
    dateIso,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrayerCompletion &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.serverUpdatedAt == this.serverUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.schemaVersion == this.schemaVersion &&
          other.prayerId == this.prayerId &&
          other.dateIso == this.dateIso &&
          other.completedAt == this.completedAt);
}

class PrayerCompletionsCompanion extends UpdateCompanion<PrayerCompletion> {
  final Value<String> id;
  final Value<String> userId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> serverUpdatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> schemaVersion;
  final Value<String> prayerId;
  final Value<String> dateIso;
  final Value<int> completedAt;
  final Value<int> rowid;
  const PrayerCompletionsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.prayerId = const Value.absent(),
    this.dateIso = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrayerCompletionsCompanion.insert({
    required String id,
    required String userId,
    required int createdAt,
    required int updatedAt,
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    required String prayerId,
    required String dateIso,
    required int completedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       prayerId = Value(prayerId),
       dateIso = Value(dateIso),
       completedAt = Value(completedAt);
  static Insertable<PrayerCompletion> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? serverUpdatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? schemaVersion,
    Expression<String>? prayerId,
    Expression<String>? dateIso,
    Expression<int>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (serverUpdatedAt != null) 'server_updated_at': serverUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (prayerId != null) 'prayer_id': prayerId,
      if (dateIso != null) 'date_iso': dateIso,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrayerCompletionsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? serverUpdatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? schemaVersion,
    Value<String>? prayerId,
    Value<String>? dateIso,
    Value<int>? completedAt,
    Value<int>? rowid,
  }) {
    return PrayerCompletionsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      serverUpdatedAt: serverUpdatedAt ?? this.serverUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      prayerId: prayerId ?? this.prayerId,
      dateIso: dateIso ?? this.dateIso,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (serverUpdatedAt.present) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (prayerId.present) {
      map['prayer_id'] = Variable<String>(prayerId.value);
    }
    if (dateIso.present) {
      map['date_iso'] = Variable<String>(dateIso.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<int>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrayerCompletionsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('prayerId: $prayerId, ')
          ..write('dateIso: $dateIso, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FastingPlansTable extends FastingPlans
    with TableInfo<$FastingPlansTable, FastingPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FastingPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverUpdatedAtMeta = const VerificationMeta(
    'serverUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> serverUpdatedAt = GeneratedColumn<int>(
    'server_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_upsert'),
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fastingTypeMeta = const VerificationMeta(
    'fastingType',
  );
  @override
  late final GeneratedColumn<String> fastingType = GeneratedColumn<String>(
    'fasting_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _themeKeyMeta = const VerificationMeta(
    'themeKey',
  );
  @override
  late final GeneratedColumn<String> themeKey = GeneratedColumn<String>(
    'theme_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startDateIsoMeta = const VerificationMeta(
    'startDateIso',
  );
  @override
  late final GeneratedColumn<String> startDateIso = GeneratedColumn<String>(
    'start_date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateIsoMeta = const VerificationMeta(
    'endDateIso',
  );
  @override
  late final GeneratedColumn<String> endDateIso = GeneratedColumn<String>(
    'end_date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reminderTimesJsonMeta = const VerificationMeta(
    'reminderTimesJson',
  );
  @override
  late final GeneratedColumn<String> reminderTimesJson =
      GeneratedColumn<String>(
        'reminder_times_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    title,
    fastingType,
    themeKey,
    startDateIso,
    endDateIso,
    reminderTimesJson,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fasting_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<FastingPlan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('server_updated_at')) {
      context.handle(
        _serverUpdatedAtMeta,
        serverUpdatedAt.isAcceptableOrUnknown(
          data['server_updated_at']!,
          _serverUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('fasting_type')) {
      context.handle(
        _fastingTypeMeta,
        fastingType.isAcceptableOrUnknown(
          data['fasting_type']!,
          _fastingTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fastingTypeMeta);
    }
    if (data.containsKey('theme_key')) {
      context.handle(
        _themeKeyMeta,
        themeKey.isAcceptableOrUnknown(data['theme_key']!, _themeKeyMeta),
      );
    }
    if (data.containsKey('start_date_iso')) {
      context.handle(
        _startDateIsoMeta,
        startDateIso.isAcceptableOrUnknown(
          data['start_date_iso']!,
          _startDateIsoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startDateIsoMeta);
    }
    if (data.containsKey('end_date_iso')) {
      context.handle(
        _endDateIsoMeta,
        endDateIso.isAcceptableOrUnknown(
          data['end_date_iso']!,
          _endDateIsoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_endDateIsoMeta);
    }
    if (data.containsKey('reminder_times_json')) {
      context.handle(
        _reminderTimesJsonMeta,
        reminderTimesJson.isAcceptableOrUnknown(
          data['reminder_times_json']!,
          _reminderTimesJsonMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FastingPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FastingPlan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      serverUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      fastingType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fasting_type'],
      )!,
      themeKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_key'],
      ),
      startDateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date_iso'],
      )!,
      endDateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date_iso'],
      )!,
      reminderTimesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_times_json'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $FastingPlansTable createAlias(String alias) {
    return $FastingPlansTable(attachedDatabase, alias);
  }
}

class FastingPlan extends DataClass implements Insertable<FastingPlan> {
  final String id;
  final String userId;
  final int createdAt;
  final int updatedAt;
  final int? serverUpdatedAt;
  final int? deletedAt;
  final String syncStatus;
  final int schemaVersion;
  final String title;
  final String fastingType;
  final String? themeKey;
  final String startDateIso;
  final String endDateIso;
  final String reminderTimesJson;
  final String notes;
  const FastingPlan({
    required this.id,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.serverUpdatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.schemaVersion,
    required this.title,
    required this.fastingType,
    this.themeKey,
    required this.startDateIso,
    required this.endDateIso,
    required this.reminderTimesJson,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || serverUpdatedAt != null) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['title'] = Variable<String>(title);
    map['fasting_type'] = Variable<String>(fastingType);
    if (!nullToAbsent || themeKey != null) {
      map['theme_key'] = Variable<String>(themeKey);
    }
    map['start_date_iso'] = Variable<String>(startDateIso);
    map['end_date_iso'] = Variable<String>(endDateIso);
    map['reminder_times_json'] = Variable<String>(reminderTimesJson);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  FastingPlansCompanion toCompanion(bool nullToAbsent) {
    return FastingPlansCompanion(
      id: Value(id),
      userId: Value(userId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      serverUpdatedAt: serverUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      schemaVersion: Value(schemaVersion),
      title: Value(title),
      fastingType: Value(fastingType),
      themeKey: themeKey == null && nullToAbsent
          ? const Value.absent()
          : Value(themeKey),
      startDateIso: Value(startDateIso),
      endDateIso: Value(endDateIso),
      reminderTimesJson: Value(reminderTimesJson),
      notes: Value(notes),
    );
  }

  factory FastingPlan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FastingPlan(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      serverUpdatedAt: serializer.fromJson<int?>(json['serverUpdatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      title: serializer.fromJson<String>(json['title']),
      fastingType: serializer.fromJson<String>(json['fastingType']),
      themeKey: serializer.fromJson<String?>(json['themeKey']),
      startDateIso: serializer.fromJson<String>(json['startDateIso']),
      endDateIso: serializer.fromJson<String>(json['endDateIso']),
      reminderTimesJson: serializer.fromJson<String>(json['reminderTimesJson']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'serverUpdatedAt': serializer.toJson<int?>(serverUpdatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'title': serializer.toJson<String>(title),
      'fastingType': serializer.toJson<String>(fastingType),
      'themeKey': serializer.toJson<String?>(themeKey),
      'startDateIso': serializer.toJson<String>(startDateIso),
      'endDateIso': serializer.toJson<String>(endDateIso),
      'reminderTimesJson': serializer.toJson<String>(reminderTimesJson),
      'notes': serializer.toJson<String>(notes),
    };
  }

  FastingPlan copyWith({
    String? id,
    String? userId,
    int? createdAt,
    int? updatedAt,
    Value<int?> serverUpdatedAt = const Value.absent(),
    Value<int?> deletedAt = const Value.absent(),
    String? syncStatus,
    int? schemaVersion,
    String? title,
    String? fastingType,
    Value<String?> themeKey = const Value.absent(),
    String? startDateIso,
    String? endDateIso,
    String? reminderTimesJson,
    String? notes,
  }) => FastingPlan(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    serverUpdatedAt: serverUpdatedAt.present
        ? serverUpdatedAt.value
        : this.serverUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    title: title ?? this.title,
    fastingType: fastingType ?? this.fastingType,
    themeKey: themeKey.present ? themeKey.value : this.themeKey,
    startDateIso: startDateIso ?? this.startDateIso,
    endDateIso: endDateIso ?? this.endDateIso,
    reminderTimesJson: reminderTimesJson ?? this.reminderTimesJson,
    notes: notes ?? this.notes,
  );
  FastingPlan copyWithCompanion(FastingPlansCompanion data) {
    return FastingPlan(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      serverUpdatedAt: data.serverUpdatedAt.present
          ? data.serverUpdatedAt.value
          : this.serverUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      title: data.title.present ? data.title.value : this.title,
      fastingType: data.fastingType.present
          ? data.fastingType.value
          : this.fastingType,
      themeKey: data.themeKey.present ? data.themeKey.value : this.themeKey,
      startDateIso: data.startDateIso.present
          ? data.startDateIso.value
          : this.startDateIso,
      endDateIso: data.endDateIso.present
          ? data.endDateIso.value
          : this.endDateIso,
      reminderTimesJson: data.reminderTimesJson.present
          ? data.reminderTimesJson.value
          : this.reminderTimesJson,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FastingPlan(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('title: $title, ')
          ..write('fastingType: $fastingType, ')
          ..write('themeKey: $themeKey, ')
          ..write('startDateIso: $startDateIso, ')
          ..write('endDateIso: $endDateIso, ')
          ..write('reminderTimesJson: $reminderTimesJson, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    title,
    fastingType,
    themeKey,
    startDateIso,
    endDateIso,
    reminderTimesJson,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FastingPlan &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.serverUpdatedAt == this.serverUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.schemaVersion == this.schemaVersion &&
          other.title == this.title &&
          other.fastingType == this.fastingType &&
          other.themeKey == this.themeKey &&
          other.startDateIso == this.startDateIso &&
          other.endDateIso == this.endDateIso &&
          other.reminderTimesJson == this.reminderTimesJson &&
          other.notes == this.notes);
}

class FastingPlansCompanion extends UpdateCompanion<FastingPlan> {
  final Value<String> id;
  final Value<String> userId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> serverUpdatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> schemaVersion;
  final Value<String> title;
  final Value<String> fastingType;
  final Value<String?> themeKey;
  final Value<String> startDateIso;
  final Value<String> endDateIso;
  final Value<String> reminderTimesJson;
  final Value<String> notes;
  final Value<int> rowid;
  const FastingPlansCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.title = const Value.absent(),
    this.fastingType = const Value.absent(),
    this.themeKey = const Value.absent(),
    this.startDateIso = const Value.absent(),
    this.endDateIso = const Value.absent(),
    this.reminderTimesJson = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FastingPlansCompanion.insert({
    required String id,
    required String userId,
    required int createdAt,
    required int updatedAt,
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    required String title,
    required String fastingType,
    this.themeKey = const Value.absent(),
    required String startDateIso,
    required String endDateIso,
    this.reminderTimesJson = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       title = Value(title),
       fastingType = Value(fastingType),
       startDateIso = Value(startDateIso),
       endDateIso = Value(endDateIso);
  static Insertable<FastingPlan> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? serverUpdatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? schemaVersion,
    Expression<String>? title,
    Expression<String>? fastingType,
    Expression<String>? themeKey,
    Expression<String>? startDateIso,
    Expression<String>? endDateIso,
    Expression<String>? reminderTimesJson,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (serverUpdatedAt != null) 'server_updated_at': serverUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (title != null) 'title': title,
      if (fastingType != null) 'fasting_type': fastingType,
      if (themeKey != null) 'theme_key': themeKey,
      if (startDateIso != null) 'start_date_iso': startDateIso,
      if (endDateIso != null) 'end_date_iso': endDateIso,
      if (reminderTimesJson != null) 'reminder_times_json': reminderTimesJson,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FastingPlansCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? serverUpdatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? schemaVersion,
    Value<String>? title,
    Value<String>? fastingType,
    Value<String?>? themeKey,
    Value<String>? startDateIso,
    Value<String>? endDateIso,
    Value<String>? reminderTimesJson,
    Value<String>? notes,
    Value<int>? rowid,
  }) {
    return FastingPlansCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      serverUpdatedAt: serverUpdatedAt ?? this.serverUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      title: title ?? this.title,
      fastingType: fastingType ?? this.fastingType,
      themeKey: themeKey ?? this.themeKey,
      startDateIso: startDateIso ?? this.startDateIso,
      endDateIso: endDateIso ?? this.endDateIso,
      reminderTimesJson: reminderTimesJson ?? this.reminderTimesJson,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (serverUpdatedAt.present) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (fastingType.present) {
      map['fasting_type'] = Variable<String>(fastingType.value);
    }
    if (themeKey.present) {
      map['theme_key'] = Variable<String>(themeKey.value);
    }
    if (startDateIso.present) {
      map['start_date_iso'] = Variable<String>(startDateIso.value);
    }
    if (endDateIso.present) {
      map['end_date_iso'] = Variable<String>(endDateIso.value);
    }
    if (reminderTimesJson.present) {
      map['reminder_times_json'] = Variable<String>(reminderTimesJson.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FastingPlansCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('title: $title, ')
          ..write('fastingType: $fastingType, ')
          ..write('themeKey: $themeKey, ')
          ..write('startDateIso: $startDateIso, ')
          ..write('endDateIso: $endDateIso, ')
          ..write('reminderTimesJson: $reminderTimesJson, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FastingDaysTable extends FastingDays
    with TableInfo<$FastingDaysTable, FastingDay> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FastingDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverUpdatedAtMeta = const VerificationMeta(
    'serverUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> serverUpdatedAt = GeneratedColumn<int>(
    'server_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_upsert'),
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _fastingPlanIdMeta = const VerificationMeta(
    'fastingPlanId',
  );
  @override
  late final GeneratedColumn<String> fastingPlanId = GeneratedColumn<String>(
    'fasting_plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateIsoMeta = const VerificationMeta(
    'dateIso',
  );
  @override
  late final GeneratedColumn<String> dateIso = GeneratedColumn<String>(
    'date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayNumberMeta = const VerificationMeta(
    'dayNumber',
  );
  @override
  late final GeneratedColumn<int> dayNumber = GeneratedColumn<int>(
    'day_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _focusTitleMeta = const VerificationMeta(
    'focusTitle',
  );
  @override
  late final GeneratedColumn<String> focusTitle = GeneratedColumn<String>(
    'focus_title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _scriptureRefMeta = const VerificationMeta(
    'scriptureRef',
  );
  @override
  late final GeneratedColumn<String> scriptureRef = GeneratedColumn<String>(
    'scripture_ref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _prayerPointsMeta = const VerificationMeta(
    'prayerPoints',
  );
  @override
  late final GeneratedColumn<String> prayerPoints = GeneratedColumn<String>(
    'prayer_points',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _personalNoteMeta = const VerificationMeta(
    'personalNote',
  );
  @override
  late final GeneratedColumn<String> personalNote = GeneratedColumn<String>(
    'personal_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    fastingPlanId,
    dateIso,
    dayNumber,
    focusTitle,
    scriptureRef,
    prayerPoints,
    personalNote,
    completed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fasting_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<FastingDay> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('server_updated_at')) {
      context.handle(
        _serverUpdatedAtMeta,
        serverUpdatedAt.isAcceptableOrUnknown(
          data['server_updated_at']!,
          _serverUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('fasting_plan_id')) {
      context.handle(
        _fastingPlanIdMeta,
        fastingPlanId.isAcceptableOrUnknown(
          data['fasting_plan_id']!,
          _fastingPlanIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fastingPlanIdMeta);
    }
    if (data.containsKey('date_iso')) {
      context.handle(
        _dateIsoMeta,
        dateIso.isAcceptableOrUnknown(data['date_iso']!, _dateIsoMeta),
      );
    } else if (isInserting) {
      context.missing(_dateIsoMeta);
    }
    if (data.containsKey('day_number')) {
      context.handle(
        _dayNumberMeta,
        dayNumber.isAcceptableOrUnknown(data['day_number']!, _dayNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_dayNumberMeta);
    }
    if (data.containsKey('focus_title')) {
      context.handle(
        _focusTitleMeta,
        focusTitle.isAcceptableOrUnknown(data['focus_title']!, _focusTitleMeta),
      );
    }
    if (data.containsKey('scripture_ref')) {
      context.handle(
        _scriptureRefMeta,
        scriptureRef.isAcceptableOrUnknown(
          data['scripture_ref']!,
          _scriptureRefMeta,
        ),
      );
    }
    if (data.containsKey('prayer_points')) {
      context.handle(
        _prayerPointsMeta,
        prayerPoints.isAcceptableOrUnknown(
          data['prayer_points']!,
          _prayerPointsMeta,
        ),
      );
    }
    if (data.containsKey('personal_note')) {
      context.handle(
        _personalNoteMeta,
        personalNote.isAcceptableOrUnknown(
          data['personal_note']!,
          _personalNoteMeta,
        ),
      );
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FastingDay map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FastingDay(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      serverUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      fastingPlanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fasting_plan_id'],
      )!,
      dateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_iso'],
      )!,
      dayNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_number'],
      )!,
      focusTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}focus_title'],
      )!,
      scriptureRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scripture_ref'],
      )!,
      prayerPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prayer_points'],
      )!,
      personalNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}personal_note'],
      )!,
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completed'],
      )!,
    );
  }

  @override
  $FastingDaysTable createAlias(String alias) {
    return $FastingDaysTable(attachedDatabase, alias);
  }
}

class FastingDay extends DataClass implements Insertable<FastingDay> {
  final String id;
  final String userId;
  final int createdAt;
  final int updatedAt;
  final int? serverUpdatedAt;
  final int? deletedAt;
  final String syncStatus;
  final int schemaVersion;
  final String fastingPlanId;
  final String dateIso;
  final int dayNumber;
  final String focusTitle;
  final String scriptureRef;
  final String prayerPoints;
  final String personalNote;
  final bool completed;
  const FastingDay({
    required this.id,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.serverUpdatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.schemaVersion,
    required this.fastingPlanId,
    required this.dateIso,
    required this.dayNumber,
    required this.focusTitle,
    required this.scriptureRef,
    required this.prayerPoints,
    required this.personalNote,
    required this.completed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || serverUpdatedAt != null) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['fasting_plan_id'] = Variable<String>(fastingPlanId);
    map['date_iso'] = Variable<String>(dateIso);
    map['day_number'] = Variable<int>(dayNumber);
    map['focus_title'] = Variable<String>(focusTitle);
    map['scripture_ref'] = Variable<String>(scriptureRef);
    map['prayer_points'] = Variable<String>(prayerPoints);
    map['personal_note'] = Variable<String>(personalNote);
    map['completed'] = Variable<bool>(completed);
    return map;
  }

  FastingDaysCompanion toCompanion(bool nullToAbsent) {
    return FastingDaysCompanion(
      id: Value(id),
      userId: Value(userId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      serverUpdatedAt: serverUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      schemaVersion: Value(schemaVersion),
      fastingPlanId: Value(fastingPlanId),
      dateIso: Value(dateIso),
      dayNumber: Value(dayNumber),
      focusTitle: Value(focusTitle),
      scriptureRef: Value(scriptureRef),
      prayerPoints: Value(prayerPoints),
      personalNote: Value(personalNote),
      completed: Value(completed),
    );
  }

  factory FastingDay.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FastingDay(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      serverUpdatedAt: serializer.fromJson<int?>(json['serverUpdatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      fastingPlanId: serializer.fromJson<String>(json['fastingPlanId']),
      dateIso: serializer.fromJson<String>(json['dateIso']),
      dayNumber: serializer.fromJson<int>(json['dayNumber']),
      focusTitle: serializer.fromJson<String>(json['focusTitle']),
      scriptureRef: serializer.fromJson<String>(json['scriptureRef']),
      prayerPoints: serializer.fromJson<String>(json['prayerPoints']),
      personalNote: serializer.fromJson<String>(json['personalNote']),
      completed: serializer.fromJson<bool>(json['completed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'serverUpdatedAt': serializer.toJson<int?>(serverUpdatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'fastingPlanId': serializer.toJson<String>(fastingPlanId),
      'dateIso': serializer.toJson<String>(dateIso),
      'dayNumber': serializer.toJson<int>(dayNumber),
      'focusTitle': serializer.toJson<String>(focusTitle),
      'scriptureRef': serializer.toJson<String>(scriptureRef),
      'prayerPoints': serializer.toJson<String>(prayerPoints),
      'personalNote': serializer.toJson<String>(personalNote),
      'completed': serializer.toJson<bool>(completed),
    };
  }

  FastingDay copyWith({
    String? id,
    String? userId,
    int? createdAt,
    int? updatedAt,
    Value<int?> serverUpdatedAt = const Value.absent(),
    Value<int?> deletedAt = const Value.absent(),
    String? syncStatus,
    int? schemaVersion,
    String? fastingPlanId,
    String? dateIso,
    int? dayNumber,
    String? focusTitle,
    String? scriptureRef,
    String? prayerPoints,
    String? personalNote,
    bool? completed,
  }) => FastingDay(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    serverUpdatedAt: serverUpdatedAt.present
        ? serverUpdatedAt.value
        : this.serverUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    fastingPlanId: fastingPlanId ?? this.fastingPlanId,
    dateIso: dateIso ?? this.dateIso,
    dayNumber: dayNumber ?? this.dayNumber,
    focusTitle: focusTitle ?? this.focusTitle,
    scriptureRef: scriptureRef ?? this.scriptureRef,
    prayerPoints: prayerPoints ?? this.prayerPoints,
    personalNote: personalNote ?? this.personalNote,
    completed: completed ?? this.completed,
  );
  FastingDay copyWithCompanion(FastingDaysCompanion data) {
    return FastingDay(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      serverUpdatedAt: data.serverUpdatedAt.present
          ? data.serverUpdatedAt.value
          : this.serverUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      fastingPlanId: data.fastingPlanId.present
          ? data.fastingPlanId.value
          : this.fastingPlanId,
      dateIso: data.dateIso.present ? data.dateIso.value : this.dateIso,
      dayNumber: data.dayNumber.present ? data.dayNumber.value : this.dayNumber,
      focusTitle: data.focusTitle.present
          ? data.focusTitle.value
          : this.focusTitle,
      scriptureRef: data.scriptureRef.present
          ? data.scriptureRef.value
          : this.scriptureRef,
      prayerPoints: data.prayerPoints.present
          ? data.prayerPoints.value
          : this.prayerPoints,
      personalNote: data.personalNote.present
          ? data.personalNote.value
          : this.personalNote,
      completed: data.completed.present ? data.completed.value : this.completed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FastingDay(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('fastingPlanId: $fastingPlanId, ')
          ..write('dateIso: $dateIso, ')
          ..write('dayNumber: $dayNumber, ')
          ..write('focusTitle: $focusTitle, ')
          ..write('scriptureRef: $scriptureRef, ')
          ..write('prayerPoints: $prayerPoints, ')
          ..write('personalNote: $personalNote, ')
          ..write('completed: $completed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    fastingPlanId,
    dateIso,
    dayNumber,
    focusTitle,
    scriptureRef,
    prayerPoints,
    personalNote,
    completed,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FastingDay &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.serverUpdatedAt == this.serverUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.schemaVersion == this.schemaVersion &&
          other.fastingPlanId == this.fastingPlanId &&
          other.dateIso == this.dateIso &&
          other.dayNumber == this.dayNumber &&
          other.focusTitle == this.focusTitle &&
          other.scriptureRef == this.scriptureRef &&
          other.prayerPoints == this.prayerPoints &&
          other.personalNote == this.personalNote &&
          other.completed == this.completed);
}

class FastingDaysCompanion extends UpdateCompanion<FastingDay> {
  final Value<String> id;
  final Value<String> userId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> serverUpdatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> schemaVersion;
  final Value<String> fastingPlanId;
  final Value<String> dateIso;
  final Value<int> dayNumber;
  final Value<String> focusTitle;
  final Value<String> scriptureRef;
  final Value<String> prayerPoints;
  final Value<String> personalNote;
  final Value<bool> completed;
  final Value<int> rowid;
  const FastingDaysCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.fastingPlanId = const Value.absent(),
    this.dateIso = const Value.absent(),
    this.dayNumber = const Value.absent(),
    this.focusTitle = const Value.absent(),
    this.scriptureRef = const Value.absent(),
    this.prayerPoints = const Value.absent(),
    this.personalNote = const Value.absent(),
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FastingDaysCompanion.insert({
    required String id,
    required String userId,
    required int createdAt,
    required int updatedAt,
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    required String fastingPlanId,
    required String dateIso,
    required int dayNumber,
    this.focusTitle = const Value.absent(),
    this.scriptureRef = const Value.absent(),
    this.prayerPoints = const Value.absent(),
    this.personalNote = const Value.absent(),
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       fastingPlanId = Value(fastingPlanId),
       dateIso = Value(dateIso),
       dayNumber = Value(dayNumber);
  static Insertable<FastingDay> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? serverUpdatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? schemaVersion,
    Expression<String>? fastingPlanId,
    Expression<String>? dateIso,
    Expression<int>? dayNumber,
    Expression<String>? focusTitle,
    Expression<String>? scriptureRef,
    Expression<String>? prayerPoints,
    Expression<String>? personalNote,
    Expression<bool>? completed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (serverUpdatedAt != null) 'server_updated_at': serverUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (fastingPlanId != null) 'fasting_plan_id': fastingPlanId,
      if (dateIso != null) 'date_iso': dateIso,
      if (dayNumber != null) 'day_number': dayNumber,
      if (focusTitle != null) 'focus_title': focusTitle,
      if (scriptureRef != null) 'scripture_ref': scriptureRef,
      if (prayerPoints != null) 'prayer_points': prayerPoints,
      if (personalNote != null) 'personal_note': personalNote,
      if (completed != null) 'completed': completed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FastingDaysCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? serverUpdatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? schemaVersion,
    Value<String>? fastingPlanId,
    Value<String>? dateIso,
    Value<int>? dayNumber,
    Value<String>? focusTitle,
    Value<String>? scriptureRef,
    Value<String>? prayerPoints,
    Value<String>? personalNote,
    Value<bool>? completed,
    Value<int>? rowid,
  }) {
    return FastingDaysCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      serverUpdatedAt: serverUpdatedAt ?? this.serverUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      fastingPlanId: fastingPlanId ?? this.fastingPlanId,
      dateIso: dateIso ?? this.dateIso,
      dayNumber: dayNumber ?? this.dayNumber,
      focusTitle: focusTitle ?? this.focusTitle,
      scriptureRef: scriptureRef ?? this.scriptureRef,
      prayerPoints: prayerPoints ?? this.prayerPoints,
      personalNote: personalNote ?? this.personalNote,
      completed: completed ?? this.completed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (serverUpdatedAt.present) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (fastingPlanId.present) {
      map['fasting_plan_id'] = Variable<String>(fastingPlanId.value);
    }
    if (dateIso.present) {
      map['date_iso'] = Variable<String>(dateIso.value);
    }
    if (dayNumber.present) {
      map['day_number'] = Variable<int>(dayNumber.value);
    }
    if (focusTitle.present) {
      map['focus_title'] = Variable<String>(focusTitle.value);
    }
    if (scriptureRef.present) {
      map['scripture_ref'] = Variable<String>(scriptureRef.value);
    }
    if (prayerPoints.present) {
      map['prayer_points'] = Variable<String>(prayerPoints.value);
    }
    if (personalNote.present) {
      map['personal_note'] = Variable<String>(personalNote.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FastingDaysCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('fastingPlanId: $fastingPlanId, ')
          ..write('dateIso: $dateIso, ')
          ..write('dayNumber: $dayNumber, ')
          ..write('focusTitle: $focusTitle, ')
          ..write('scriptureRef: $scriptureRef, ')
          ..write('prayerPoints: $prayerPoints, ')
          ..write('personalNote: $personalNote, ')
          ..write('completed: $completed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CalendarEventsTable extends CalendarEvents
    with TableInfo<$CalendarEventsTable, CalendarEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CalendarEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverUpdatedAtMeta = const VerificationMeta(
    'serverUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> serverUpdatedAt = GeneratedColumn<int>(
    'server_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_upsert'),
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateIsoMeta = const VerificationMeta(
    'dateIso',
  );
  @override
  late final GeneratedColumn<String> dateIso = GeneratedColumn<String>(
    'date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMinutesMeta = const VerificationMeta(
    'startMinutes',
  );
  @override
  late final GeneratedColumn<int> startMinutes = GeneratedColumn<int>(
    'start_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationMinutesMeta = const VerificationMeta(
    'durationMinutes',
  );
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
    'duration_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recurrenceRuleMeta = const VerificationMeta(
    'recurrenceRule',
  );
  @override
  late final GeneratedColumn<String> recurrenceRule = GeneratedColumn<String>(
    'recurrence_rule',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _linkedEntityIdMeta = const VerificationMeta(
    'linkedEntityId',
  );
  @override
  late final GeneratedColumn<String> linkedEntityId = GeneratedColumn<String>(
    'linked_entity_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    title,
    category,
    dateIso,
    startMinutes,
    durationMinutes,
    recurrenceRule,
    notes,
    linkedEntityId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'calendar_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<CalendarEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('server_updated_at')) {
      context.handle(
        _serverUpdatedAtMeta,
        serverUpdatedAt.isAcceptableOrUnknown(
          data['server_updated_at']!,
          _serverUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('date_iso')) {
      context.handle(
        _dateIsoMeta,
        dateIso.isAcceptableOrUnknown(data['date_iso']!, _dateIsoMeta),
      );
    } else if (isInserting) {
      context.missing(_dateIsoMeta);
    }
    if (data.containsKey('start_minutes')) {
      context.handle(
        _startMinutesMeta,
        startMinutes.isAcceptableOrUnknown(
          data['start_minutes']!,
          _startMinutesMeta,
        ),
      );
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
        _durationMinutesMeta,
        durationMinutes.isAcceptableOrUnknown(
          data['duration_minutes']!,
          _durationMinutesMeta,
        ),
      );
    }
    if (data.containsKey('recurrence_rule')) {
      context.handle(
        _recurrenceRuleMeta,
        recurrenceRule.isAcceptableOrUnknown(
          data['recurrence_rule']!,
          _recurrenceRuleMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('linked_entity_id')) {
      context.handle(
        _linkedEntityIdMeta,
        linkedEntityId.isAcceptableOrUnknown(
          data['linked_entity_id']!,
          _linkedEntityIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CalendarEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CalendarEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      serverUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      dateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_iso'],
      )!,
      startMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_minutes'],
      ),
      durationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_minutes'],
      ),
      recurrenceRule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recurrence_rule'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      linkedEntityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_entity_id'],
      ),
    );
  }

  @override
  $CalendarEventsTable createAlias(String alias) {
    return $CalendarEventsTable(attachedDatabase, alias);
  }
}

class CalendarEvent extends DataClass implements Insertable<CalendarEvent> {
  final String id;
  final String userId;
  final int createdAt;
  final int updatedAt;
  final int? serverUpdatedAt;
  final int? deletedAt;
  final String syncStatus;
  final int schemaVersion;
  final String title;
  final String category;
  final String dateIso;
  final int? startMinutes;
  final int? durationMinutes;
  final String? recurrenceRule;
  final String notes;
  final String? linkedEntityId;
  const CalendarEvent({
    required this.id,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.serverUpdatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.schemaVersion,
    required this.title,
    required this.category,
    required this.dateIso,
    this.startMinutes,
    this.durationMinutes,
    this.recurrenceRule,
    required this.notes,
    this.linkedEntityId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || serverUpdatedAt != null) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['date_iso'] = Variable<String>(dateIso);
    if (!nullToAbsent || startMinutes != null) {
      map['start_minutes'] = Variable<int>(startMinutes);
    }
    if (!nullToAbsent || durationMinutes != null) {
      map['duration_minutes'] = Variable<int>(durationMinutes);
    }
    if (!nullToAbsent || recurrenceRule != null) {
      map['recurrence_rule'] = Variable<String>(recurrenceRule);
    }
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || linkedEntityId != null) {
      map['linked_entity_id'] = Variable<String>(linkedEntityId);
    }
    return map;
  }

  CalendarEventsCompanion toCompanion(bool nullToAbsent) {
    return CalendarEventsCompanion(
      id: Value(id),
      userId: Value(userId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      serverUpdatedAt: serverUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      schemaVersion: Value(schemaVersion),
      title: Value(title),
      category: Value(category),
      dateIso: Value(dateIso),
      startMinutes: startMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(startMinutes),
      durationMinutes: durationMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMinutes),
      recurrenceRule: recurrenceRule == null && nullToAbsent
          ? const Value.absent()
          : Value(recurrenceRule),
      notes: Value(notes),
      linkedEntityId: linkedEntityId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedEntityId),
    );
  }

  factory CalendarEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CalendarEvent(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      serverUpdatedAt: serializer.fromJson<int?>(json['serverUpdatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      dateIso: serializer.fromJson<String>(json['dateIso']),
      startMinutes: serializer.fromJson<int?>(json['startMinutes']),
      durationMinutes: serializer.fromJson<int?>(json['durationMinutes']),
      recurrenceRule: serializer.fromJson<String?>(json['recurrenceRule']),
      notes: serializer.fromJson<String>(json['notes']),
      linkedEntityId: serializer.fromJson<String?>(json['linkedEntityId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'serverUpdatedAt': serializer.toJson<int?>(serverUpdatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'dateIso': serializer.toJson<String>(dateIso),
      'startMinutes': serializer.toJson<int?>(startMinutes),
      'durationMinutes': serializer.toJson<int?>(durationMinutes),
      'recurrenceRule': serializer.toJson<String?>(recurrenceRule),
      'notes': serializer.toJson<String>(notes),
      'linkedEntityId': serializer.toJson<String?>(linkedEntityId),
    };
  }

  CalendarEvent copyWith({
    String? id,
    String? userId,
    int? createdAt,
    int? updatedAt,
    Value<int?> serverUpdatedAt = const Value.absent(),
    Value<int?> deletedAt = const Value.absent(),
    String? syncStatus,
    int? schemaVersion,
    String? title,
    String? category,
    String? dateIso,
    Value<int?> startMinutes = const Value.absent(),
    Value<int?> durationMinutes = const Value.absent(),
    Value<String?> recurrenceRule = const Value.absent(),
    String? notes,
    Value<String?> linkedEntityId = const Value.absent(),
  }) => CalendarEvent(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    serverUpdatedAt: serverUpdatedAt.present
        ? serverUpdatedAt.value
        : this.serverUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    title: title ?? this.title,
    category: category ?? this.category,
    dateIso: dateIso ?? this.dateIso,
    startMinutes: startMinutes.present ? startMinutes.value : this.startMinutes,
    durationMinutes: durationMinutes.present
        ? durationMinutes.value
        : this.durationMinutes,
    recurrenceRule: recurrenceRule.present
        ? recurrenceRule.value
        : this.recurrenceRule,
    notes: notes ?? this.notes,
    linkedEntityId: linkedEntityId.present
        ? linkedEntityId.value
        : this.linkedEntityId,
  );
  CalendarEvent copyWithCompanion(CalendarEventsCompanion data) {
    return CalendarEvent(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      serverUpdatedAt: data.serverUpdatedAt.present
          ? data.serverUpdatedAt.value
          : this.serverUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      dateIso: data.dateIso.present ? data.dateIso.value : this.dateIso,
      startMinutes: data.startMinutes.present
          ? data.startMinutes.value
          : this.startMinutes,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      recurrenceRule: data.recurrenceRule.present
          ? data.recurrenceRule.value
          : this.recurrenceRule,
      notes: data.notes.present ? data.notes.value : this.notes,
      linkedEntityId: data.linkedEntityId.present
          ? data.linkedEntityId.value
          : this.linkedEntityId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CalendarEvent(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('dateIso: $dateIso, ')
          ..write('startMinutes: $startMinutes, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('recurrenceRule: $recurrenceRule, ')
          ..write('notes: $notes, ')
          ..write('linkedEntityId: $linkedEntityId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    title,
    category,
    dateIso,
    startMinutes,
    durationMinutes,
    recurrenceRule,
    notes,
    linkedEntityId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CalendarEvent &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.serverUpdatedAt == this.serverUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.schemaVersion == this.schemaVersion &&
          other.title == this.title &&
          other.category == this.category &&
          other.dateIso == this.dateIso &&
          other.startMinutes == this.startMinutes &&
          other.durationMinutes == this.durationMinutes &&
          other.recurrenceRule == this.recurrenceRule &&
          other.notes == this.notes &&
          other.linkedEntityId == this.linkedEntityId);
}

class CalendarEventsCompanion extends UpdateCompanion<CalendarEvent> {
  final Value<String> id;
  final Value<String> userId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> serverUpdatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> schemaVersion;
  final Value<String> title;
  final Value<String> category;
  final Value<String> dateIso;
  final Value<int?> startMinutes;
  final Value<int?> durationMinutes;
  final Value<String?> recurrenceRule;
  final Value<String> notes;
  final Value<String?> linkedEntityId;
  final Value<int> rowid;
  const CalendarEventsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.dateIso = const Value.absent(),
    this.startMinutes = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.recurrenceRule = const Value.absent(),
    this.notes = const Value.absent(),
    this.linkedEntityId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CalendarEventsCompanion.insert({
    required String id,
    required String userId,
    required int createdAt,
    required int updatedAt,
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    required String title,
    required String category,
    required String dateIso,
    this.startMinutes = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.recurrenceRule = const Value.absent(),
    this.notes = const Value.absent(),
    this.linkedEntityId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       title = Value(title),
       category = Value(category),
       dateIso = Value(dateIso);
  static Insertable<CalendarEvent> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? serverUpdatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? schemaVersion,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? dateIso,
    Expression<int>? startMinutes,
    Expression<int>? durationMinutes,
    Expression<String>? recurrenceRule,
    Expression<String>? notes,
    Expression<String>? linkedEntityId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (serverUpdatedAt != null) 'server_updated_at': serverUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (dateIso != null) 'date_iso': dateIso,
      if (startMinutes != null) 'start_minutes': startMinutes,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (recurrenceRule != null) 'recurrence_rule': recurrenceRule,
      if (notes != null) 'notes': notes,
      if (linkedEntityId != null) 'linked_entity_id': linkedEntityId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CalendarEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? serverUpdatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? schemaVersion,
    Value<String>? title,
    Value<String>? category,
    Value<String>? dateIso,
    Value<int?>? startMinutes,
    Value<int?>? durationMinutes,
    Value<String?>? recurrenceRule,
    Value<String>? notes,
    Value<String?>? linkedEntityId,
    Value<int>? rowid,
  }) {
    return CalendarEventsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      serverUpdatedAt: serverUpdatedAt ?? this.serverUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      title: title ?? this.title,
      category: category ?? this.category,
      dateIso: dateIso ?? this.dateIso,
      startMinutes: startMinutes ?? this.startMinutes,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      recurrenceRule: recurrenceRule ?? this.recurrenceRule,
      notes: notes ?? this.notes,
      linkedEntityId: linkedEntityId ?? this.linkedEntityId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (serverUpdatedAt.present) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (dateIso.present) {
      map['date_iso'] = Variable<String>(dateIso.value);
    }
    if (startMinutes.present) {
      map['start_minutes'] = Variable<int>(startMinutes.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (recurrenceRule.present) {
      map['recurrence_rule'] = Variable<String>(recurrenceRule.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (linkedEntityId.present) {
      map['linked_entity_id'] = Variable<String>(linkedEntityId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CalendarEventsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('dateIso: $dateIso, ')
          ..write('startMinutes: $startMinutes, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('recurrenceRule: $recurrenceRule, ')
          ..write('notes: $notes, ')
          ..write('linkedEntityId: $linkedEntityId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExternalCalendarLinksTable extends ExternalCalendarLinks
    with TableInfo<$ExternalCalendarLinksTable, ExternalCalendarLink> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExternalCalendarLinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qavahEventIdMeta = const VerificationMeta(
    'qavahEventId',
  );
  @override
  late final GeneratedColumn<String> qavahEventId = GeneratedColumn<String>(
    'qavah_event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _providerMeta = const VerificationMeta(
    'provider',
  );
  @override
  late final GeneratedColumn<String> provider = GeneratedColumn<String>(
    'provider',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _externalCalendarIdMeta =
      const VerificationMeta('externalCalendarId');
  @override
  late final GeneratedColumn<String> externalCalendarId =
      GeneratedColumn<String>(
        'external_calendar_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _externalEventIdMeta = const VerificationMeta(
    'externalEventId',
  );
  @override
  late final GeneratedColumn<String> externalEventId = GeneratedColumn<String>(
    'external_event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<int> lastSyncedAt = GeneratedColumn<int>(
    'last_synced_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    qavahEventId,
    provider,
    externalCalendarId,
    externalEventId,
    lastSyncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'external_calendar_links';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExternalCalendarLink> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('qavah_event_id')) {
      context.handle(
        _qavahEventIdMeta,
        qavahEventId.isAcceptableOrUnknown(
          data['qavah_event_id']!,
          _qavahEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_qavahEventIdMeta);
    }
    if (data.containsKey('provider')) {
      context.handle(
        _providerMeta,
        provider.isAcceptableOrUnknown(data['provider']!, _providerMeta),
      );
    } else if (isInserting) {
      context.missing(_providerMeta);
    }
    if (data.containsKey('external_calendar_id')) {
      context.handle(
        _externalCalendarIdMeta,
        externalCalendarId.isAcceptableOrUnknown(
          data['external_calendar_id']!,
          _externalCalendarIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_externalCalendarIdMeta);
    }
    if (data.containsKey('external_event_id')) {
      context.handle(
        _externalEventIdMeta,
        externalEventId.isAcceptableOrUnknown(
          data['external_event_id']!,
          _externalEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_externalEventIdMeta);
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastSyncedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExternalCalendarLink map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExternalCalendarLink(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      qavahEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}qavah_event_id'],
      )!,
      provider: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider'],
      )!,
      externalCalendarId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_calendar_id'],
      )!,
      externalEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_event_id'],
      )!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_synced_at'],
      )!,
    );
  }

  @override
  $ExternalCalendarLinksTable createAlias(String alias) {
    return $ExternalCalendarLinksTable(attachedDatabase, alias);
  }
}

class ExternalCalendarLink extends DataClass
    implements Insertable<ExternalCalendarLink> {
  final String id;
  final String qavahEventId;
  final String provider;
  final String externalCalendarId;
  final String externalEventId;
  final int lastSyncedAt;
  const ExternalCalendarLink({
    required this.id,
    required this.qavahEventId,
    required this.provider,
    required this.externalCalendarId,
    required this.externalEventId,
    required this.lastSyncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['qavah_event_id'] = Variable<String>(qavahEventId);
    map['provider'] = Variable<String>(provider);
    map['external_calendar_id'] = Variable<String>(externalCalendarId);
    map['external_event_id'] = Variable<String>(externalEventId);
    map['last_synced_at'] = Variable<int>(lastSyncedAt);
    return map;
  }

  ExternalCalendarLinksCompanion toCompanion(bool nullToAbsent) {
    return ExternalCalendarLinksCompanion(
      id: Value(id),
      qavahEventId: Value(qavahEventId),
      provider: Value(provider),
      externalCalendarId: Value(externalCalendarId),
      externalEventId: Value(externalEventId),
      lastSyncedAt: Value(lastSyncedAt),
    );
  }

  factory ExternalCalendarLink.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExternalCalendarLink(
      id: serializer.fromJson<String>(json['id']),
      qavahEventId: serializer.fromJson<String>(json['qavahEventId']),
      provider: serializer.fromJson<String>(json['provider']),
      externalCalendarId: serializer.fromJson<String>(
        json['externalCalendarId'],
      ),
      externalEventId: serializer.fromJson<String>(json['externalEventId']),
      lastSyncedAt: serializer.fromJson<int>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'qavahEventId': serializer.toJson<String>(qavahEventId),
      'provider': serializer.toJson<String>(provider),
      'externalCalendarId': serializer.toJson<String>(externalCalendarId),
      'externalEventId': serializer.toJson<String>(externalEventId),
      'lastSyncedAt': serializer.toJson<int>(lastSyncedAt),
    };
  }

  ExternalCalendarLink copyWith({
    String? id,
    String? qavahEventId,
    String? provider,
    String? externalCalendarId,
    String? externalEventId,
    int? lastSyncedAt,
  }) => ExternalCalendarLink(
    id: id ?? this.id,
    qavahEventId: qavahEventId ?? this.qavahEventId,
    provider: provider ?? this.provider,
    externalCalendarId: externalCalendarId ?? this.externalCalendarId,
    externalEventId: externalEventId ?? this.externalEventId,
    lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
  );
  ExternalCalendarLink copyWithCompanion(ExternalCalendarLinksCompanion data) {
    return ExternalCalendarLink(
      id: data.id.present ? data.id.value : this.id,
      qavahEventId: data.qavahEventId.present
          ? data.qavahEventId.value
          : this.qavahEventId,
      provider: data.provider.present ? data.provider.value : this.provider,
      externalCalendarId: data.externalCalendarId.present
          ? data.externalCalendarId.value
          : this.externalCalendarId,
      externalEventId: data.externalEventId.present
          ? data.externalEventId.value
          : this.externalEventId,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExternalCalendarLink(')
          ..write('id: $id, ')
          ..write('qavahEventId: $qavahEventId, ')
          ..write('provider: $provider, ')
          ..write('externalCalendarId: $externalCalendarId, ')
          ..write('externalEventId: $externalEventId, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    qavahEventId,
    provider,
    externalCalendarId,
    externalEventId,
    lastSyncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExternalCalendarLink &&
          other.id == this.id &&
          other.qavahEventId == this.qavahEventId &&
          other.provider == this.provider &&
          other.externalCalendarId == this.externalCalendarId &&
          other.externalEventId == this.externalEventId &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class ExternalCalendarLinksCompanion
    extends UpdateCompanion<ExternalCalendarLink> {
  final Value<String> id;
  final Value<String> qavahEventId;
  final Value<String> provider;
  final Value<String> externalCalendarId;
  final Value<String> externalEventId;
  final Value<int> lastSyncedAt;
  final Value<int> rowid;
  const ExternalCalendarLinksCompanion({
    this.id = const Value.absent(),
    this.qavahEventId = const Value.absent(),
    this.provider = const Value.absent(),
    this.externalCalendarId = const Value.absent(),
    this.externalEventId = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExternalCalendarLinksCompanion.insert({
    required String id,
    required String qavahEventId,
    required String provider,
    required String externalCalendarId,
    required String externalEventId,
    required int lastSyncedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       qavahEventId = Value(qavahEventId),
       provider = Value(provider),
       externalCalendarId = Value(externalCalendarId),
       externalEventId = Value(externalEventId),
       lastSyncedAt = Value(lastSyncedAt);
  static Insertable<ExternalCalendarLink> custom({
    Expression<String>? id,
    Expression<String>? qavahEventId,
    Expression<String>? provider,
    Expression<String>? externalCalendarId,
    Expression<String>? externalEventId,
    Expression<int>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (qavahEventId != null) 'qavah_event_id': qavahEventId,
      if (provider != null) 'provider': provider,
      if (externalCalendarId != null)
        'external_calendar_id': externalCalendarId,
      if (externalEventId != null) 'external_event_id': externalEventId,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExternalCalendarLinksCompanion copyWith({
    Value<String>? id,
    Value<String>? qavahEventId,
    Value<String>? provider,
    Value<String>? externalCalendarId,
    Value<String>? externalEventId,
    Value<int>? lastSyncedAt,
    Value<int>? rowid,
  }) {
    return ExternalCalendarLinksCompanion(
      id: id ?? this.id,
      qavahEventId: qavahEventId ?? this.qavahEventId,
      provider: provider ?? this.provider,
      externalCalendarId: externalCalendarId ?? this.externalCalendarId,
      externalEventId: externalEventId ?? this.externalEventId,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (qavahEventId.present) {
      map['qavah_event_id'] = Variable<String>(qavahEventId.value);
    }
    if (provider.present) {
      map['provider'] = Variable<String>(provider.value);
    }
    if (externalCalendarId.present) {
      map['external_calendar_id'] = Variable<String>(externalCalendarId.value);
    }
    if (externalEventId.present) {
      map['external_event_id'] = Variable<String>(externalEventId.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<int>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExternalCalendarLinksCompanion(')
          ..write('id: $id, ')
          ..write('qavahEventId: $qavahEventId, ')
          ..write('provider: $provider, ')
          ..write('externalCalendarId: $externalCalendarId, ')
          ..write('externalEventId: $externalEventId, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $JournalEntriesTable extends JournalEntries
    with TableInfo<$JournalEntriesTable, JournalEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverUpdatedAtMeta = const VerificationMeta(
    'serverUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> serverUpdatedAt = GeneratedColumn<int>(
    'server_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_upsert'),
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entryDateIsoMeta = const VerificationMeta(
    'entryDateIso',
  );
  @override
  late final GeneratedColumn<String> entryDateIso = GeneratedColumn<String>(
    'entry_date_iso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _linkedPrayerIdMeta = const VerificationMeta(
    'linkedPrayerId',
  );
  @override
  late final GeneratedColumn<String> linkedPrayerId = GeneratedColumn<String>(
    'linked_prayer_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkedFastingPlanIdMeta =
      const VerificationMeta('linkedFastingPlanId');
  @override
  late final GeneratedColumn<String> linkedFastingPlanId =
      GeneratedColumn<String>(
        'linked_fasting_plan_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _linkedScriptureRefMeta =
      const VerificationMeta('linkedScriptureRef');
  @override
  late final GeneratedColumn<String> linkedScriptureRef =
      GeneratedColumn<String>(
        'linked_scripture_ref',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isConflictCopyMeta = const VerificationMeta(
    'isConflictCopy',
  );
  @override
  late final GeneratedColumn<bool> isConflictCopy = GeneratedColumn<bool>(
    'is_conflict_copy',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_conflict_copy" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    title,
    body,
    entryDateIso,
    linkedPrayerId,
    linkedFastingPlanId,
    linkedScriptureRef,
    isConflictCopy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('server_updated_at')) {
      context.handle(
        _serverUpdatedAtMeta,
        serverUpdatedAt.isAcceptableOrUnknown(
          data['server_updated_at']!,
          _serverUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('entry_date_iso')) {
      context.handle(
        _entryDateIsoMeta,
        entryDateIso.isAcceptableOrUnknown(
          data['entry_date_iso']!,
          _entryDateIsoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_entryDateIsoMeta);
    }
    if (data.containsKey('linked_prayer_id')) {
      context.handle(
        _linkedPrayerIdMeta,
        linkedPrayerId.isAcceptableOrUnknown(
          data['linked_prayer_id']!,
          _linkedPrayerIdMeta,
        ),
      );
    }
    if (data.containsKey('linked_fasting_plan_id')) {
      context.handle(
        _linkedFastingPlanIdMeta,
        linkedFastingPlanId.isAcceptableOrUnknown(
          data['linked_fasting_plan_id']!,
          _linkedFastingPlanIdMeta,
        ),
      );
    }
    if (data.containsKey('linked_scripture_ref')) {
      context.handle(
        _linkedScriptureRefMeta,
        linkedScriptureRef.isAcceptableOrUnknown(
          data['linked_scripture_ref']!,
          _linkedScriptureRefMeta,
        ),
      );
    }
    if (data.containsKey('is_conflict_copy')) {
      context.handle(
        _isConflictCopyMeta,
        isConflictCopy.isAcceptableOrUnknown(
          data['is_conflict_copy']!,
          _isConflictCopyMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JournalEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      serverUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      entryDateIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_date_iso'],
      )!,
      linkedPrayerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_prayer_id'],
      ),
      linkedFastingPlanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_fasting_plan_id'],
      ),
      linkedScriptureRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_scripture_ref'],
      ),
      isConflictCopy: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_conflict_copy'],
      )!,
    );
  }

  @override
  $JournalEntriesTable createAlias(String alias) {
    return $JournalEntriesTable(attachedDatabase, alias);
  }
}

class JournalEntry extends DataClass implements Insertable<JournalEntry> {
  final String id;
  final String userId;
  final int createdAt;
  final int updatedAt;
  final int? serverUpdatedAt;
  final int? deletedAt;
  final String syncStatus;
  final int schemaVersion;
  final String title;
  final String body;
  final String entryDateIso;
  final String? linkedPrayerId;
  final String? linkedFastingPlanId;
  final String? linkedScriptureRef;
  final bool isConflictCopy;
  const JournalEntry({
    required this.id,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.serverUpdatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.schemaVersion,
    required this.title,
    required this.body,
    required this.entryDateIso,
    this.linkedPrayerId,
    this.linkedFastingPlanId,
    this.linkedScriptureRef,
    required this.isConflictCopy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || serverUpdatedAt != null) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['entry_date_iso'] = Variable<String>(entryDateIso);
    if (!nullToAbsent || linkedPrayerId != null) {
      map['linked_prayer_id'] = Variable<String>(linkedPrayerId);
    }
    if (!nullToAbsent || linkedFastingPlanId != null) {
      map['linked_fasting_plan_id'] = Variable<String>(linkedFastingPlanId);
    }
    if (!nullToAbsent || linkedScriptureRef != null) {
      map['linked_scripture_ref'] = Variable<String>(linkedScriptureRef);
    }
    map['is_conflict_copy'] = Variable<bool>(isConflictCopy);
    return map;
  }

  JournalEntriesCompanion toCompanion(bool nullToAbsent) {
    return JournalEntriesCompanion(
      id: Value(id),
      userId: Value(userId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      serverUpdatedAt: serverUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      schemaVersion: Value(schemaVersion),
      title: Value(title),
      body: Value(body),
      entryDateIso: Value(entryDateIso),
      linkedPrayerId: linkedPrayerId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedPrayerId),
      linkedFastingPlanId: linkedFastingPlanId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedFastingPlanId),
      linkedScriptureRef: linkedScriptureRef == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedScriptureRef),
      isConflictCopy: Value(isConflictCopy),
    );
  }

  factory JournalEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalEntry(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      serverUpdatedAt: serializer.fromJson<int?>(json['serverUpdatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      entryDateIso: serializer.fromJson<String>(json['entryDateIso']),
      linkedPrayerId: serializer.fromJson<String?>(json['linkedPrayerId']),
      linkedFastingPlanId: serializer.fromJson<String?>(
        json['linkedFastingPlanId'],
      ),
      linkedScriptureRef: serializer.fromJson<String?>(
        json['linkedScriptureRef'],
      ),
      isConflictCopy: serializer.fromJson<bool>(json['isConflictCopy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'serverUpdatedAt': serializer.toJson<int?>(serverUpdatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'entryDateIso': serializer.toJson<String>(entryDateIso),
      'linkedPrayerId': serializer.toJson<String?>(linkedPrayerId),
      'linkedFastingPlanId': serializer.toJson<String?>(linkedFastingPlanId),
      'linkedScriptureRef': serializer.toJson<String?>(linkedScriptureRef),
      'isConflictCopy': serializer.toJson<bool>(isConflictCopy),
    };
  }

  JournalEntry copyWith({
    String? id,
    String? userId,
    int? createdAt,
    int? updatedAt,
    Value<int?> serverUpdatedAt = const Value.absent(),
    Value<int?> deletedAt = const Value.absent(),
    String? syncStatus,
    int? schemaVersion,
    String? title,
    String? body,
    String? entryDateIso,
    Value<String?> linkedPrayerId = const Value.absent(),
    Value<String?> linkedFastingPlanId = const Value.absent(),
    Value<String?> linkedScriptureRef = const Value.absent(),
    bool? isConflictCopy,
  }) => JournalEntry(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    serverUpdatedAt: serverUpdatedAt.present
        ? serverUpdatedAt.value
        : this.serverUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    title: title ?? this.title,
    body: body ?? this.body,
    entryDateIso: entryDateIso ?? this.entryDateIso,
    linkedPrayerId: linkedPrayerId.present
        ? linkedPrayerId.value
        : this.linkedPrayerId,
    linkedFastingPlanId: linkedFastingPlanId.present
        ? linkedFastingPlanId.value
        : this.linkedFastingPlanId,
    linkedScriptureRef: linkedScriptureRef.present
        ? linkedScriptureRef.value
        : this.linkedScriptureRef,
    isConflictCopy: isConflictCopy ?? this.isConflictCopy,
  );
  JournalEntry copyWithCompanion(JournalEntriesCompanion data) {
    return JournalEntry(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      serverUpdatedAt: data.serverUpdatedAt.present
          ? data.serverUpdatedAt.value
          : this.serverUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      entryDateIso: data.entryDateIso.present
          ? data.entryDateIso.value
          : this.entryDateIso,
      linkedPrayerId: data.linkedPrayerId.present
          ? data.linkedPrayerId.value
          : this.linkedPrayerId,
      linkedFastingPlanId: data.linkedFastingPlanId.present
          ? data.linkedFastingPlanId.value
          : this.linkedFastingPlanId,
      linkedScriptureRef: data.linkedScriptureRef.present
          ? data.linkedScriptureRef.value
          : this.linkedScriptureRef,
      isConflictCopy: data.isConflictCopy.present
          ? data.isConflictCopy.value
          : this.isConflictCopy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntry(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('entryDateIso: $entryDateIso, ')
          ..write('linkedPrayerId: $linkedPrayerId, ')
          ..write('linkedFastingPlanId: $linkedFastingPlanId, ')
          ..write('linkedScriptureRef: $linkedScriptureRef, ')
          ..write('isConflictCopy: $isConflictCopy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    title,
    body,
    entryDateIso,
    linkedPrayerId,
    linkedFastingPlanId,
    linkedScriptureRef,
    isConflictCopy,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalEntry &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.serverUpdatedAt == this.serverUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.schemaVersion == this.schemaVersion &&
          other.title == this.title &&
          other.body == this.body &&
          other.entryDateIso == this.entryDateIso &&
          other.linkedPrayerId == this.linkedPrayerId &&
          other.linkedFastingPlanId == this.linkedFastingPlanId &&
          other.linkedScriptureRef == this.linkedScriptureRef &&
          other.isConflictCopy == this.isConflictCopy);
}

class JournalEntriesCompanion extends UpdateCompanion<JournalEntry> {
  final Value<String> id;
  final Value<String> userId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> serverUpdatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> schemaVersion;
  final Value<String> title;
  final Value<String> body;
  final Value<String> entryDateIso;
  final Value<String?> linkedPrayerId;
  final Value<String?> linkedFastingPlanId;
  final Value<String?> linkedScriptureRef;
  final Value<bool> isConflictCopy;
  final Value<int> rowid;
  const JournalEntriesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.entryDateIso = const Value.absent(),
    this.linkedPrayerId = const Value.absent(),
    this.linkedFastingPlanId = const Value.absent(),
    this.linkedScriptureRef = const Value.absent(),
    this.isConflictCopy = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JournalEntriesCompanion.insert({
    required String id,
    required String userId,
    required int createdAt,
    required int updatedAt,
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    required String title,
    required String body,
    required String entryDateIso,
    this.linkedPrayerId = const Value.absent(),
    this.linkedFastingPlanId = const Value.absent(),
    this.linkedScriptureRef = const Value.absent(),
    this.isConflictCopy = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       title = Value(title),
       body = Value(body),
       entryDateIso = Value(entryDateIso);
  static Insertable<JournalEntry> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? serverUpdatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? schemaVersion,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? entryDateIso,
    Expression<String>? linkedPrayerId,
    Expression<String>? linkedFastingPlanId,
    Expression<String>? linkedScriptureRef,
    Expression<bool>? isConflictCopy,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (serverUpdatedAt != null) 'server_updated_at': serverUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (entryDateIso != null) 'entry_date_iso': entryDateIso,
      if (linkedPrayerId != null) 'linked_prayer_id': linkedPrayerId,
      if (linkedFastingPlanId != null)
        'linked_fasting_plan_id': linkedFastingPlanId,
      if (linkedScriptureRef != null)
        'linked_scripture_ref': linkedScriptureRef,
      if (isConflictCopy != null) 'is_conflict_copy': isConflictCopy,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JournalEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? serverUpdatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? schemaVersion,
    Value<String>? title,
    Value<String>? body,
    Value<String>? entryDateIso,
    Value<String?>? linkedPrayerId,
    Value<String?>? linkedFastingPlanId,
    Value<String?>? linkedScriptureRef,
    Value<bool>? isConflictCopy,
    Value<int>? rowid,
  }) {
    return JournalEntriesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      serverUpdatedAt: serverUpdatedAt ?? this.serverUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      title: title ?? this.title,
      body: body ?? this.body,
      entryDateIso: entryDateIso ?? this.entryDateIso,
      linkedPrayerId: linkedPrayerId ?? this.linkedPrayerId,
      linkedFastingPlanId: linkedFastingPlanId ?? this.linkedFastingPlanId,
      linkedScriptureRef: linkedScriptureRef ?? this.linkedScriptureRef,
      isConflictCopy: isConflictCopy ?? this.isConflictCopy,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (serverUpdatedAt.present) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (entryDateIso.present) {
      map['entry_date_iso'] = Variable<String>(entryDateIso.value);
    }
    if (linkedPrayerId.present) {
      map['linked_prayer_id'] = Variable<String>(linkedPrayerId.value);
    }
    if (linkedFastingPlanId.present) {
      map['linked_fasting_plan_id'] = Variable<String>(
        linkedFastingPlanId.value,
      );
    }
    if (linkedScriptureRef.present) {
      map['linked_scripture_ref'] = Variable<String>(linkedScriptureRef.value);
    }
    if (isConflictCopy.present) {
      map['is_conflict_copy'] = Variable<bool>(isConflictCopy.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntriesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('entryDateIso: $entryDateIso, ')
          ..write('linkedPrayerId: $linkedPrayerId, ')
          ..write('linkedFastingPlanId: $linkedFastingPlanId, ')
          ..write('linkedScriptureRef: $linkedScriptureRef, ')
          ..write('isConflictCopy: $isConflictCopy, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SavedScripturesTable extends SavedScriptures
    with TableInfo<$SavedScripturesTable, SavedScripture> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedScripturesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverUpdatedAtMeta = const VerificationMeta(
    'serverUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> serverUpdatedAt = GeneratedColumn<int>(
    'server_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_upsert'),
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _translationMeta = const VerificationMeta(
    'translation',
  );
  @override
  late final GeneratedColumn<String> translation = GeneratedColumn<String>(
    'translation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('KJV'),
  );
  static const VerificationMeta _bookIdMeta = const VerificationMeta('bookId');
  @override
  late final GeneratedColumn<int> bookId = GeneratedColumn<int>(
    'book_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chapterMeta = const VerificationMeta(
    'chapter',
  );
  @override
  late final GeneratedColumn<int> chapter = GeneratedColumn<int>(
    'chapter',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _verseStartMeta = const VerificationMeta(
    'verseStart',
  );
  @override
  late final GeneratedColumn<int> verseStart = GeneratedColumn<int>(
    'verse_start',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _verseEndMeta = const VerificationMeta(
    'verseEnd',
  );
  @override
  late final GeneratedColumn<int> verseEnd = GeneratedColumn<int>(
    'verse_end',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteTextMeta = const VerificationMeta(
    'noteText',
  );
  @override
  late final GeneratedColumn<String> noteText = GeneratedColumn<String>(
    'note_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _strongsIdMeta = const VerificationMeta(
    'strongsId',
  );
  @override
  late final GeneratedColumn<String> strongsId = GeneratedColumn<String>(
    'strongs_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    translation,
    bookId,
    chapter,
    verseStart,
    verseEnd,
    kind,
    noteText,
    strongsId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_scriptures';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedScripture> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('server_updated_at')) {
      context.handle(
        _serverUpdatedAtMeta,
        serverUpdatedAt.isAcceptableOrUnknown(
          data['server_updated_at']!,
          _serverUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('translation')) {
      context.handle(
        _translationMeta,
        translation.isAcceptableOrUnknown(
          data['translation']!,
          _translationMeta,
        ),
      );
    }
    if (data.containsKey('book_id')) {
      context.handle(
        _bookIdMeta,
        bookId.isAcceptableOrUnknown(data['book_id']!, _bookIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bookIdMeta);
    }
    if (data.containsKey('chapter')) {
      context.handle(
        _chapterMeta,
        chapter.isAcceptableOrUnknown(data['chapter']!, _chapterMeta),
      );
    } else if (isInserting) {
      context.missing(_chapterMeta);
    }
    if (data.containsKey('verse_start')) {
      context.handle(
        _verseStartMeta,
        verseStart.isAcceptableOrUnknown(data['verse_start']!, _verseStartMeta),
      );
    } else if (isInserting) {
      context.missing(_verseStartMeta);
    }
    if (data.containsKey('verse_end')) {
      context.handle(
        _verseEndMeta,
        verseEnd.isAcceptableOrUnknown(data['verse_end']!, _verseEndMeta),
      );
    } else if (isInserting) {
      context.missing(_verseEndMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('note_text')) {
      context.handle(
        _noteTextMeta,
        noteText.isAcceptableOrUnknown(data['note_text']!, _noteTextMeta),
      );
    }
    if (data.containsKey('strongs_id')) {
      context.handle(
        _strongsIdMeta,
        strongsId.isAcceptableOrUnknown(data['strongs_id']!, _strongsIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedScripture map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedScripture(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      serverUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      translation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation'],
      )!,
      bookId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}book_id'],
      )!,
      chapter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chapter'],
      )!,
      verseStart: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}verse_start'],
      )!,
      verseEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}verse_end'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      noteText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note_text'],
      )!,
      strongsId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}strongs_id'],
      ),
    );
  }

  @override
  $SavedScripturesTable createAlias(String alias) {
    return $SavedScripturesTable(attachedDatabase, alias);
  }
}

class SavedScripture extends DataClass implements Insertable<SavedScripture> {
  final String id;
  final String userId;
  final int createdAt;
  final int updatedAt;
  final int? serverUpdatedAt;
  final int? deletedAt;
  final String syncStatus;
  final int schemaVersion;
  final String translation;
  final int bookId;
  final int chapter;
  final int verseStart;
  final int verseEnd;
  final String kind;
  final String noteText;
  final String? strongsId;
  const SavedScripture({
    required this.id,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.serverUpdatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.schemaVersion,
    required this.translation,
    required this.bookId,
    required this.chapter,
    required this.verseStart,
    required this.verseEnd,
    required this.kind,
    required this.noteText,
    this.strongsId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || serverUpdatedAt != null) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['translation'] = Variable<String>(translation);
    map['book_id'] = Variable<int>(bookId);
    map['chapter'] = Variable<int>(chapter);
    map['verse_start'] = Variable<int>(verseStart);
    map['verse_end'] = Variable<int>(verseEnd);
    map['kind'] = Variable<String>(kind);
    map['note_text'] = Variable<String>(noteText);
    if (!nullToAbsent || strongsId != null) {
      map['strongs_id'] = Variable<String>(strongsId);
    }
    return map;
  }

  SavedScripturesCompanion toCompanion(bool nullToAbsent) {
    return SavedScripturesCompanion(
      id: Value(id),
      userId: Value(userId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      serverUpdatedAt: serverUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      schemaVersion: Value(schemaVersion),
      translation: Value(translation),
      bookId: Value(bookId),
      chapter: Value(chapter),
      verseStart: Value(verseStart),
      verseEnd: Value(verseEnd),
      kind: Value(kind),
      noteText: Value(noteText),
      strongsId: strongsId == null && nullToAbsent
          ? const Value.absent()
          : Value(strongsId),
    );
  }

  factory SavedScripture.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedScripture(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      serverUpdatedAt: serializer.fromJson<int?>(json['serverUpdatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      translation: serializer.fromJson<String>(json['translation']),
      bookId: serializer.fromJson<int>(json['bookId']),
      chapter: serializer.fromJson<int>(json['chapter']),
      verseStart: serializer.fromJson<int>(json['verseStart']),
      verseEnd: serializer.fromJson<int>(json['verseEnd']),
      kind: serializer.fromJson<String>(json['kind']),
      noteText: serializer.fromJson<String>(json['noteText']),
      strongsId: serializer.fromJson<String?>(json['strongsId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'serverUpdatedAt': serializer.toJson<int?>(serverUpdatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'translation': serializer.toJson<String>(translation),
      'bookId': serializer.toJson<int>(bookId),
      'chapter': serializer.toJson<int>(chapter),
      'verseStart': serializer.toJson<int>(verseStart),
      'verseEnd': serializer.toJson<int>(verseEnd),
      'kind': serializer.toJson<String>(kind),
      'noteText': serializer.toJson<String>(noteText),
      'strongsId': serializer.toJson<String?>(strongsId),
    };
  }

  SavedScripture copyWith({
    String? id,
    String? userId,
    int? createdAt,
    int? updatedAt,
    Value<int?> serverUpdatedAt = const Value.absent(),
    Value<int?> deletedAt = const Value.absent(),
    String? syncStatus,
    int? schemaVersion,
    String? translation,
    int? bookId,
    int? chapter,
    int? verseStart,
    int? verseEnd,
    String? kind,
    String? noteText,
    Value<String?> strongsId = const Value.absent(),
  }) => SavedScripture(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    serverUpdatedAt: serverUpdatedAt.present
        ? serverUpdatedAt.value
        : this.serverUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    translation: translation ?? this.translation,
    bookId: bookId ?? this.bookId,
    chapter: chapter ?? this.chapter,
    verseStart: verseStart ?? this.verseStart,
    verseEnd: verseEnd ?? this.verseEnd,
    kind: kind ?? this.kind,
    noteText: noteText ?? this.noteText,
    strongsId: strongsId.present ? strongsId.value : this.strongsId,
  );
  SavedScripture copyWithCompanion(SavedScripturesCompanion data) {
    return SavedScripture(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      serverUpdatedAt: data.serverUpdatedAt.present
          ? data.serverUpdatedAt.value
          : this.serverUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      translation: data.translation.present
          ? data.translation.value
          : this.translation,
      bookId: data.bookId.present ? data.bookId.value : this.bookId,
      chapter: data.chapter.present ? data.chapter.value : this.chapter,
      verseStart: data.verseStart.present
          ? data.verseStart.value
          : this.verseStart,
      verseEnd: data.verseEnd.present ? data.verseEnd.value : this.verseEnd,
      kind: data.kind.present ? data.kind.value : this.kind,
      noteText: data.noteText.present ? data.noteText.value : this.noteText,
      strongsId: data.strongsId.present ? data.strongsId.value : this.strongsId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedScripture(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('translation: $translation, ')
          ..write('bookId: $bookId, ')
          ..write('chapter: $chapter, ')
          ..write('verseStart: $verseStart, ')
          ..write('verseEnd: $verseEnd, ')
          ..write('kind: $kind, ')
          ..write('noteText: $noteText, ')
          ..write('strongsId: $strongsId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    translation,
    bookId,
    chapter,
    verseStart,
    verseEnd,
    kind,
    noteText,
    strongsId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedScripture &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.serverUpdatedAt == this.serverUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.schemaVersion == this.schemaVersion &&
          other.translation == this.translation &&
          other.bookId == this.bookId &&
          other.chapter == this.chapter &&
          other.verseStart == this.verseStart &&
          other.verseEnd == this.verseEnd &&
          other.kind == this.kind &&
          other.noteText == this.noteText &&
          other.strongsId == this.strongsId);
}

class SavedScripturesCompanion extends UpdateCompanion<SavedScripture> {
  final Value<String> id;
  final Value<String> userId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> serverUpdatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> schemaVersion;
  final Value<String> translation;
  final Value<int> bookId;
  final Value<int> chapter;
  final Value<int> verseStart;
  final Value<int> verseEnd;
  final Value<String> kind;
  final Value<String> noteText;
  final Value<String?> strongsId;
  final Value<int> rowid;
  const SavedScripturesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.translation = const Value.absent(),
    this.bookId = const Value.absent(),
    this.chapter = const Value.absent(),
    this.verseStart = const Value.absent(),
    this.verseEnd = const Value.absent(),
    this.kind = const Value.absent(),
    this.noteText = const Value.absent(),
    this.strongsId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SavedScripturesCompanion.insert({
    required String id,
    required String userId,
    required int createdAt,
    required int updatedAt,
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.translation = const Value.absent(),
    required int bookId,
    required int chapter,
    required int verseStart,
    required int verseEnd,
    required String kind,
    this.noteText = const Value.absent(),
    this.strongsId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       bookId = Value(bookId),
       chapter = Value(chapter),
       verseStart = Value(verseStart),
       verseEnd = Value(verseEnd),
       kind = Value(kind);
  static Insertable<SavedScripture> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? serverUpdatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? schemaVersion,
    Expression<String>? translation,
    Expression<int>? bookId,
    Expression<int>? chapter,
    Expression<int>? verseStart,
    Expression<int>? verseEnd,
    Expression<String>? kind,
    Expression<String>? noteText,
    Expression<String>? strongsId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (serverUpdatedAt != null) 'server_updated_at': serverUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (translation != null) 'translation': translation,
      if (bookId != null) 'book_id': bookId,
      if (chapter != null) 'chapter': chapter,
      if (verseStart != null) 'verse_start': verseStart,
      if (verseEnd != null) 'verse_end': verseEnd,
      if (kind != null) 'kind': kind,
      if (noteText != null) 'note_text': noteText,
      if (strongsId != null) 'strongs_id': strongsId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SavedScripturesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? serverUpdatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? schemaVersion,
    Value<String>? translation,
    Value<int>? bookId,
    Value<int>? chapter,
    Value<int>? verseStart,
    Value<int>? verseEnd,
    Value<String>? kind,
    Value<String>? noteText,
    Value<String?>? strongsId,
    Value<int>? rowid,
  }) {
    return SavedScripturesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      serverUpdatedAt: serverUpdatedAt ?? this.serverUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      translation: translation ?? this.translation,
      bookId: bookId ?? this.bookId,
      chapter: chapter ?? this.chapter,
      verseStart: verseStart ?? this.verseStart,
      verseEnd: verseEnd ?? this.verseEnd,
      kind: kind ?? this.kind,
      noteText: noteText ?? this.noteText,
      strongsId: strongsId ?? this.strongsId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (serverUpdatedAt.present) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (translation.present) {
      map['translation'] = Variable<String>(translation.value);
    }
    if (bookId.present) {
      map['book_id'] = Variable<int>(bookId.value);
    }
    if (chapter.present) {
      map['chapter'] = Variable<int>(chapter.value);
    }
    if (verseStart.present) {
      map['verse_start'] = Variable<int>(verseStart.value);
    }
    if (verseEnd.present) {
      map['verse_end'] = Variable<int>(verseEnd.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (noteText.present) {
      map['note_text'] = Variable<String>(noteText.value);
    }
    if (strongsId.present) {
      map['strongs_id'] = Variable<String>(strongsId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedScripturesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('translation: $translation, ')
          ..write('bookId: $bookId, ')
          ..write('chapter: $chapter, ')
          ..write('verseStart: $verseStart, ')
          ..write('verseEnd: $verseEnd, ')
          ..write('kind: $kind, ')
          ..write('noteText: $noteText, ')
          ..write('strongsId: $strongsId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MeditationsTable extends Meditations
    with TableInfo<$MeditationsTable, Meditation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MeditationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverUpdatedAtMeta = const VerificationMeta(
    'serverUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> serverUpdatedAt = GeneratedColumn<int>(
    'server_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_upsert'),
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _scriptureRefMeta = const VerificationMeta(
    'scriptureRef',
  );
  @override
  late final GeneratedColumn<String> scriptureRef = GeneratedColumn<String>(
    'scripture_ref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _translationMeta = const VerificationMeta(
    'translation',
  );
  @override
  late final GeneratedColumn<String> translation = GeneratedColumn<String>(
    'translation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('KJV'),
  );
  static const VerificationMeta _bookIdMeta = const VerificationMeta('bookId');
  @override
  late final GeneratedColumn<int> bookId = GeneratedColumn<int>(
    'book_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chapterMeta = const VerificationMeta(
    'chapter',
  );
  @override
  late final GeneratedColumn<int> chapter = GeneratedColumn<int>(
    'chapter',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _verseStartMeta = const VerificationMeta(
    'verseStart',
  );
  @override
  late final GeneratedColumn<int> verseStart = GeneratedColumn<int>(
    'verse_start',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _verseEndMeta = const VerificationMeta(
    'verseEnd',
  );
  @override
  late final GeneratedColumn<int> verseEnd = GeneratedColumn<int>(
    'verse_end',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reflectionNoteMeta = const VerificationMeta(
    'reflectionNote',
  );
  @override
  late final GeneratedColumn<String> reflectionNote = GeneratedColumn<String>(
    'reflection_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _scheduledMinutesMeta = const VerificationMeta(
    'scheduledMinutes',
  );
  @override
  late final GeneratedColumn<int> scheduledMinutes = GeneratedColumn<int>(
    'scheduled_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderEnabledMeta = const VerificationMeta(
    'reminderEnabled',
  );
  @override
  late final GeneratedColumn<bool> reminderEnabled = GeneratedColumn<bool>(
    'reminder_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reminder_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    scriptureRef,
    translation,
    bookId,
    chapter,
    verseStart,
    verseEnd,
    reflectionNote,
    scheduledMinutes,
    reminderEnabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meditations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Meditation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('server_updated_at')) {
      context.handle(
        _serverUpdatedAtMeta,
        serverUpdatedAt.isAcceptableOrUnknown(
          data['server_updated_at']!,
          _serverUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('scripture_ref')) {
      context.handle(
        _scriptureRefMeta,
        scriptureRef.isAcceptableOrUnknown(
          data['scripture_ref']!,
          _scriptureRefMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scriptureRefMeta);
    }
    if (data.containsKey('translation')) {
      context.handle(
        _translationMeta,
        translation.isAcceptableOrUnknown(
          data['translation']!,
          _translationMeta,
        ),
      );
    }
    if (data.containsKey('book_id')) {
      context.handle(
        _bookIdMeta,
        bookId.isAcceptableOrUnknown(data['book_id']!, _bookIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bookIdMeta);
    }
    if (data.containsKey('chapter')) {
      context.handle(
        _chapterMeta,
        chapter.isAcceptableOrUnknown(data['chapter']!, _chapterMeta),
      );
    } else if (isInserting) {
      context.missing(_chapterMeta);
    }
    if (data.containsKey('verse_start')) {
      context.handle(
        _verseStartMeta,
        verseStart.isAcceptableOrUnknown(data['verse_start']!, _verseStartMeta),
      );
    } else if (isInserting) {
      context.missing(_verseStartMeta);
    }
    if (data.containsKey('verse_end')) {
      context.handle(
        _verseEndMeta,
        verseEnd.isAcceptableOrUnknown(data['verse_end']!, _verseEndMeta),
      );
    } else if (isInserting) {
      context.missing(_verseEndMeta);
    }
    if (data.containsKey('reflection_note')) {
      context.handle(
        _reflectionNoteMeta,
        reflectionNote.isAcceptableOrUnknown(
          data['reflection_note']!,
          _reflectionNoteMeta,
        ),
      );
    }
    if (data.containsKey('scheduled_minutes')) {
      context.handle(
        _scheduledMinutesMeta,
        scheduledMinutes.isAcceptableOrUnknown(
          data['scheduled_minutes']!,
          _scheduledMinutesMeta,
        ),
      );
    }
    if (data.containsKey('reminder_enabled')) {
      context.handle(
        _reminderEnabledMeta,
        reminderEnabled.isAcceptableOrUnknown(
          data['reminder_enabled']!,
          _reminderEnabledMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Meditation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Meditation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      serverUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      scriptureRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scripture_ref'],
      )!,
      translation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation'],
      )!,
      bookId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}book_id'],
      )!,
      chapter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chapter'],
      )!,
      verseStart: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}verse_start'],
      )!,
      verseEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}verse_end'],
      )!,
      reflectionNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reflection_note'],
      )!,
      scheduledMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}scheduled_minutes'],
      ),
      reminderEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reminder_enabled'],
      )!,
    );
  }

  @override
  $MeditationsTable createAlias(String alias) {
    return $MeditationsTable(attachedDatabase, alias);
  }
}

class Meditation extends DataClass implements Insertable<Meditation> {
  final String id;
  final String userId;
  final int createdAt;
  final int updatedAt;
  final int? serverUpdatedAt;
  final int? deletedAt;
  final String syncStatus;
  final int schemaVersion;
  final String scriptureRef;
  final String translation;
  final int bookId;
  final int chapter;
  final int verseStart;
  final int verseEnd;
  final String reflectionNote;
  final int? scheduledMinutes;
  final bool reminderEnabled;
  const Meditation({
    required this.id,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.serverUpdatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.schemaVersion,
    required this.scriptureRef,
    required this.translation,
    required this.bookId,
    required this.chapter,
    required this.verseStart,
    required this.verseEnd,
    required this.reflectionNote,
    this.scheduledMinutes,
    required this.reminderEnabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || serverUpdatedAt != null) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['scripture_ref'] = Variable<String>(scriptureRef);
    map['translation'] = Variable<String>(translation);
    map['book_id'] = Variable<int>(bookId);
    map['chapter'] = Variable<int>(chapter);
    map['verse_start'] = Variable<int>(verseStart);
    map['verse_end'] = Variable<int>(verseEnd);
    map['reflection_note'] = Variable<String>(reflectionNote);
    if (!nullToAbsent || scheduledMinutes != null) {
      map['scheduled_minutes'] = Variable<int>(scheduledMinutes);
    }
    map['reminder_enabled'] = Variable<bool>(reminderEnabled);
    return map;
  }

  MeditationsCompanion toCompanion(bool nullToAbsent) {
    return MeditationsCompanion(
      id: Value(id),
      userId: Value(userId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      serverUpdatedAt: serverUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      schemaVersion: Value(schemaVersion),
      scriptureRef: Value(scriptureRef),
      translation: Value(translation),
      bookId: Value(bookId),
      chapter: Value(chapter),
      verseStart: Value(verseStart),
      verseEnd: Value(verseEnd),
      reflectionNote: Value(reflectionNote),
      scheduledMinutes: scheduledMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduledMinutes),
      reminderEnabled: Value(reminderEnabled),
    );
  }

  factory Meditation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Meditation(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      serverUpdatedAt: serializer.fromJson<int?>(json['serverUpdatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      scriptureRef: serializer.fromJson<String>(json['scriptureRef']),
      translation: serializer.fromJson<String>(json['translation']),
      bookId: serializer.fromJson<int>(json['bookId']),
      chapter: serializer.fromJson<int>(json['chapter']),
      verseStart: serializer.fromJson<int>(json['verseStart']),
      verseEnd: serializer.fromJson<int>(json['verseEnd']),
      reflectionNote: serializer.fromJson<String>(json['reflectionNote']),
      scheduledMinutes: serializer.fromJson<int?>(json['scheduledMinutes']),
      reminderEnabled: serializer.fromJson<bool>(json['reminderEnabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'serverUpdatedAt': serializer.toJson<int?>(serverUpdatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'scriptureRef': serializer.toJson<String>(scriptureRef),
      'translation': serializer.toJson<String>(translation),
      'bookId': serializer.toJson<int>(bookId),
      'chapter': serializer.toJson<int>(chapter),
      'verseStart': serializer.toJson<int>(verseStart),
      'verseEnd': serializer.toJson<int>(verseEnd),
      'reflectionNote': serializer.toJson<String>(reflectionNote),
      'scheduledMinutes': serializer.toJson<int?>(scheduledMinutes),
      'reminderEnabled': serializer.toJson<bool>(reminderEnabled),
    };
  }

  Meditation copyWith({
    String? id,
    String? userId,
    int? createdAt,
    int? updatedAt,
    Value<int?> serverUpdatedAt = const Value.absent(),
    Value<int?> deletedAt = const Value.absent(),
    String? syncStatus,
    int? schemaVersion,
    String? scriptureRef,
    String? translation,
    int? bookId,
    int? chapter,
    int? verseStart,
    int? verseEnd,
    String? reflectionNote,
    Value<int?> scheduledMinutes = const Value.absent(),
    bool? reminderEnabled,
  }) => Meditation(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    serverUpdatedAt: serverUpdatedAt.present
        ? serverUpdatedAt.value
        : this.serverUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    scriptureRef: scriptureRef ?? this.scriptureRef,
    translation: translation ?? this.translation,
    bookId: bookId ?? this.bookId,
    chapter: chapter ?? this.chapter,
    verseStart: verseStart ?? this.verseStart,
    verseEnd: verseEnd ?? this.verseEnd,
    reflectionNote: reflectionNote ?? this.reflectionNote,
    scheduledMinutes: scheduledMinutes.present
        ? scheduledMinutes.value
        : this.scheduledMinutes,
    reminderEnabled: reminderEnabled ?? this.reminderEnabled,
  );
  Meditation copyWithCompanion(MeditationsCompanion data) {
    return Meditation(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      serverUpdatedAt: data.serverUpdatedAt.present
          ? data.serverUpdatedAt.value
          : this.serverUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      scriptureRef: data.scriptureRef.present
          ? data.scriptureRef.value
          : this.scriptureRef,
      translation: data.translation.present
          ? data.translation.value
          : this.translation,
      bookId: data.bookId.present ? data.bookId.value : this.bookId,
      chapter: data.chapter.present ? data.chapter.value : this.chapter,
      verseStart: data.verseStart.present
          ? data.verseStart.value
          : this.verseStart,
      verseEnd: data.verseEnd.present ? data.verseEnd.value : this.verseEnd,
      reflectionNote: data.reflectionNote.present
          ? data.reflectionNote.value
          : this.reflectionNote,
      scheduledMinutes: data.scheduledMinutes.present
          ? data.scheduledMinutes.value
          : this.scheduledMinutes,
      reminderEnabled: data.reminderEnabled.present
          ? data.reminderEnabled.value
          : this.reminderEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Meditation(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('scriptureRef: $scriptureRef, ')
          ..write('translation: $translation, ')
          ..write('bookId: $bookId, ')
          ..write('chapter: $chapter, ')
          ..write('verseStart: $verseStart, ')
          ..write('verseEnd: $verseEnd, ')
          ..write('reflectionNote: $reflectionNote, ')
          ..write('scheduledMinutes: $scheduledMinutes, ')
          ..write('reminderEnabled: $reminderEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    scriptureRef,
    translation,
    bookId,
    chapter,
    verseStart,
    verseEnd,
    reflectionNote,
    scheduledMinutes,
    reminderEnabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Meditation &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.serverUpdatedAt == this.serverUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.schemaVersion == this.schemaVersion &&
          other.scriptureRef == this.scriptureRef &&
          other.translation == this.translation &&
          other.bookId == this.bookId &&
          other.chapter == this.chapter &&
          other.verseStart == this.verseStart &&
          other.verseEnd == this.verseEnd &&
          other.reflectionNote == this.reflectionNote &&
          other.scheduledMinutes == this.scheduledMinutes &&
          other.reminderEnabled == this.reminderEnabled);
}

class MeditationsCompanion extends UpdateCompanion<Meditation> {
  final Value<String> id;
  final Value<String> userId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> serverUpdatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> schemaVersion;
  final Value<String> scriptureRef;
  final Value<String> translation;
  final Value<int> bookId;
  final Value<int> chapter;
  final Value<int> verseStart;
  final Value<int> verseEnd;
  final Value<String> reflectionNote;
  final Value<int?> scheduledMinutes;
  final Value<bool> reminderEnabled;
  final Value<int> rowid;
  const MeditationsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.scriptureRef = const Value.absent(),
    this.translation = const Value.absent(),
    this.bookId = const Value.absent(),
    this.chapter = const Value.absent(),
    this.verseStart = const Value.absent(),
    this.verseEnd = const Value.absent(),
    this.reflectionNote = const Value.absent(),
    this.scheduledMinutes = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MeditationsCompanion.insert({
    required String id,
    required String userId,
    required int createdAt,
    required int updatedAt,
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    required String scriptureRef,
    this.translation = const Value.absent(),
    required int bookId,
    required int chapter,
    required int verseStart,
    required int verseEnd,
    this.reflectionNote = const Value.absent(),
    this.scheduledMinutes = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       scriptureRef = Value(scriptureRef),
       bookId = Value(bookId),
       chapter = Value(chapter),
       verseStart = Value(verseStart),
       verseEnd = Value(verseEnd);
  static Insertable<Meditation> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? serverUpdatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? schemaVersion,
    Expression<String>? scriptureRef,
    Expression<String>? translation,
    Expression<int>? bookId,
    Expression<int>? chapter,
    Expression<int>? verseStart,
    Expression<int>? verseEnd,
    Expression<String>? reflectionNote,
    Expression<int>? scheduledMinutes,
    Expression<bool>? reminderEnabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (serverUpdatedAt != null) 'server_updated_at': serverUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (scriptureRef != null) 'scripture_ref': scriptureRef,
      if (translation != null) 'translation': translation,
      if (bookId != null) 'book_id': bookId,
      if (chapter != null) 'chapter': chapter,
      if (verseStart != null) 'verse_start': verseStart,
      if (verseEnd != null) 'verse_end': verseEnd,
      if (reflectionNote != null) 'reflection_note': reflectionNote,
      if (scheduledMinutes != null) 'scheduled_minutes': scheduledMinutes,
      if (reminderEnabled != null) 'reminder_enabled': reminderEnabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MeditationsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? serverUpdatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? schemaVersion,
    Value<String>? scriptureRef,
    Value<String>? translation,
    Value<int>? bookId,
    Value<int>? chapter,
    Value<int>? verseStart,
    Value<int>? verseEnd,
    Value<String>? reflectionNote,
    Value<int?>? scheduledMinutes,
    Value<bool>? reminderEnabled,
    Value<int>? rowid,
  }) {
    return MeditationsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      serverUpdatedAt: serverUpdatedAt ?? this.serverUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      scriptureRef: scriptureRef ?? this.scriptureRef,
      translation: translation ?? this.translation,
      bookId: bookId ?? this.bookId,
      chapter: chapter ?? this.chapter,
      verseStart: verseStart ?? this.verseStart,
      verseEnd: verseEnd ?? this.verseEnd,
      reflectionNote: reflectionNote ?? this.reflectionNote,
      scheduledMinutes: scheduledMinutes ?? this.scheduledMinutes,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (serverUpdatedAt.present) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (scriptureRef.present) {
      map['scripture_ref'] = Variable<String>(scriptureRef.value);
    }
    if (translation.present) {
      map['translation'] = Variable<String>(translation.value);
    }
    if (bookId.present) {
      map['book_id'] = Variable<int>(bookId.value);
    }
    if (chapter.present) {
      map['chapter'] = Variable<int>(chapter.value);
    }
    if (verseStart.present) {
      map['verse_start'] = Variable<int>(verseStart.value);
    }
    if (verseEnd.present) {
      map['verse_end'] = Variable<int>(verseEnd.value);
    }
    if (reflectionNote.present) {
      map['reflection_note'] = Variable<String>(reflectionNote.value);
    }
    if (scheduledMinutes.present) {
      map['scheduled_minutes'] = Variable<int>(scheduledMinutes.value);
    }
    if (reminderEnabled.present) {
      map['reminder_enabled'] = Variable<bool>(reminderEnabled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MeditationsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('scriptureRef: $scriptureRef, ')
          ..write('translation: $translation, ')
          ..write('bookId: $bookId, ')
          ..write('chapter: $chapter, ')
          ..write('verseStart: $verseStart, ')
          ..write('verseEnd: $verseEnd, ')
          ..write('reflectionNote: $reflectionNote, ')
          ..write('scheduledMinutes: $scheduledMinutes, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReadingProgressEntriesTable extends ReadingProgressEntries
    with TableInfo<$ReadingProgressEntriesTable, ReadingProgressEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReadingProgressEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverUpdatedAtMeta = const VerificationMeta(
    'serverUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> serverUpdatedAt = GeneratedColumn<int>(
    'server_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_upsert'),
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _translationMeta = const VerificationMeta(
    'translation',
  );
  @override
  late final GeneratedColumn<String> translation = GeneratedColumn<String>(
    'translation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('KJV'),
  );
  static const VerificationMeta _bookIdMeta = const VerificationMeta('bookId');
  @override
  late final GeneratedColumn<int> bookId = GeneratedColumn<int>(
    'book_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chapterMeta = const VerificationMeta(
    'chapter',
  );
  @override
  late final GeneratedColumn<int> chapter = GeneratedColumn<int>(
    'chapter',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastVerseMeta = const VerificationMeta(
    'lastVerse',
  );
  @override
  late final GeneratedColumn<int> lastVerse = GeneratedColumn<int>(
    'last_verse',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _readAtMeta = const VerificationMeta('readAt');
  @override
  late final GeneratedColumn<int> readAt = GeneratedColumn<int>(
    'read_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    translation,
    bookId,
    chapter,
    lastVerse,
    readAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reading_progress_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReadingProgressEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('server_updated_at')) {
      context.handle(
        _serverUpdatedAtMeta,
        serverUpdatedAt.isAcceptableOrUnknown(
          data['server_updated_at']!,
          _serverUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('translation')) {
      context.handle(
        _translationMeta,
        translation.isAcceptableOrUnknown(
          data['translation']!,
          _translationMeta,
        ),
      );
    }
    if (data.containsKey('book_id')) {
      context.handle(
        _bookIdMeta,
        bookId.isAcceptableOrUnknown(data['book_id']!, _bookIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bookIdMeta);
    }
    if (data.containsKey('chapter')) {
      context.handle(
        _chapterMeta,
        chapter.isAcceptableOrUnknown(data['chapter']!, _chapterMeta),
      );
    } else if (isInserting) {
      context.missing(_chapterMeta);
    }
    if (data.containsKey('last_verse')) {
      context.handle(
        _lastVerseMeta,
        lastVerse.isAcceptableOrUnknown(data['last_verse']!, _lastVerseMeta),
      );
    }
    if (data.containsKey('read_at')) {
      context.handle(
        _readAtMeta,
        readAt.isAcceptableOrUnknown(data['read_at']!, _readAtMeta),
      );
    } else if (isInserting) {
      context.missing(_readAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReadingProgressEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReadingProgressEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      serverUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      translation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation'],
      )!,
      bookId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}book_id'],
      )!,
      chapter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chapter'],
      )!,
      lastVerse: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_verse'],
      )!,
      readAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}read_at'],
      )!,
    );
  }

  @override
  $ReadingProgressEntriesTable createAlias(String alias) {
    return $ReadingProgressEntriesTable(attachedDatabase, alias);
  }
}

class ReadingProgressEntry extends DataClass
    implements Insertable<ReadingProgressEntry> {
  final String id;
  final String userId;
  final int createdAt;
  final int updatedAt;
  final int? serverUpdatedAt;
  final int? deletedAt;
  final String syncStatus;
  final int schemaVersion;
  final String translation;
  final int bookId;
  final int chapter;
  final int lastVerse;
  final int readAt;
  const ReadingProgressEntry({
    required this.id,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.serverUpdatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.schemaVersion,
    required this.translation,
    required this.bookId,
    required this.chapter,
    required this.lastVerse,
    required this.readAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || serverUpdatedAt != null) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['translation'] = Variable<String>(translation);
    map['book_id'] = Variable<int>(bookId);
    map['chapter'] = Variable<int>(chapter);
    map['last_verse'] = Variable<int>(lastVerse);
    map['read_at'] = Variable<int>(readAt);
    return map;
  }

  ReadingProgressEntriesCompanion toCompanion(bool nullToAbsent) {
    return ReadingProgressEntriesCompanion(
      id: Value(id),
      userId: Value(userId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      serverUpdatedAt: serverUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      schemaVersion: Value(schemaVersion),
      translation: Value(translation),
      bookId: Value(bookId),
      chapter: Value(chapter),
      lastVerse: Value(lastVerse),
      readAt: Value(readAt),
    );
  }

  factory ReadingProgressEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReadingProgressEntry(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      serverUpdatedAt: serializer.fromJson<int?>(json['serverUpdatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      translation: serializer.fromJson<String>(json['translation']),
      bookId: serializer.fromJson<int>(json['bookId']),
      chapter: serializer.fromJson<int>(json['chapter']),
      lastVerse: serializer.fromJson<int>(json['lastVerse']),
      readAt: serializer.fromJson<int>(json['readAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'serverUpdatedAt': serializer.toJson<int?>(serverUpdatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'translation': serializer.toJson<String>(translation),
      'bookId': serializer.toJson<int>(bookId),
      'chapter': serializer.toJson<int>(chapter),
      'lastVerse': serializer.toJson<int>(lastVerse),
      'readAt': serializer.toJson<int>(readAt),
    };
  }

  ReadingProgressEntry copyWith({
    String? id,
    String? userId,
    int? createdAt,
    int? updatedAt,
    Value<int?> serverUpdatedAt = const Value.absent(),
    Value<int?> deletedAt = const Value.absent(),
    String? syncStatus,
    int? schemaVersion,
    String? translation,
    int? bookId,
    int? chapter,
    int? lastVerse,
    int? readAt,
  }) => ReadingProgressEntry(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    serverUpdatedAt: serverUpdatedAt.present
        ? serverUpdatedAt.value
        : this.serverUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    translation: translation ?? this.translation,
    bookId: bookId ?? this.bookId,
    chapter: chapter ?? this.chapter,
    lastVerse: lastVerse ?? this.lastVerse,
    readAt: readAt ?? this.readAt,
  );
  ReadingProgressEntry copyWithCompanion(ReadingProgressEntriesCompanion data) {
    return ReadingProgressEntry(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      serverUpdatedAt: data.serverUpdatedAt.present
          ? data.serverUpdatedAt.value
          : this.serverUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      translation: data.translation.present
          ? data.translation.value
          : this.translation,
      bookId: data.bookId.present ? data.bookId.value : this.bookId,
      chapter: data.chapter.present ? data.chapter.value : this.chapter,
      lastVerse: data.lastVerse.present ? data.lastVerse.value : this.lastVerse,
      readAt: data.readAt.present ? data.readAt.value : this.readAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReadingProgressEntry(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('translation: $translation, ')
          ..write('bookId: $bookId, ')
          ..write('chapter: $chapter, ')
          ..write('lastVerse: $lastVerse, ')
          ..write('readAt: $readAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    translation,
    bookId,
    chapter,
    lastVerse,
    readAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadingProgressEntry &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.serverUpdatedAt == this.serverUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.schemaVersion == this.schemaVersion &&
          other.translation == this.translation &&
          other.bookId == this.bookId &&
          other.chapter == this.chapter &&
          other.lastVerse == this.lastVerse &&
          other.readAt == this.readAt);
}

class ReadingProgressEntriesCompanion
    extends UpdateCompanion<ReadingProgressEntry> {
  final Value<String> id;
  final Value<String> userId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> serverUpdatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> schemaVersion;
  final Value<String> translation;
  final Value<int> bookId;
  final Value<int> chapter;
  final Value<int> lastVerse;
  final Value<int> readAt;
  final Value<int> rowid;
  const ReadingProgressEntriesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.translation = const Value.absent(),
    this.bookId = const Value.absent(),
    this.chapter = const Value.absent(),
    this.lastVerse = const Value.absent(),
    this.readAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReadingProgressEntriesCompanion.insert({
    required String id,
    required String userId,
    required int createdAt,
    required int updatedAt,
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.translation = const Value.absent(),
    required int bookId,
    required int chapter,
    this.lastVerse = const Value.absent(),
    required int readAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       bookId = Value(bookId),
       chapter = Value(chapter),
       readAt = Value(readAt);
  static Insertable<ReadingProgressEntry> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? serverUpdatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? schemaVersion,
    Expression<String>? translation,
    Expression<int>? bookId,
    Expression<int>? chapter,
    Expression<int>? lastVerse,
    Expression<int>? readAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (serverUpdatedAt != null) 'server_updated_at': serverUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (translation != null) 'translation': translation,
      if (bookId != null) 'book_id': bookId,
      if (chapter != null) 'chapter': chapter,
      if (lastVerse != null) 'last_verse': lastVerse,
      if (readAt != null) 'read_at': readAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReadingProgressEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? serverUpdatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? schemaVersion,
    Value<String>? translation,
    Value<int>? bookId,
    Value<int>? chapter,
    Value<int>? lastVerse,
    Value<int>? readAt,
    Value<int>? rowid,
  }) {
    return ReadingProgressEntriesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      serverUpdatedAt: serverUpdatedAt ?? this.serverUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      translation: translation ?? this.translation,
      bookId: bookId ?? this.bookId,
      chapter: chapter ?? this.chapter,
      lastVerse: lastVerse ?? this.lastVerse,
      readAt: readAt ?? this.readAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (serverUpdatedAt.present) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (translation.present) {
      map['translation'] = Variable<String>(translation.value);
    }
    if (bookId.present) {
      map['book_id'] = Variable<int>(bookId.value);
    }
    if (chapter.present) {
      map['chapter'] = Variable<int>(chapter.value);
    }
    if (lastVerse.present) {
      map['last_verse'] = Variable<int>(lastVerse.value);
    }
    if (readAt.present) {
      map['read_at'] = Variable<int>(readAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReadingProgressEntriesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('translation: $translation, ')
          ..write('bookId: $bookId, ')
          ..write('chapter: $chapter, ')
          ..write('lastVerse: $lastVerse, ')
          ..write('readAt: $readAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MoodEntriesTable extends MoodEntries
    with TableInfo<$MoodEntriesTable, MoodEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MoodEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverUpdatedAtMeta = const VerificationMeta(
    'serverUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> serverUpdatedAt = GeneratedColumn<int>(
    'server_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending_upsert'),
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _moodKeyMeta = const VerificationMeta(
    'moodKey',
  );
  @override
  late final GeneratedColumn<String> moodKey = GeneratedColumn<String>(
    'mood_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intensityMeta = const VerificationMeta(
    'intensity',
  );
  @override
  late final GeneratedColumn<int> intensity = GeneratedColumn<int>(
    'intensity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _verifiedScriptureIdMeta =
      const VerificationMeta('verifiedScriptureId');
  @override
  late final GeneratedColumn<String> verifiedScriptureId =
      GeneratedColumn<String>(
        'verified_scripture_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _encouragementTextMeta = const VerificationMeta(
    'encouragementText',
  );
  @override
  late final GeneratedColumn<String> encouragementText =
      GeneratedColumn<String>(
        'encouragement_text',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _usedAiEncouragementMeta =
      const VerificationMeta('usedAiEncouragement');
  @override
  late final GeneratedColumn<bool> usedAiEncouragement = GeneratedColumn<bool>(
    'used_ai_encouragement',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("used_ai_encouragement" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _personalNoteMeta = const VerificationMeta(
    'personalNote',
  );
  @override
  late final GeneratedColumn<String> personalNote = GeneratedColumn<String>(
    'personal_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    moodKey,
    intensity,
    verifiedScriptureId,
    encouragementText,
    usedAiEncouragement,
    personalNote,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mood_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<MoodEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('server_updated_at')) {
      context.handle(
        _serverUpdatedAtMeta,
        serverUpdatedAt.isAcceptableOrUnknown(
          data['server_updated_at']!,
          _serverUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    }
    if (data.containsKey('mood_key')) {
      context.handle(
        _moodKeyMeta,
        moodKey.isAcceptableOrUnknown(data['mood_key']!, _moodKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_moodKeyMeta);
    }
    if (data.containsKey('intensity')) {
      context.handle(
        _intensityMeta,
        intensity.isAcceptableOrUnknown(data['intensity']!, _intensityMeta),
      );
    } else if (isInserting) {
      context.missing(_intensityMeta);
    }
    if (data.containsKey('verified_scripture_id')) {
      context.handle(
        _verifiedScriptureIdMeta,
        verifiedScriptureId.isAcceptableOrUnknown(
          data['verified_scripture_id']!,
          _verifiedScriptureIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_verifiedScriptureIdMeta);
    }
    if (data.containsKey('encouragement_text')) {
      context.handle(
        _encouragementTextMeta,
        encouragementText.isAcceptableOrUnknown(
          data['encouragement_text']!,
          _encouragementTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_encouragementTextMeta);
    }
    if (data.containsKey('used_ai_encouragement')) {
      context.handle(
        _usedAiEncouragementMeta,
        usedAiEncouragement.isAcceptableOrUnknown(
          data['used_ai_encouragement']!,
          _usedAiEncouragementMeta,
        ),
      );
    }
    if (data.containsKey('personal_note')) {
      context.handle(
        _personalNoteMeta,
        personalNote.isAcceptableOrUnknown(
          data['personal_note']!,
          _personalNoteMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MoodEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MoodEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      serverUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      moodKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mood_key'],
      )!,
      intensity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intensity'],
      )!,
      verifiedScriptureId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verified_scripture_id'],
      )!,
      encouragementText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}encouragement_text'],
      )!,
      usedAiEncouragement: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}used_ai_encouragement'],
      )!,
      personalNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}personal_note'],
      )!,
    );
  }

  @override
  $MoodEntriesTable createAlias(String alias) {
    return $MoodEntriesTable(attachedDatabase, alias);
  }
}

class MoodEntry extends DataClass implements Insertable<MoodEntry> {
  final String id;
  final String userId;
  final int createdAt;
  final int updatedAt;
  final int? serverUpdatedAt;
  final int? deletedAt;
  final String syncStatus;
  final int schemaVersion;
  final String moodKey;
  final int intensity;
  final String verifiedScriptureId;
  final String encouragementText;
  final bool usedAiEncouragement;
  final String personalNote;
  const MoodEntry({
    required this.id,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.serverUpdatedAt,
    this.deletedAt,
    required this.syncStatus,
    required this.schemaVersion,
    required this.moodKey,
    required this.intensity,
    required this.verifiedScriptureId,
    required this.encouragementText,
    required this.usedAiEncouragement,
    required this.personalNote,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || serverUpdatedAt != null) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['mood_key'] = Variable<String>(moodKey);
    map['intensity'] = Variable<int>(intensity);
    map['verified_scripture_id'] = Variable<String>(verifiedScriptureId);
    map['encouragement_text'] = Variable<String>(encouragementText);
    map['used_ai_encouragement'] = Variable<bool>(usedAiEncouragement);
    map['personal_note'] = Variable<String>(personalNote);
    return map;
  }

  MoodEntriesCompanion toCompanion(bool nullToAbsent) {
    return MoodEntriesCompanion(
      id: Value(id),
      userId: Value(userId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      serverUpdatedAt: serverUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(serverUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncStatus: Value(syncStatus),
      schemaVersion: Value(schemaVersion),
      moodKey: Value(moodKey),
      intensity: Value(intensity),
      verifiedScriptureId: Value(verifiedScriptureId),
      encouragementText: Value(encouragementText),
      usedAiEncouragement: Value(usedAiEncouragement),
      personalNote: Value(personalNote),
    );
  }

  factory MoodEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MoodEntry(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      serverUpdatedAt: serializer.fromJson<int?>(json['serverUpdatedAt']),
      deletedAt: serializer.fromJson<int?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      moodKey: serializer.fromJson<String>(json['moodKey']),
      intensity: serializer.fromJson<int>(json['intensity']),
      verifiedScriptureId: serializer.fromJson<String>(
        json['verifiedScriptureId'],
      ),
      encouragementText: serializer.fromJson<String>(json['encouragementText']),
      usedAiEncouragement: serializer.fromJson<bool>(
        json['usedAiEncouragement'],
      ),
      personalNote: serializer.fromJson<String>(json['personalNote']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'serverUpdatedAt': serializer.toJson<int?>(serverUpdatedAt),
      'deletedAt': serializer.toJson<int?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'moodKey': serializer.toJson<String>(moodKey),
      'intensity': serializer.toJson<int>(intensity),
      'verifiedScriptureId': serializer.toJson<String>(verifiedScriptureId),
      'encouragementText': serializer.toJson<String>(encouragementText),
      'usedAiEncouragement': serializer.toJson<bool>(usedAiEncouragement),
      'personalNote': serializer.toJson<String>(personalNote),
    };
  }

  MoodEntry copyWith({
    String? id,
    String? userId,
    int? createdAt,
    int? updatedAt,
    Value<int?> serverUpdatedAt = const Value.absent(),
    Value<int?> deletedAt = const Value.absent(),
    String? syncStatus,
    int? schemaVersion,
    String? moodKey,
    int? intensity,
    String? verifiedScriptureId,
    String? encouragementText,
    bool? usedAiEncouragement,
    String? personalNote,
  }) => MoodEntry(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    serverUpdatedAt: serverUpdatedAt.present
        ? serverUpdatedAt.value
        : this.serverUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    moodKey: moodKey ?? this.moodKey,
    intensity: intensity ?? this.intensity,
    verifiedScriptureId: verifiedScriptureId ?? this.verifiedScriptureId,
    encouragementText: encouragementText ?? this.encouragementText,
    usedAiEncouragement: usedAiEncouragement ?? this.usedAiEncouragement,
    personalNote: personalNote ?? this.personalNote,
  );
  MoodEntry copyWithCompanion(MoodEntriesCompanion data) {
    return MoodEntry(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      serverUpdatedAt: data.serverUpdatedAt.present
          ? data.serverUpdatedAt.value
          : this.serverUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      moodKey: data.moodKey.present ? data.moodKey.value : this.moodKey,
      intensity: data.intensity.present ? data.intensity.value : this.intensity,
      verifiedScriptureId: data.verifiedScriptureId.present
          ? data.verifiedScriptureId.value
          : this.verifiedScriptureId,
      encouragementText: data.encouragementText.present
          ? data.encouragementText.value
          : this.encouragementText,
      usedAiEncouragement: data.usedAiEncouragement.present
          ? data.usedAiEncouragement.value
          : this.usedAiEncouragement,
      personalNote: data.personalNote.present
          ? data.personalNote.value
          : this.personalNote,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MoodEntry(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('moodKey: $moodKey, ')
          ..write('intensity: $intensity, ')
          ..write('verifiedScriptureId: $verifiedScriptureId, ')
          ..write('encouragementText: $encouragementText, ')
          ..write('usedAiEncouragement: $usedAiEncouragement, ')
          ..write('personalNote: $personalNote')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    createdAt,
    updatedAt,
    serverUpdatedAt,
    deletedAt,
    syncStatus,
    schemaVersion,
    moodKey,
    intensity,
    verifiedScriptureId,
    encouragementText,
    usedAiEncouragement,
    personalNote,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MoodEntry &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.serverUpdatedAt == this.serverUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus &&
          other.schemaVersion == this.schemaVersion &&
          other.moodKey == this.moodKey &&
          other.intensity == this.intensity &&
          other.verifiedScriptureId == this.verifiedScriptureId &&
          other.encouragementText == this.encouragementText &&
          other.usedAiEncouragement == this.usedAiEncouragement &&
          other.personalNote == this.personalNote);
}

class MoodEntriesCompanion extends UpdateCompanion<MoodEntry> {
  final Value<String> id;
  final Value<String> userId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int?> serverUpdatedAt;
  final Value<int?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> schemaVersion;
  final Value<String> moodKey;
  final Value<int> intensity;
  final Value<String> verifiedScriptureId;
  final Value<String> encouragementText;
  final Value<bool> usedAiEncouragement;
  final Value<String> personalNote;
  final Value<int> rowid;
  const MoodEntriesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.moodKey = const Value.absent(),
    this.intensity = const Value.absent(),
    this.verifiedScriptureId = const Value.absent(),
    this.encouragementText = const Value.absent(),
    this.usedAiEncouragement = const Value.absent(),
    this.personalNote = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MoodEntriesCompanion.insert({
    required String id,
    required String userId,
    required int createdAt,
    required int updatedAt,
    this.serverUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    required String moodKey,
    required int intensity,
    required String verifiedScriptureId,
    required String encouragementText,
    this.usedAiEncouragement = const Value.absent(),
    this.personalNote = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       moodKey = Value(moodKey),
       intensity = Value(intensity),
       verifiedScriptureId = Value(verifiedScriptureId),
       encouragementText = Value(encouragementText);
  static Insertable<MoodEntry> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? serverUpdatedAt,
    Expression<int>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? schemaVersion,
    Expression<String>? moodKey,
    Expression<int>? intensity,
    Expression<String>? verifiedScriptureId,
    Expression<String>? encouragementText,
    Expression<bool>? usedAiEncouragement,
    Expression<String>? personalNote,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (serverUpdatedAt != null) 'server_updated_at': serverUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (moodKey != null) 'mood_key': moodKey,
      if (intensity != null) 'intensity': intensity,
      if (verifiedScriptureId != null)
        'verified_scripture_id': verifiedScriptureId,
      if (encouragementText != null) 'encouragement_text': encouragementText,
      if (usedAiEncouragement != null)
        'used_ai_encouragement': usedAiEncouragement,
      if (personalNote != null) 'personal_note': personalNote,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MoodEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int?>? serverUpdatedAt,
    Value<int?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? schemaVersion,
    Value<String>? moodKey,
    Value<int>? intensity,
    Value<String>? verifiedScriptureId,
    Value<String>? encouragementText,
    Value<bool>? usedAiEncouragement,
    Value<String>? personalNote,
    Value<int>? rowid,
  }) {
    return MoodEntriesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      serverUpdatedAt: serverUpdatedAt ?? this.serverUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      moodKey: moodKey ?? this.moodKey,
      intensity: intensity ?? this.intensity,
      verifiedScriptureId: verifiedScriptureId ?? this.verifiedScriptureId,
      encouragementText: encouragementText ?? this.encouragementText,
      usedAiEncouragement: usedAiEncouragement ?? this.usedAiEncouragement,
      personalNote: personalNote ?? this.personalNote,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (serverUpdatedAt.present) {
      map['server_updated_at'] = Variable<int>(serverUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (moodKey.present) {
      map['mood_key'] = Variable<String>(moodKey.value);
    }
    if (intensity.present) {
      map['intensity'] = Variable<int>(intensity.value);
    }
    if (verifiedScriptureId.present) {
      map['verified_scripture_id'] = Variable<String>(
        verifiedScriptureId.value,
      );
    }
    if (encouragementText.present) {
      map['encouragement_text'] = Variable<String>(encouragementText.value);
    }
    if (usedAiEncouragement.present) {
      map['used_ai_encouragement'] = Variable<bool>(usedAiEncouragement.value);
    }
    if (personalNote.present) {
      map['personal_note'] = Variable<String>(personalNote.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MoodEntriesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('serverUpdatedAt: $serverUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('moodKey: $moodKey, ')
          ..write('intensity: $intensity, ')
          ..write('verifiedScriptureId: $verifiedScriptureId, ')
          ..write('encouragementText: $encouragementText, ')
          ..write('usedAiEncouragement: $usedAiEncouragement, ')
          ..write('personalNote: $personalNote, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ScheduledRemindersTable extends ScheduledReminders
    with TableInfo<$ScheduledRemindersTable, ScheduledReminder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScheduledRemindersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<String> sourceId = GeneratedColumn<String>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notificationIdMeta = const VerificationMeta(
    'notificationId',
  );
  @override
  late final GeneratedColumn<int> notificationId = GeneratedColumn<int>(
    'notification_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextTriggerEpochMsMeta =
      const VerificationMeta('nextTriggerEpochMs');
  @override
  late final GeneratedColumn<int> nextTriggerEpochMs = GeneratedColumn<int>(
    'next_trigger_epoch_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _soundKeyMeta = const VerificationMeta(
    'soundKey',
  );
  @override
  late final GeneratedColumn<String> soundKey = GeneratedColumn<String>(
    'sound_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('gentle_chime'),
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
    sourceType,
    sourceId,
    notificationId,
    nextTriggerEpochMs,
    soundKey,
    active,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scheduled_reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScheduledReminder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTypeMeta);
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('notification_id')) {
      context.handle(
        _notificationIdMeta,
        notificationId.isAcceptableOrUnknown(
          data['notification_id']!,
          _notificationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_notificationIdMeta);
    }
    if (data.containsKey('next_trigger_epoch_ms')) {
      context.handle(
        _nextTriggerEpochMsMeta,
        nextTriggerEpochMs.isAcceptableOrUnknown(
          data['next_trigger_epoch_ms']!,
          _nextTriggerEpochMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nextTriggerEpochMsMeta);
    }
    if (data.containsKey('sound_key')) {
      context.handle(
        _soundKeyMeta,
        soundKey.isAcceptableOrUnknown(data['sound_key']!, _soundKeyMeta),
      );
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
  ScheduledReminder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScheduledReminder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_id'],
      )!,
      notificationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}notification_id'],
      )!,
      nextTriggerEpochMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_trigger_epoch_ms'],
      )!,
      soundKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sound_key'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $ScheduledRemindersTable createAlias(String alias) {
    return $ScheduledRemindersTable(attachedDatabase, alias);
  }
}

class ScheduledReminder extends DataClass
    implements Insertable<ScheduledReminder> {
  final String id;
  final String sourceType;
  final String sourceId;
  final int notificationId;
  final int nextTriggerEpochMs;
  final String soundKey;
  final bool active;
  const ScheduledReminder({
    required this.id,
    required this.sourceType,
    required this.sourceId,
    required this.notificationId,
    required this.nextTriggerEpochMs,
    required this.soundKey,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['source_type'] = Variable<String>(sourceType);
    map['source_id'] = Variable<String>(sourceId);
    map['notification_id'] = Variable<int>(notificationId);
    map['next_trigger_epoch_ms'] = Variable<int>(nextTriggerEpochMs);
    map['sound_key'] = Variable<String>(soundKey);
    map['active'] = Variable<bool>(active);
    return map;
  }

  ScheduledRemindersCompanion toCompanion(bool nullToAbsent) {
    return ScheduledRemindersCompanion(
      id: Value(id),
      sourceType: Value(sourceType),
      sourceId: Value(sourceId),
      notificationId: Value(notificationId),
      nextTriggerEpochMs: Value(nextTriggerEpochMs),
      soundKey: Value(soundKey),
      active: Value(active),
    );
  }

  factory ScheduledReminder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScheduledReminder(
      id: serializer.fromJson<String>(json['id']),
      sourceType: serializer.fromJson<String>(json['sourceType']),
      sourceId: serializer.fromJson<String>(json['sourceId']),
      notificationId: serializer.fromJson<int>(json['notificationId']),
      nextTriggerEpochMs: serializer.fromJson<int>(json['nextTriggerEpochMs']),
      soundKey: serializer.fromJson<String>(json['soundKey']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sourceType': serializer.toJson<String>(sourceType),
      'sourceId': serializer.toJson<String>(sourceId),
      'notificationId': serializer.toJson<int>(notificationId),
      'nextTriggerEpochMs': serializer.toJson<int>(nextTriggerEpochMs),
      'soundKey': serializer.toJson<String>(soundKey),
      'active': serializer.toJson<bool>(active),
    };
  }

  ScheduledReminder copyWith({
    String? id,
    String? sourceType,
    String? sourceId,
    int? notificationId,
    int? nextTriggerEpochMs,
    String? soundKey,
    bool? active,
  }) => ScheduledReminder(
    id: id ?? this.id,
    sourceType: sourceType ?? this.sourceType,
    sourceId: sourceId ?? this.sourceId,
    notificationId: notificationId ?? this.notificationId,
    nextTriggerEpochMs: nextTriggerEpochMs ?? this.nextTriggerEpochMs,
    soundKey: soundKey ?? this.soundKey,
    active: active ?? this.active,
  );
  ScheduledReminder copyWithCompanion(ScheduledRemindersCompanion data) {
    return ScheduledReminder(
      id: data.id.present ? data.id.value : this.id,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      notificationId: data.notificationId.present
          ? data.notificationId.value
          : this.notificationId,
      nextTriggerEpochMs: data.nextTriggerEpochMs.present
          ? data.nextTriggerEpochMs.value
          : this.nextTriggerEpochMs,
      soundKey: data.soundKey.present ? data.soundKey.value : this.soundKey,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScheduledReminder(')
          ..write('id: $id, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceId: $sourceId, ')
          ..write('notificationId: $notificationId, ')
          ..write('nextTriggerEpochMs: $nextTriggerEpochMs, ')
          ..write('soundKey: $soundKey, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sourceType,
    sourceId,
    notificationId,
    nextTriggerEpochMs,
    soundKey,
    active,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScheduledReminder &&
          other.id == this.id &&
          other.sourceType == this.sourceType &&
          other.sourceId == this.sourceId &&
          other.notificationId == this.notificationId &&
          other.nextTriggerEpochMs == this.nextTriggerEpochMs &&
          other.soundKey == this.soundKey &&
          other.active == this.active);
}

class ScheduledRemindersCompanion extends UpdateCompanion<ScheduledReminder> {
  final Value<String> id;
  final Value<String> sourceType;
  final Value<String> sourceId;
  final Value<int> notificationId;
  final Value<int> nextTriggerEpochMs;
  final Value<String> soundKey;
  final Value<bool> active;
  final Value<int> rowid;
  const ScheduledRemindersCompanion({
    this.id = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.notificationId = const Value.absent(),
    this.nextTriggerEpochMs = const Value.absent(),
    this.soundKey = const Value.absent(),
    this.active = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ScheduledRemindersCompanion.insert({
    required String id,
    required String sourceType,
    required String sourceId,
    required int notificationId,
    required int nextTriggerEpochMs,
    this.soundKey = const Value.absent(),
    this.active = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sourceType = Value(sourceType),
       sourceId = Value(sourceId),
       notificationId = Value(notificationId),
       nextTriggerEpochMs = Value(nextTriggerEpochMs);
  static Insertable<ScheduledReminder> custom({
    Expression<String>? id,
    Expression<String>? sourceType,
    Expression<String>? sourceId,
    Expression<int>? notificationId,
    Expression<int>? nextTriggerEpochMs,
    Expression<String>? soundKey,
    Expression<bool>? active,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceType != null) 'source_type': sourceType,
      if (sourceId != null) 'source_id': sourceId,
      if (notificationId != null) 'notification_id': notificationId,
      if (nextTriggerEpochMs != null)
        'next_trigger_epoch_ms': nextTriggerEpochMs,
      if (soundKey != null) 'sound_key': soundKey,
      if (active != null) 'active': active,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ScheduledRemindersCompanion copyWith({
    Value<String>? id,
    Value<String>? sourceType,
    Value<String>? sourceId,
    Value<int>? notificationId,
    Value<int>? nextTriggerEpochMs,
    Value<String>? soundKey,
    Value<bool>? active,
    Value<int>? rowid,
  }) {
    return ScheduledRemindersCompanion(
      id: id ?? this.id,
      sourceType: sourceType ?? this.sourceType,
      sourceId: sourceId ?? this.sourceId,
      notificationId: notificationId ?? this.notificationId,
      nextTriggerEpochMs: nextTriggerEpochMs ?? this.nextTriggerEpochMs,
      soundKey: soundKey ?? this.soundKey,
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
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<String>(sourceId.value);
    }
    if (notificationId.present) {
      map['notification_id'] = Variable<int>(notificationId.value);
    }
    if (nextTriggerEpochMs.present) {
      map['next_trigger_epoch_ms'] = Variable<int>(nextTriggerEpochMs.value);
    }
    if (soundKey.present) {
      map['sound_key'] = Variable<String>(soundKey.value);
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
    return (StringBuffer('ScheduledRemindersCompanion(')
          ..write('id: $id, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceId: $sourceId, ')
          ..write('notificationId: $notificationId, ')
          ..write('nextTriggerEpochMs: $nextTriggerEpochMs, ')
          ..write('soundKey: $soundKey, ')
          ..write('active: $active, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncOutboxEntriesTable extends SyncOutboxEntries
    with TableInfo<$SyncOutboxEntriesTable, SyncOutboxEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncOutboxEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextRetryAtMeta = const VerificationMeta(
    'nextRetryAt',
  );
  @override
  late final GeneratedColumn<int> nextRetryAt = GeneratedColumn<int>(
    'next_retry_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    entityType,
    entityId,
    operation,
    payloadJson,
    retryCount,
    lastError,
    createdAt,
    nextRetryAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_outbox_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncOutboxEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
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
    if (data.containsKey('next_retry_at')) {
      context.handle(
        _nextRetryAtMeta,
        nextRetryAt.isAcceptableOrUnknown(
          data['next_retry_at']!,
          _nextRetryAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nextRetryAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncOutboxEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncOutboxEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      nextRetryAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_retry_at'],
      )!,
    );
  }

  @override
  $SyncOutboxEntriesTable createAlias(String alias) {
    return $SyncOutboxEntriesTable(attachedDatabase, alias);
  }
}

class SyncOutboxEntry extends DataClass implements Insertable<SyncOutboxEntry> {
  final String id;
  final String userId;
  final String entityType;
  final String entityId;
  final String operation;
  final String payloadJson;
  final int retryCount;
  final String? lastError;
  final int createdAt;
  final int nextRetryAt;
  const SyncOutboxEntry({
    required this.id,
    required this.userId,
    required this.entityType,
    required this.entityId,
    required this.operation,
    required this.payloadJson,
    required this.retryCount,
    this.lastError,
    required this.createdAt,
    required this.nextRetryAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    map['payload_json'] = Variable<String>(payloadJson);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['next_retry_at'] = Variable<int>(nextRetryAt);
    return map;
  }

  SyncOutboxEntriesCompanion toCompanion(bool nullToAbsent) {
    return SyncOutboxEntriesCompanion(
      id: Value(id),
      userId: Value(userId),
      entityType: Value(entityType),
      entityId: Value(entityId),
      operation: Value(operation),
      payloadJson: Value(payloadJson),
      retryCount: Value(retryCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
      nextRetryAt: Value(nextRetryAt),
    );
  }

  factory SyncOutboxEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncOutboxEntry(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      nextRetryAt: serializer.fromJson<int>(json['nextRetryAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'retryCount': serializer.toJson<int>(retryCount),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<int>(createdAt),
      'nextRetryAt': serializer.toJson<int>(nextRetryAt),
    };
  }

  SyncOutboxEntry copyWith({
    String? id,
    String? userId,
    String? entityType,
    String? entityId,
    String? operation,
    String? payloadJson,
    int? retryCount,
    Value<String?> lastError = const Value.absent(),
    int? createdAt,
    int? nextRetryAt,
  }) => SyncOutboxEntry(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    operation: operation ?? this.operation,
    payloadJson: payloadJson ?? this.payloadJson,
    retryCount: retryCount ?? this.retryCount,
    lastError: lastError.present ? lastError.value : this.lastError,
    createdAt: createdAt ?? this.createdAt,
    nextRetryAt: nextRetryAt ?? this.nextRetryAt,
  );
  SyncOutboxEntry copyWithCompanion(SyncOutboxEntriesCompanion data) {
    return SyncOutboxEntry(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      nextRetryAt: data.nextRetryAt.present
          ? data.nextRetryAt.value
          : this.nextRetryAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxEntry(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('nextRetryAt: $nextRetryAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    entityType,
    entityId,
    operation,
    payloadJson,
    retryCount,
    lastError,
    createdAt,
    nextRetryAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncOutboxEntry &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.payloadJson == this.payloadJson &&
          other.retryCount == this.retryCount &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt &&
          other.nextRetryAt == this.nextRetryAt);
}

class SyncOutboxEntriesCompanion extends UpdateCompanion<SyncOutboxEntry> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<String> payloadJson;
  final Value<int> retryCount;
  final Value<String?> lastError;
  final Value<int> createdAt;
  final Value<int> nextRetryAt;
  final Value<int> rowid;
  const SyncOutboxEntriesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncOutboxEntriesCompanion.insert({
    required String id,
    required String userId,
    required String entityType,
    required String entityId,
    required String operation,
    required String payloadJson,
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    required int createdAt,
    required int nextRetryAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       entityType = Value(entityType),
       entityId = Value(entityId),
       operation = Value(operation),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt),
       nextRetryAt = Value(nextRetryAt);
  static Insertable<SyncOutboxEntry> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<String>? payloadJson,
    Expression<int>? retryCount,
    Expression<String>? lastError,
    Expression<int>? createdAt,
    Expression<int>? nextRetryAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (retryCount != null) 'retry_count': retryCount,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (nextRetryAt != null) 'next_retry_at': nextRetryAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncOutboxEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? operation,
    Value<String>? payloadJson,
    Value<int>? retryCount,
    Value<String?>? lastError,
    Value<int>? createdAt,
    Value<int>? nextRetryAt,
    Value<int>? rowid,
  }) {
    return SyncOutboxEntriesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      payloadJson: payloadJson ?? this.payloadJson,
      retryCount: retryCount ?? this.retryCount,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      nextRetryAt: nextRetryAt ?? this.nextRetryAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (nextRetryAt.present) {
      map['next_retry_at'] = Variable<int>(nextRetryAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxEntriesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$QavahDatabase extends GeneratedDatabase {
  _$QavahDatabase(QueryExecutor e) : super(e);
  $QavahDatabaseManager get managers => $QavahDatabaseManager(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $UserSettingsTableTable userSettingsTable =
      $UserSettingsTableTable(this);
  late final $PrayersTable prayers = $PrayersTable(this);
  late final $PrayerExceptionsTable prayerExceptions = $PrayerExceptionsTable(
    this,
  );
  late final $PrayerCompletionsTable prayerCompletions =
      $PrayerCompletionsTable(this);
  late final $FastingPlansTable fastingPlans = $FastingPlansTable(this);
  late final $FastingDaysTable fastingDays = $FastingDaysTable(this);
  late final $CalendarEventsTable calendarEvents = $CalendarEventsTable(this);
  late final $ExternalCalendarLinksTable externalCalendarLinks =
      $ExternalCalendarLinksTable(this);
  late final $JournalEntriesTable journalEntries = $JournalEntriesTable(this);
  late final $SavedScripturesTable savedScriptures = $SavedScripturesTable(
    this,
  );
  late final $MeditationsTable meditations = $MeditationsTable(this);
  late final $ReadingProgressEntriesTable readingProgressEntries =
      $ReadingProgressEntriesTable(this);
  late final $MoodEntriesTable moodEntries = $MoodEntriesTable(this);
  late final $ScheduledRemindersTable scheduledReminders =
      $ScheduledRemindersTable(this);
  late final $SyncOutboxEntriesTable syncOutboxEntries =
      $SyncOutboxEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userProfiles,
    userSettingsTable,
    prayers,
    prayerExceptions,
    prayerCompletions,
    fastingPlans,
    fastingDays,
    calendarEvents,
    externalCalendarLinks,
    journalEntries,
    savedScriptures,
    meditations,
    readingProgressEntries,
    moodEntries,
    scheduledReminders,
    syncOutboxEntries,
  ];
}

typedef $$UserProfilesTableCreateCompanionBuilder =
    UserProfilesCompanion Function({
      required String id,
      required String userId,
      required int createdAt,
      required int updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      Value<String> displayName,
      Value<String> email,
      Value<String?> dateOfBirthIso,
      Value<int> rowid,
    });
typedef $$UserProfilesTableUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      Value<String> displayName,
      Value<String> email,
      Value<String?> dateOfBirthIso,
      Value<int> rowid,
    });

class $$UserProfilesTableFilterComposer
    extends Composer<_$QavahDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateOfBirthIso => $composableBuilder(
    column: $table.dateOfBirthIso,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfilesTableOrderingComposer
    extends Composer<_$QavahDatabase, $UserProfilesTable> {
  $$UserProfilesTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateOfBirthIso => $composableBuilder(
    column: $table.dateOfBirthIso,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfilesTableAnnotationComposer
    extends Composer<_$QavahDatabase, $UserProfilesTable> {
  $$UserProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get dateOfBirthIso => $composableBuilder(
    column: $table.dateOfBirthIso,
    builder: (column) => column,
  );
}

class $$UserProfilesTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $UserProfilesTable,
          UserProfile,
          $$UserProfilesTableFilterComposer,
          $$UserProfilesTableOrderingComposer,
          $$UserProfilesTableAnnotationComposer,
          $$UserProfilesTableCreateCompanionBuilder,
          $$UserProfilesTableUpdateCompanionBuilder,
          (
            UserProfile,
            BaseReferences<_$QavahDatabase, $UserProfilesTable, UserProfile>,
          ),
          UserProfile,
          PrefetchHooks Function()
        > {
  $$UserProfilesTableTableManager(_$QavahDatabase db, $UserProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String?> dateOfBirthIso = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfilesCompanion(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                displayName: displayName,
                email: email,
                dateOfBirthIso: dateOfBirthIso,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required int createdAt,
                required int updatedAt,
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String?> dateOfBirthIso = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfilesCompanion.insert(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                displayName: displayName,
                email: email,
                dateOfBirthIso: dateOfBirthIso,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserProfilesTable, UserProfile>(table),
                  BaseReferences<
                    _$QavahDatabase,
                    $UserProfilesTable,
                    UserProfile
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $UserProfilesTable,
      UserProfile,
      $$UserProfilesTableFilterComposer,
      $$UserProfilesTableOrderingComposer,
      $$UserProfilesTableAnnotationComposer,
      $$UserProfilesTableCreateCompanionBuilder,
      $$UserProfilesTableUpdateCompanionBuilder,
      (
        UserProfile,
        BaseReferences<_$QavahDatabase, $UserProfilesTable, UserProfile>,
      ),
      UserProfile,
      PrefetchHooks Function()
    >;
typedef $$UserSettingsTableTableCreateCompanionBuilder =
    UserSettingsTableCompanion Function({
      required String userId,
      Value<String> themeMode,
      Value<String> appLocale,
      Value<String> defaultTranslation,
      Value<double> bibleFontSize,
      Value<double> bibleLineSpacing,
      Value<bool> showVerseNumbers,
      Value<int> firstDayOfWeek,
      Value<bool> notificationsEnabled,
      Value<bool> hapticsEnabled,
      Value<bool> biometricJournalLock,
      Value<bool> journalCloudSyncOptIn,
      Value<bool> aiMoodConsentOptIn,
      Value<bool> googleCalendarSyncEnabled,
      Value<bool> deviceCalendarSyncEnabled,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$UserSettingsTableTableUpdateCompanionBuilder =
    UserSettingsTableCompanion Function({
      Value<String> userId,
      Value<String> themeMode,
      Value<String> appLocale,
      Value<String> defaultTranslation,
      Value<double> bibleFontSize,
      Value<double> bibleLineSpacing,
      Value<bool> showVerseNumbers,
      Value<int> firstDayOfWeek,
      Value<bool> notificationsEnabled,
      Value<bool> hapticsEnabled,
      Value<bool> biometricJournalLock,
      Value<bool> journalCloudSyncOptIn,
      Value<bool> aiMoodConsentOptIn,
      Value<bool> googleCalendarSyncEnabled,
      Value<bool> deviceCalendarSyncEnabled,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$UserSettingsTableTableFilterComposer
    extends Composer<_$QavahDatabase, $UserSettingsTableTable> {
  $$UserSettingsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get appLocale => $composableBuilder(
    column: $table.appLocale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultTranslation => $composableBuilder(
    column: $table.defaultTranslation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bibleFontSize => $composableBuilder(
    column: $table.bibleFontSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bibleLineSpacing => $composableBuilder(
    column: $table.bibleLineSpacing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showVerseNumbers => $composableBuilder(
    column: $table.showVerseNumbers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get firstDayOfWeek => $composableBuilder(
    column: $table.firstDayOfWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hapticsEnabled => $composableBuilder(
    column: $table.hapticsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get biometricJournalLock => $composableBuilder(
    column: $table.biometricJournalLock,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get journalCloudSyncOptIn => $composableBuilder(
    column: $table.journalCloudSyncOptIn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get aiMoodConsentOptIn => $composableBuilder(
    column: $table.aiMoodConsentOptIn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get googleCalendarSyncEnabled => $composableBuilder(
    column: $table.googleCalendarSyncEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deviceCalendarSyncEnabled => $composableBuilder(
    column: $table.deviceCalendarSyncEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserSettingsTableTableOrderingComposer
    extends Composer<_$QavahDatabase, $UserSettingsTableTable> {
  $$UserSettingsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get appLocale => $composableBuilder(
    column: $table.appLocale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultTranslation => $composableBuilder(
    column: $table.defaultTranslation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bibleFontSize => $composableBuilder(
    column: $table.bibleFontSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bibleLineSpacing => $composableBuilder(
    column: $table.bibleLineSpacing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showVerseNumbers => $composableBuilder(
    column: $table.showVerseNumbers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get firstDayOfWeek => $composableBuilder(
    column: $table.firstDayOfWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hapticsEnabled => $composableBuilder(
    column: $table.hapticsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get biometricJournalLock => $composableBuilder(
    column: $table.biometricJournalLock,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get journalCloudSyncOptIn => $composableBuilder(
    column: $table.journalCloudSyncOptIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get aiMoodConsentOptIn => $composableBuilder(
    column: $table.aiMoodConsentOptIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get googleCalendarSyncEnabled => $composableBuilder(
    column: $table.googleCalendarSyncEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deviceCalendarSyncEnabled => $composableBuilder(
    column: $table.deviceCalendarSyncEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserSettingsTableTableAnnotationComposer
    extends Composer<_$QavahDatabase, $UserSettingsTableTable> {
  $$UserSettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<String> get appLocale =>
      $composableBuilder(column: $table.appLocale, builder: (column) => column);

  GeneratedColumn<String> get defaultTranslation => $composableBuilder(
    column: $table.defaultTranslation,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bibleFontSize => $composableBuilder(
    column: $table.bibleFontSize,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bibleLineSpacing => $composableBuilder(
    column: $table.bibleLineSpacing,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get showVerseNumbers => $composableBuilder(
    column: $table.showVerseNumbers,
    builder: (column) => column,
  );

  GeneratedColumn<int> get firstDayOfWeek => $composableBuilder(
    column: $table.firstDayOfWeek,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hapticsEnabled => $composableBuilder(
    column: $table.hapticsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get biometricJournalLock => $composableBuilder(
    column: $table.biometricJournalLock,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get journalCloudSyncOptIn => $composableBuilder(
    column: $table.journalCloudSyncOptIn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get aiMoodConsentOptIn => $composableBuilder(
    column: $table.aiMoodConsentOptIn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get googleCalendarSyncEnabled => $composableBuilder(
    column: $table.googleCalendarSyncEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deviceCalendarSyncEnabled => $composableBuilder(
    column: $table.deviceCalendarSyncEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserSettingsTableTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $UserSettingsTableTable,
          UserSettingsTableData,
          $$UserSettingsTableTableFilterComposer,
          $$UserSettingsTableTableOrderingComposer,
          $$UserSettingsTableTableAnnotationComposer,
          $$UserSettingsTableTableCreateCompanionBuilder,
          $$UserSettingsTableTableUpdateCompanionBuilder,
          (
            UserSettingsTableData,
            BaseReferences<
              _$QavahDatabase,
              $UserSettingsTableTable,
              UserSettingsTableData
            >,
          ),
          UserSettingsTableData,
          PrefetchHooks Function()
        > {
  $$UserSettingsTableTableTableManager(
    _$QavahDatabase db,
    $UserSettingsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserSettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserSettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserSettingsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> appLocale = const Value.absent(),
                Value<String> defaultTranslation = const Value.absent(),
                Value<double> bibleFontSize = const Value.absent(),
                Value<double> bibleLineSpacing = const Value.absent(),
                Value<bool> showVerseNumbers = const Value.absent(),
                Value<int> firstDayOfWeek = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<bool> hapticsEnabled = const Value.absent(),
                Value<bool> biometricJournalLock = const Value.absent(),
                Value<bool> journalCloudSyncOptIn = const Value.absent(),
                Value<bool> aiMoodConsentOptIn = const Value.absent(),
                Value<bool> googleCalendarSyncEnabled = const Value.absent(),
                Value<bool> deviceCalendarSyncEnabled = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserSettingsTableCompanion(
                userId: userId,
                themeMode: themeMode,
                appLocale: appLocale,
                defaultTranslation: defaultTranslation,
                bibleFontSize: bibleFontSize,
                bibleLineSpacing: bibleLineSpacing,
                showVerseNumbers: showVerseNumbers,
                firstDayOfWeek: firstDayOfWeek,
                notificationsEnabled: notificationsEnabled,
                hapticsEnabled: hapticsEnabled,
                biometricJournalLock: biometricJournalLock,
                journalCloudSyncOptIn: journalCloudSyncOptIn,
                aiMoodConsentOptIn: aiMoodConsentOptIn,
                googleCalendarSyncEnabled: googleCalendarSyncEnabled,
                deviceCalendarSyncEnabled: deviceCalendarSyncEnabled,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                Value<String> themeMode = const Value.absent(),
                Value<String> appLocale = const Value.absent(),
                Value<String> defaultTranslation = const Value.absent(),
                Value<double> bibleFontSize = const Value.absent(),
                Value<double> bibleLineSpacing = const Value.absent(),
                Value<bool> showVerseNumbers = const Value.absent(),
                Value<int> firstDayOfWeek = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<bool> hapticsEnabled = const Value.absent(),
                Value<bool> biometricJournalLock = const Value.absent(),
                Value<bool> journalCloudSyncOptIn = const Value.absent(),
                Value<bool> aiMoodConsentOptIn = const Value.absent(),
                Value<bool> googleCalendarSyncEnabled = const Value.absent(),
                Value<bool> deviceCalendarSyncEnabled = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserSettingsTableCompanion.insert(
                userId: userId,
                themeMode: themeMode,
                appLocale: appLocale,
                defaultTranslation: defaultTranslation,
                bibleFontSize: bibleFontSize,
                bibleLineSpacing: bibleLineSpacing,
                showVerseNumbers: showVerseNumbers,
                firstDayOfWeek: firstDayOfWeek,
                notificationsEnabled: notificationsEnabled,
                hapticsEnabled: hapticsEnabled,
                biometricJournalLock: biometricJournalLock,
                journalCloudSyncOptIn: journalCloudSyncOptIn,
                aiMoodConsentOptIn: aiMoodConsentOptIn,
                googleCalendarSyncEnabled: googleCalendarSyncEnabled,
                deviceCalendarSyncEnabled: deviceCalendarSyncEnabled,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserSettingsTableTable, UserSettingsTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$QavahDatabase,
                    $UserSettingsTableTable,
                    UserSettingsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserSettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $UserSettingsTableTable,
      UserSettingsTableData,
      $$UserSettingsTableTableFilterComposer,
      $$UserSettingsTableTableOrderingComposer,
      $$UserSettingsTableTableAnnotationComposer,
      $$UserSettingsTableTableCreateCompanionBuilder,
      $$UserSettingsTableTableUpdateCompanionBuilder,
      (
        UserSettingsTableData,
        BaseReferences<
          _$QavahDatabase,
          $UserSettingsTableTable,
          UserSettingsTableData
        >,
      ),
      UserSettingsTableData,
      PrefetchHooks Function()
    >;
typedef $$PrayersTableCreateCompanionBuilder = PrayersCompanion Function({
  required String id,
  required String userId,
  required int createdAt,
  required int updatedAt,
  Value<int?> serverUpdatedAt,
  Value<int?> deletedAt,
  Value<String> syncStatus,
  Value<int> schemaVersion,
  required String title,
  Value<String> description,
  required int timeOfDayMinutes,
  Value<String> recurrenceRule,
  Value<String?> recurrenceEndDateIso,
  Value<int> reminderMinutesBefore,
  Value<String> soundKey,
  Value<bool> reminderEnabled,
  Value<int> rowid,
});
typedef $$PrayersTableUpdateCompanionBuilder = PrayersCompanion Function({
  Value<String> id,
  Value<String> userId,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int?> serverUpdatedAt,
  Value<int?> deletedAt,
  Value<String> syncStatus,
  Value<int> schemaVersion,
  Value<String> title,
  Value<String> description,
  Value<int> timeOfDayMinutes,
  Value<String> recurrenceRule,
  Value<String?> recurrenceEndDateIso,
  Value<int> reminderMinutesBefore,
  Value<String> soundKey,
  Value<bool> reminderEnabled,
  Value<int> rowid,
});

class $$PrayersTableFilterComposer
    extends Composer<_$QavahDatabase, $PrayersTable> {
  $$PrayersTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timeOfDayMinutes => $composableBuilder(
    column: $table.timeOfDayMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recurrenceEndDateIso => $composableBuilder(
    column: $table.recurrenceEndDateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderMinutesBefore => $composableBuilder(
    column: $table.reminderMinutesBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get soundKey => $composableBuilder(
    column: $table.soundKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PrayersTableOrderingComposer
    extends Composer<_$QavahDatabase, $PrayersTable> {
  $$PrayersTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timeOfDayMinutes => $composableBuilder(
    column: $table.timeOfDayMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recurrenceEndDateIso => $composableBuilder(
    column: $table.recurrenceEndDateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderMinutesBefore => $composableBuilder(
    column: $table.reminderMinutesBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get soundKey => $composableBuilder(
    column: $table.soundKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PrayersTableAnnotationComposer
    extends Composer<_$QavahDatabase, $PrayersTable> {
  $$PrayersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get timeOfDayMinutes => $composableBuilder(
    column: $table.timeOfDayMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recurrenceEndDateIso => $composableBuilder(
    column: $table.recurrenceEndDateIso,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderMinutesBefore => $composableBuilder(
    column: $table.reminderMinutesBefore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get soundKey =>
      $composableBuilder(column: $table.soundKey, builder: (column) => column);

  GeneratedColumn<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => column,
  );
}

class $$PrayersTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $PrayersTable,
          Prayer,
          $$PrayersTableFilterComposer,
          $$PrayersTableOrderingComposer,
          $$PrayersTableAnnotationComposer,
          $$PrayersTableCreateCompanionBuilder,
          $$PrayersTableUpdateCompanionBuilder,
          (Prayer, BaseReferences<_$QavahDatabase, $PrayersTable, Prayer>),
          Prayer,
          PrefetchHooks Function()
        > {
  $$PrayersTableTableManager(_$QavahDatabase db, $PrayersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrayersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrayersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrayersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> timeOfDayMinutes = const Value.absent(),
                Value<String> recurrenceRule = const Value.absent(),
                Value<String?> recurrenceEndDateIso = const Value.absent(),
                Value<int> reminderMinutesBefore = const Value.absent(),
                Value<String> soundKey = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrayersCompanion(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                title: title,
                description: description,
                timeOfDayMinutes: timeOfDayMinutes,
                recurrenceRule: recurrenceRule,
                recurrenceEndDateIso: recurrenceEndDateIso,
                reminderMinutesBefore: reminderMinutesBefore,
                soundKey: soundKey,
                reminderEnabled: reminderEnabled,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required int createdAt,
                required int updatedAt,
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                required String title,
                Value<String> description = const Value.absent(),
                required int timeOfDayMinutes,
                Value<String> recurrenceRule = const Value.absent(),
                Value<String?> recurrenceEndDateIso = const Value.absent(),
                Value<int> reminderMinutesBefore = const Value.absent(),
                Value<String> soundKey = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrayersCompanion.insert(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                title: title,
                description: description,
                timeOfDayMinutes: timeOfDayMinutes,
                recurrenceRule: recurrenceRule,
                recurrenceEndDateIso: recurrenceEndDateIso,
                reminderMinutesBefore: reminderMinutesBefore,
                soundKey: soundKey,
                reminderEnabled: reminderEnabled,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PrayersTable, Prayer>(table),
                  BaseReferences<_$QavahDatabase, $PrayersTable, Prayer>(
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

typedef $$PrayersTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $PrayersTable,
      Prayer,
      $$PrayersTableFilterComposer,
      $$PrayersTableOrderingComposer,
      $$PrayersTableAnnotationComposer,
      $$PrayersTableCreateCompanionBuilder,
      $$PrayersTableUpdateCompanionBuilder,
      (Prayer, BaseReferences<_$QavahDatabase, $PrayersTable, Prayer>),
      Prayer,
      PrefetchHooks Function()
    >;
typedef $$PrayerExceptionsTableCreateCompanionBuilder =
    PrayerExceptionsCompanion Function({
      required String id,
      required String userId,
      required int createdAt,
      required int updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      required String prayerId,
      required String dateIso,
      Value<bool> isSkipped,
      Value<int?> overrideTimeMinutes,
      Value<String?> overrideTitle,
      Value<int> rowid,
    });
typedef $$PrayerExceptionsTableUpdateCompanionBuilder =
    PrayerExceptionsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      Value<String> prayerId,
      Value<String> dateIso,
      Value<bool> isSkipped,
      Value<int?> overrideTimeMinutes,
      Value<String?> overrideTitle,
      Value<int> rowid,
    });

class $$PrayerExceptionsTableFilterComposer
    extends Composer<_$QavahDatabase, $PrayerExceptionsTable> {
  $$PrayerExceptionsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prayerId => $composableBuilder(
    column: $table.prayerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSkipped => $composableBuilder(
    column: $table.isSkipped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get overrideTimeMinutes => $composableBuilder(
    column: $table.overrideTimeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get overrideTitle => $composableBuilder(
    column: $table.overrideTitle,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PrayerExceptionsTableOrderingComposer
    extends Composer<_$QavahDatabase, $PrayerExceptionsTable> {
  $$PrayerExceptionsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prayerId => $composableBuilder(
    column: $table.prayerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSkipped => $composableBuilder(
    column: $table.isSkipped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get overrideTimeMinutes => $composableBuilder(
    column: $table.overrideTimeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get overrideTitle => $composableBuilder(
    column: $table.overrideTitle,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PrayerExceptionsTableAnnotationComposer
    extends Composer<_$QavahDatabase, $PrayerExceptionsTable> {
  $$PrayerExceptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get prayerId =>
      $composableBuilder(column: $table.prayerId, builder: (column) => column);

  GeneratedColumn<String> get dateIso =>
      $composableBuilder(column: $table.dateIso, builder: (column) => column);

  GeneratedColumn<bool> get isSkipped =>
      $composableBuilder(column: $table.isSkipped, builder: (column) => column);

  GeneratedColumn<int> get overrideTimeMinutes => $composableBuilder(
    column: $table.overrideTimeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get overrideTitle => $composableBuilder(
    column: $table.overrideTitle,
    builder: (column) => column,
  );
}

class $$PrayerExceptionsTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $PrayerExceptionsTable,
          PrayerException,
          $$PrayerExceptionsTableFilterComposer,
          $$PrayerExceptionsTableOrderingComposer,
          $$PrayerExceptionsTableAnnotationComposer,
          $$PrayerExceptionsTableCreateCompanionBuilder,
          $$PrayerExceptionsTableUpdateCompanionBuilder,
          (
            PrayerException,
            BaseReferences<
              _$QavahDatabase,
              $PrayerExceptionsTable,
              PrayerException
            >,
          ),
          PrayerException,
          PrefetchHooks Function()
        > {
  $$PrayerExceptionsTableTableManager(
    _$QavahDatabase db,
    $PrayerExceptionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrayerExceptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrayerExceptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrayerExceptionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> prayerId = const Value.absent(),
                Value<String> dateIso = const Value.absent(),
                Value<bool> isSkipped = const Value.absent(),
                Value<int?> overrideTimeMinutes = const Value.absent(),
                Value<String?> overrideTitle = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrayerExceptionsCompanion(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                prayerId: prayerId,
                dateIso: dateIso,
                isSkipped: isSkipped,
                overrideTimeMinutes: overrideTimeMinutes,
                overrideTitle: overrideTitle,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required int createdAt,
                required int updatedAt,
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                required String prayerId,
                required String dateIso,
                Value<bool> isSkipped = const Value.absent(),
                Value<int?> overrideTimeMinutes = const Value.absent(),
                Value<String?> overrideTitle = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrayerExceptionsCompanion.insert(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                prayerId: prayerId,
                dateIso: dateIso,
                isSkipped: isSkipped,
                overrideTimeMinutes: overrideTimeMinutes,
                overrideTitle: overrideTitle,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PrayerExceptionsTable, PrayerException>(table),
                  BaseReferences<
                    _$QavahDatabase,
                    $PrayerExceptionsTable,
                    PrayerException
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PrayerExceptionsTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $PrayerExceptionsTable,
      PrayerException,
      $$PrayerExceptionsTableFilterComposer,
      $$PrayerExceptionsTableOrderingComposer,
      $$PrayerExceptionsTableAnnotationComposer,
      $$PrayerExceptionsTableCreateCompanionBuilder,
      $$PrayerExceptionsTableUpdateCompanionBuilder,
      (
        PrayerException,
        BaseReferences<
          _$QavahDatabase,
          $PrayerExceptionsTable,
          PrayerException
        >,
      ),
      PrayerException,
      PrefetchHooks Function()
    >;
typedef $$PrayerCompletionsTableCreateCompanionBuilder =
    PrayerCompletionsCompanion Function({
      required String id,
      required String userId,
      required int createdAt,
      required int updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      required String prayerId,
      required String dateIso,
      required int completedAt,
      Value<int> rowid,
    });
typedef $$PrayerCompletionsTableUpdateCompanionBuilder =
    PrayerCompletionsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      Value<String> prayerId,
      Value<String> dateIso,
      Value<int> completedAt,
      Value<int> rowid,
    });

class $$PrayerCompletionsTableFilterComposer
    extends Composer<_$QavahDatabase, $PrayerCompletionsTable> {
  $$PrayerCompletionsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prayerId => $composableBuilder(
    column: $table.prayerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PrayerCompletionsTableOrderingComposer
    extends Composer<_$QavahDatabase, $PrayerCompletionsTable> {
  $$PrayerCompletionsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prayerId => $composableBuilder(
    column: $table.prayerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PrayerCompletionsTableAnnotationComposer
    extends Composer<_$QavahDatabase, $PrayerCompletionsTable> {
  $$PrayerCompletionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get prayerId =>
      $composableBuilder(column: $table.prayerId, builder: (column) => column);

  GeneratedColumn<String> get dateIso =>
      $composableBuilder(column: $table.dateIso, builder: (column) => column);

  GeneratedColumn<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$PrayerCompletionsTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $PrayerCompletionsTable,
          PrayerCompletion,
          $$PrayerCompletionsTableFilterComposer,
          $$PrayerCompletionsTableOrderingComposer,
          $$PrayerCompletionsTableAnnotationComposer,
          $$PrayerCompletionsTableCreateCompanionBuilder,
          $$PrayerCompletionsTableUpdateCompanionBuilder,
          (
            PrayerCompletion,
            BaseReferences<
              _$QavahDatabase,
              $PrayerCompletionsTable,
              PrayerCompletion
            >,
          ),
          PrayerCompletion,
          PrefetchHooks Function()
        > {
  $$PrayerCompletionsTableTableManager(
    _$QavahDatabase db,
    $PrayerCompletionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrayerCompletionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrayerCompletionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrayerCompletionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> prayerId = const Value.absent(),
                Value<String> dateIso = const Value.absent(),
                Value<int> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrayerCompletionsCompanion(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                prayerId: prayerId,
                dateIso: dateIso,
                completedAt: completedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required int createdAt,
                required int updatedAt,
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                required String prayerId,
                required String dateIso,
                required int completedAt,
                Value<int> rowid = const Value.absent(),
              }) => PrayerCompletionsCompanion.insert(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                prayerId: prayerId,
                dateIso: dateIso,
                completedAt: completedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PrayerCompletionsTable, PrayerCompletion>(table),
                  BaseReferences<
                    _$QavahDatabase,
                    $PrayerCompletionsTable,
                    PrayerCompletion
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PrayerCompletionsTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $PrayerCompletionsTable,
      PrayerCompletion,
      $$PrayerCompletionsTableFilterComposer,
      $$PrayerCompletionsTableOrderingComposer,
      $$PrayerCompletionsTableAnnotationComposer,
      $$PrayerCompletionsTableCreateCompanionBuilder,
      $$PrayerCompletionsTableUpdateCompanionBuilder,
      (
        PrayerCompletion,
        BaseReferences<
          _$QavahDatabase,
          $PrayerCompletionsTable,
          PrayerCompletion
        >,
      ),
      PrayerCompletion,
      PrefetchHooks Function()
    >;
typedef $$FastingPlansTableCreateCompanionBuilder =
    FastingPlansCompanion Function({
      required String id,
      required String userId,
      required int createdAt,
      required int updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      required String title,
      required String fastingType,
      Value<String?> themeKey,
      required String startDateIso,
      required String endDateIso,
      Value<String> reminderTimesJson,
      Value<String> notes,
      Value<int> rowid,
    });
typedef $$FastingPlansTableUpdateCompanionBuilder =
    FastingPlansCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      Value<String> title,
      Value<String> fastingType,
      Value<String?> themeKey,
      Value<String> startDateIso,
      Value<String> endDateIso,
      Value<String> reminderTimesJson,
      Value<String> notes,
      Value<int> rowid,
    });

class $$FastingPlansTableFilterComposer
    extends Composer<_$QavahDatabase, $FastingPlansTable> {
  $$FastingPlansTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fastingType => $composableBuilder(
    column: $table.fastingType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeKey => $composableBuilder(
    column: $table.themeKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDateIso => $composableBuilder(
    column: $table.startDateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDateIso => $composableBuilder(
    column: $table.endDateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderTimesJson => $composableBuilder(
    column: $table.reminderTimesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FastingPlansTableOrderingComposer
    extends Composer<_$QavahDatabase, $FastingPlansTable> {
  $$FastingPlansTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fastingType => $composableBuilder(
    column: $table.fastingType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeKey => $composableBuilder(
    column: $table.themeKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDateIso => $composableBuilder(
    column: $table.startDateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDateIso => $composableBuilder(
    column: $table.endDateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderTimesJson => $composableBuilder(
    column: $table.reminderTimesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FastingPlansTableAnnotationComposer
    extends Composer<_$QavahDatabase, $FastingPlansTable> {
  $$FastingPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get fastingType => $composableBuilder(
    column: $table.fastingType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeKey =>
      $composableBuilder(column: $table.themeKey, builder: (column) => column);

  GeneratedColumn<String> get startDateIso => $composableBuilder(
    column: $table.startDateIso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get endDateIso => $composableBuilder(
    column: $table.endDateIso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reminderTimesJson => $composableBuilder(
    column: $table.reminderTimesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$FastingPlansTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $FastingPlansTable,
          FastingPlan,
          $$FastingPlansTableFilterComposer,
          $$FastingPlansTableOrderingComposer,
          $$FastingPlansTableAnnotationComposer,
          $$FastingPlansTableCreateCompanionBuilder,
          $$FastingPlansTableUpdateCompanionBuilder,
          (
            FastingPlan,
            BaseReferences<_$QavahDatabase, $FastingPlansTable, FastingPlan>,
          ),
          FastingPlan,
          PrefetchHooks Function()
        > {
  $$FastingPlansTableTableManager(_$QavahDatabase db, $FastingPlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FastingPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FastingPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FastingPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> fastingType = const Value.absent(),
                Value<String?> themeKey = const Value.absent(),
                Value<String> startDateIso = const Value.absent(),
                Value<String> endDateIso = const Value.absent(),
                Value<String> reminderTimesJson = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FastingPlansCompanion(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                title: title,
                fastingType: fastingType,
                themeKey: themeKey,
                startDateIso: startDateIso,
                endDateIso: endDateIso,
                reminderTimesJson: reminderTimesJson,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required int createdAt,
                required int updatedAt,
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                required String title,
                required String fastingType,
                Value<String?> themeKey = const Value.absent(),
                required String startDateIso,
                required String endDateIso,
                Value<String> reminderTimesJson = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FastingPlansCompanion.insert(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                title: title,
                fastingType: fastingType,
                themeKey: themeKey,
                startDateIso: startDateIso,
                endDateIso: endDateIso,
                reminderTimesJson: reminderTimesJson,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FastingPlansTable, FastingPlan>(table),
                  BaseReferences<
                    _$QavahDatabase,
                    $FastingPlansTable,
                    FastingPlan
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FastingPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $FastingPlansTable,
      FastingPlan,
      $$FastingPlansTableFilterComposer,
      $$FastingPlansTableOrderingComposer,
      $$FastingPlansTableAnnotationComposer,
      $$FastingPlansTableCreateCompanionBuilder,
      $$FastingPlansTableUpdateCompanionBuilder,
      (
        FastingPlan,
        BaseReferences<_$QavahDatabase, $FastingPlansTable, FastingPlan>,
      ),
      FastingPlan,
      PrefetchHooks Function()
    >;
typedef $$FastingDaysTableCreateCompanionBuilder =
    FastingDaysCompanion Function({
      required String id,
      required String userId,
      required int createdAt,
      required int updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      required String fastingPlanId,
      required String dateIso,
      required int dayNumber,
      Value<String> focusTitle,
      Value<String> scriptureRef,
      Value<String> prayerPoints,
      Value<String> personalNote,
      Value<bool> completed,
      Value<int> rowid,
    });
typedef $$FastingDaysTableUpdateCompanionBuilder =
    FastingDaysCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      Value<String> fastingPlanId,
      Value<String> dateIso,
      Value<int> dayNumber,
      Value<String> focusTitle,
      Value<String> scriptureRef,
      Value<String> prayerPoints,
      Value<String> personalNote,
      Value<bool> completed,
      Value<int> rowid,
    });

class $$FastingDaysTableFilterComposer
    extends Composer<_$QavahDatabase, $FastingDaysTable> {
  $$FastingDaysTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fastingPlanId => $composableBuilder(
    column: $table.fastingPlanId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayNumber => $composableBuilder(
    column: $table.dayNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get focusTitle => $composableBuilder(
    column: $table.focusTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scriptureRef => $composableBuilder(
    column: $table.scriptureRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prayerPoints => $composableBuilder(
    column: $table.prayerPoints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get personalNote => $composableBuilder(
    column: $table.personalNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FastingDaysTableOrderingComposer
    extends Composer<_$QavahDatabase, $FastingDaysTable> {
  $$FastingDaysTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fastingPlanId => $composableBuilder(
    column: $table.fastingPlanId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayNumber => $composableBuilder(
    column: $table.dayNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get focusTitle => $composableBuilder(
    column: $table.focusTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scriptureRef => $composableBuilder(
    column: $table.scriptureRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prayerPoints => $composableBuilder(
    column: $table.prayerPoints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get personalNote => $composableBuilder(
    column: $table.personalNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FastingDaysTableAnnotationComposer
    extends Composer<_$QavahDatabase, $FastingDaysTable> {
  $$FastingDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fastingPlanId => $composableBuilder(
    column: $table.fastingPlanId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dateIso =>
      $composableBuilder(column: $table.dateIso, builder: (column) => column);

  GeneratedColumn<int> get dayNumber =>
      $composableBuilder(column: $table.dayNumber, builder: (column) => column);

  GeneratedColumn<String> get focusTitle => $composableBuilder(
    column: $table.focusTitle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scriptureRef => $composableBuilder(
    column: $table.scriptureRef,
    builder: (column) => column,
  );

  GeneratedColumn<String> get prayerPoints => $composableBuilder(
    column: $table.prayerPoints,
    builder: (column) => column,
  );

  GeneratedColumn<String> get personalNote => $composableBuilder(
    column: $table.personalNote,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);
}

class $$FastingDaysTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $FastingDaysTable,
          FastingDay,
          $$FastingDaysTableFilterComposer,
          $$FastingDaysTableOrderingComposer,
          $$FastingDaysTableAnnotationComposer,
          $$FastingDaysTableCreateCompanionBuilder,
          $$FastingDaysTableUpdateCompanionBuilder,
          (
            FastingDay,
            BaseReferences<_$QavahDatabase, $FastingDaysTable, FastingDay>,
          ),
          FastingDay,
          PrefetchHooks Function()
        > {
  $$FastingDaysTableTableManager(_$QavahDatabase db, $FastingDaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FastingDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FastingDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FastingDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> fastingPlanId = const Value.absent(),
                Value<String> dateIso = const Value.absent(),
                Value<int> dayNumber = const Value.absent(),
                Value<String> focusTitle = const Value.absent(),
                Value<String> scriptureRef = const Value.absent(),
                Value<String> prayerPoints = const Value.absent(),
                Value<String> personalNote = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FastingDaysCompanion(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                fastingPlanId: fastingPlanId,
                dateIso: dateIso,
                dayNumber: dayNumber,
                focusTitle: focusTitle,
                scriptureRef: scriptureRef,
                prayerPoints: prayerPoints,
                personalNote: personalNote,
                completed: completed,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required int createdAt,
                required int updatedAt,
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                required String fastingPlanId,
                required String dateIso,
                required int dayNumber,
                Value<String> focusTitle = const Value.absent(),
                Value<String> scriptureRef = const Value.absent(),
                Value<String> prayerPoints = const Value.absent(),
                Value<String> personalNote = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FastingDaysCompanion.insert(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                fastingPlanId: fastingPlanId,
                dateIso: dateIso,
                dayNumber: dayNumber,
                focusTitle: focusTitle,
                scriptureRef: scriptureRef,
                prayerPoints: prayerPoints,
                personalNote: personalNote,
                completed: completed,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FastingDaysTable, FastingDay>(table),
                  BaseReferences<
                    _$QavahDatabase,
                    $FastingDaysTable,
                    FastingDay
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FastingDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $FastingDaysTable,
      FastingDay,
      $$FastingDaysTableFilterComposer,
      $$FastingDaysTableOrderingComposer,
      $$FastingDaysTableAnnotationComposer,
      $$FastingDaysTableCreateCompanionBuilder,
      $$FastingDaysTableUpdateCompanionBuilder,
      (
        FastingDay,
        BaseReferences<_$QavahDatabase, $FastingDaysTable, FastingDay>,
      ),
      FastingDay,
      PrefetchHooks Function()
    >;
typedef $$CalendarEventsTableCreateCompanionBuilder =
    CalendarEventsCompanion Function({
      required String id,
      required String userId,
      required int createdAt,
      required int updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      required String title,
      required String category,
      required String dateIso,
      Value<int?> startMinutes,
      Value<int?> durationMinutes,
      Value<String?> recurrenceRule,
      Value<String> notes,
      Value<String?> linkedEntityId,
      Value<int> rowid,
    });
typedef $$CalendarEventsTableUpdateCompanionBuilder =
    CalendarEventsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      Value<String> title,
      Value<String> category,
      Value<String> dateIso,
      Value<int?> startMinutes,
      Value<int?> durationMinutes,
      Value<String?> recurrenceRule,
      Value<String> notes,
      Value<String?> linkedEntityId,
      Value<int> rowid,
    });

class $$CalendarEventsTableFilterComposer
    extends Composer<_$QavahDatabase, $CalendarEventsTable> {
  $$CalendarEventsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedEntityId => $composableBuilder(
    column: $table.linkedEntityId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CalendarEventsTableOrderingComposer
    extends Composer<_$QavahDatabase, $CalendarEventsTable> {
  $$CalendarEventsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateIso => $composableBuilder(
    column: $table.dateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedEntityId => $composableBuilder(
    column: $table.linkedEntityId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CalendarEventsTableAnnotationComposer
    extends Composer<_$QavahDatabase, $CalendarEventsTable> {
  $$CalendarEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get dateIso =>
      $composableBuilder(column: $table.dateIso, builder: (column) => column);

  GeneratedColumn<int> get startMinutes => $composableBuilder(
    column: $table.startMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recurrenceRule => $composableBuilder(
    column: $table.recurrenceRule,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get linkedEntityId => $composableBuilder(
    column: $table.linkedEntityId,
    builder: (column) => column,
  );
}

class $$CalendarEventsTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $CalendarEventsTable,
          CalendarEvent,
          $$CalendarEventsTableFilterComposer,
          $$CalendarEventsTableOrderingComposer,
          $$CalendarEventsTableAnnotationComposer,
          $$CalendarEventsTableCreateCompanionBuilder,
          $$CalendarEventsTableUpdateCompanionBuilder,
          (
            CalendarEvent,
            BaseReferences<
              _$QavahDatabase,
              $CalendarEventsTable,
              CalendarEvent
            >,
          ),
          CalendarEvent,
          PrefetchHooks Function()
        > {
  $$CalendarEventsTableTableManager(
    _$QavahDatabase db,
    $CalendarEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CalendarEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CalendarEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CalendarEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> dateIso = const Value.absent(),
                Value<int?> startMinutes = const Value.absent(),
                Value<int?> durationMinutes = const Value.absent(),
                Value<String?> recurrenceRule = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String?> linkedEntityId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CalendarEventsCompanion(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                title: title,
                category: category,
                dateIso: dateIso,
                startMinutes: startMinutes,
                durationMinutes: durationMinutes,
                recurrenceRule: recurrenceRule,
                notes: notes,
                linkedEntityId: linkedEntityId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required int createdAt,
                required int updatedAt,
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                required String title,
                required String category,
                required String dateIso,
                Value<int?> startMinutes = const Value.absent(),
                Value<int?> durationMinutes = const Value.absent(),
                Value<String?> recurrenceRule = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String?> linkedEntityId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CalendarEventsCompanion.insert(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                title: title,
                category: category,
                dateIso: dateIso,
                startMinutes: startMinutes,
                durationMinutes: durationMinutes,
                recurrenceRule: recurrenceRule,
                notes: notes,
                linkedEntityId: linkedEntityId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CalendarEventsTable, CalendarEvent>(table),
                  BaseReferences<
                    _$QavahDatabase,
                    $CalendarEventsTable,
                    CalendarEvent
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CalendarEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $CalendarEventsTable,
      CalendarEvent,
      $$CalendarEventsTableFilterComposer,
      $$CalendarEventsTableOrderingComposer,
      $$CalendarEventsTableAnnotationComposer,
      $$CalendarEventsTableCreateCompanionBuilder,
      $$CalendarEventsTableUpdateCompanionBuilder,
      (
        CalendarEvent,
        BaseReferences<_$QavahDatabase, $CalendarEventsTable, CalendarEvent>,
      ),
      CalendarEvent,
      PrefetchHooks Function()
    >;
typedef $$ExternalCalendarLinksTableCreateCompanionBuilder =
    ExternalCalendarLinksCompanion Function({
      required String id,
      required String qavahEventId,
      required String provider,
      required String externalCalendarId,
      required String externalEventId,
      required int lastSyncedAt,
      Value<int> rowid,
    });
typedef $$ExternalCalendarLinksTableUpdateCompanionBuilder =
    ExternalCalendarLinksCompanion Function({
      Value<String> id,
      Value<String> qavahEventId,
      Value<String> provider,
      Value<String> externalCalendarId,
      Value<String> externalEventId,
      Value<int> lastSyncedAt,
      Value<int> rowid,
    });

class $$ExternalCalendarLinksTableFilterComposer
    extends Composer<_$QavahDatabase, $ExternalCalendarLinksTable> {
  $$ExternalCalendarLinksTableFilterComposer({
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

  ColumnFilters<String> get qavahEventId => $composableBuilder(
    column: $table.qavahEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get externalCalendarId => $composableBuilder(
    column: $table.externalCalendarId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get externalEventId => $composableBuilder(
    column: $table.externalEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExternalCalendarLinksTableOrderingComposer
    extends Composer<_$QavahDatabase, $ExternalCalendarLinksTable> {
  $$ExternalCalendarLinksTableOrderingComposer({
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

  ColumnOrderings<String> get qavahEventId => $composableBuilder(
    column: $table.qavahEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get externalCalendarId => $composableBuilder(
    column: $table.externalCalendarId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get externalEventId => $composableBuilder(
    column: $table.externalEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExternalCalendarLinksTableAnnotationComposer
    extends Composer<_$QavahDatabase, $ExternalCalendarLinksTable> {
  $$ExternalCalendarLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get qavahEventId => $composableBuilder(
    column: $table.qavahEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get provider =>
      $composableBuilder(column: $table.provider, builder: (column) => column);

  GeneratedColumn<String> get externalCalendarId => $composableBuilder(
    column: $table.externalCalendarId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get externalEventId => $composableBuilder(
    column: $table.externalEventId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );
}

class $$ExternalCalendarLinksTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $ExternalCalendarLinksTable,
          ExternalCalendarLink,
          $$ExternalCalendarLinksTableFilterComposer,
          $$ExternalCalendarLinksTableOrderingComposer,
          $$ExternalCalendarLinksTableAnnotationComposer,
          $$ExternalCalendarLinksTableCreateCompanionBuilder,
          $$ExternalCalendarLinksTableUpdateCompanionBuilder,
          (
            ExternalCalendarLink,
            BaseReferences<
              _$QavahDatabase,
              $ExternalCalendarLinksTable,
              ExternalCalendarLink
            >,
          ),
          ExternalCalendarLink,
          PrefetchHooks Function()
        > {
  $$ExternalCalendarLinksTableTableManager(
    _$QavahDatabase db,
    $ExternalCalendarLinksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExternalCalendarLinksTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ExternalCalendarLinksTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ExternalCalendarLinksTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> qavahEventId = const Value.absent(),
                Value<String> provider = const Value.absent(),
                Value<String> externalCalendarId = const Value.absent(),
                Value<String> externalEventId = const Value.absent(),
                Value<int> lastSyncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExternalCalendarLinksCompanion(
                id: id,
                qavahEventId: qavahEventId,
                provider: provider,
                externalCalendarId: externalCalendarId,
                externalEventId: externalEventId,
                lastSyncedAt: lastSyncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String qavahEventId,
                required String provider,
                required String externalCalendarId,
                required String externalEventId,
                required int lastSyncedAt,
                Value<int> rowid = const Value.absent(),
              }) => ExternalCalendarLinksCompanion.insert(
                id: id,
                qavahEventId: qavahEventId,
                provider: provider,
                externalCalendarId: externalCalendarId,
                externalEventId: externalEventId,
                lastSyncedAt: lastSyncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ExternalCalendarLinksTable,
                    ExternalCalendarLink
                  >(table),
                  BaseReferences<
                    _$QavahDatabase,
                    $ExternalCalendarLinksTable,
                    ExternalCalendarLink
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExternalCalendarLinksTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $ExternalCalendarLinksTable,
      ExternalCalendarLink,
      $$ExternalCalendarLinksTableFilterComposer,
      $$ExternalCalendarLinksTableOrderingComposer,
      $$ExternalCalendarLinksTableAnnotationComposer,
      $$ExternalCalendarLinksTableCreateCompanionBuilder,
      $$ExternalCalendarLinksTableUpdateCompanionBuilder,
      (
        ExternalCalendarLink,
        BaseReferences<
          _$QavahDatabase,
          $ExternalCalendarLinksTable,
          ExternalCalendarLink
        >,
      ),
      ExternalCalendarLink,
      PrefetchHooks Function()
    >;
typedef $$JournalEntriesTableCreateCompanionBuilder =
    JournalEntriesCompanion Function({
      required String id,
      required String userId,
      required int createdAt,
      required int updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      required String title,
      required String body,
      required String entryDateIso,
      Value<String?> linkedPrayerId,
      Value<String?> linkedFastingPlanId,
      Value<String?> linkedScriptureRef,
      Value<bool> isConflictCopy,
      Value<int> rowid,
    });
typedef $$JournalEntriesTableUpdateCompanionBuilder =
    JournalEntriesCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      Value<String> title,
      Value<String> body,
      Value<String> entryDateIso,
      Value<String?> linkedPrayerId,
      Value<String?> linkedFastingPlanId,
      Value<String?> linkedScriptureRef,
      Value<bool> isConflictCopy,
      Value<int> rowid,
    });

class $$JournalEntriesTableFilterComposer
    extends Composer<_$QavahDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryDateIso => $composableBuilder(
    column: $table.entryDateIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedPrayerId => $composableBuilder(
    column: $table.linkedPrayerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedFastingPlanId => $composableBuilder(
    column: $table.linkedFastingPlanId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedScriptureRef => $composableBuilder(
    column: $table.linkedScriptureRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isConflictCopy => $composableBuilder(
    column: $table.isConflictCopy,
    builder: (column) => ColumnFilters(column),
  );
}

class $$JournalEntriesTableOrderingComposer
    extends Composer<_$QavahDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryDateIso => $composableBuilder(
    column: $table.entryDateIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedPrayerId => $composableBuilder(
    column: $table.linkedPrayerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedFastingPlanId => $composableBuilder(
    column: $table.linkedFastingPlanId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedScriptureRef => $composableBuilder(
    column: $table.linkedScriptureRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isConflictCopy => $composableBuilder(
    column: $table.isConflictCopy,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JournalEntriesTableAnnotationComposer
    extends Composer<_$QavahDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get entryDateIso => $composableBuilder(
    column: $table.entryDateIso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedPrayerId => $composableBuilder(
    column: $table.linkedPrayerId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedFastingPlanId => $composableBuilder(
    column: $table.linkedFastingPlanId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedScriptureRef => $composableBuilder(
    column: $table.linkedScriptureRef,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isConflictCopy => $composableBuilder(
    column: $table.isConflictCopy,
    builder: (column) => column,
  );
}

class $$JournalEntriesTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $JournalEntriesTable,
          JournalEntry,
          $$JournalEntriesTableFilterComposer,
          $$JournalEntriesTableOrderingComposer,
          $$JournalEntriesTableAnnotationComposer,
          $$JournalEntriesTableCreateCompanionBuilder,
          $$JournalEntriesTableUpdateCompanionBuilder,
          (
            JournalEntry,
            BaseReferences<_$QavahDatabase, $JournalEntriesTable, JournalEntry>,
          ),
          JournalEntry,
          PrefetchHooks Function()
        > {
  $$JournalEntriesTableTableManager(
    _$QavahDatabase db,
    $JournalEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> entryDateIso = const Value.absent(),
                Value<String?> linkedPrayerId = const Value.absent(),
                Value<String?> linkedFastingPlanId = const Value.absent(),
                Value<String?> linkedScriptureRef = const Value.absent(),
                Value<bool> isConflictCopy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalEntriesCompanion(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                title: title,
                body: body,
                entryDateIso: entryDateIso,
                linkedPrayerId: linkedPrayerId,
                linkedFastingPlanId: linkedFastingPlanId,
                linkedScriptureRef: linkedScriptureRef,
                isConflictCopy: isConflictCopy,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required int createdAt,
                required int updatedAt,
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                required String title,
                required String body,
                required String entryDateIso,
                Value<String?> linkedPrayerId = const Value.absent(),
                Value<String?> linkedFastingPlanId = const Value.absent(),
                Value<String?> linkedScriptureRef = const Value.absent(),
                Value<bool> isConflictCopy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalEntriesCompanion.insert(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                title: title,
                body: body,
                entryDateIso: entryDateIso,
                linkedPrayerId: linkedPrayerId,
                linkedFastingPlanId: linkedFastingPlanId,
                linkedScriptureRef: linkedScriptureRef,
                isConflictCopy: isConflictCopy,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$JournalEntriesTable, JournalEntry>(table),
                  BaseReferences<
                    _$QavahDatabase,
                    $JournalEntriesTable,
                    JournalEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$JournalEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $JournalEntriesTable,
      JournalEntry,
      $$JournalEntriesTableFilterComposer,
      $$JournalEntriesTableOrderingComposer,
      $$JournalEntriesTableAnnotationComposer,
      $$JournalEntriesTableCreateCompanionBuilder,
      $$JournalEntriesTableUpdateCompanionBuilder,
      (
        JournalEntry,
        BaseReferences<_$QavahDatabase, $JournalEntriesTable, JournalEntry>,
      ),
      JournalEntry,
      PrefetchHooks Function()
    >;
typedef $$SavedScripturesTableCreateCompanionBuilder =
    SavedScripturesCompanion Function({
      required String id,
      required String userId,
      required int createdAt,
      required int updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      Value<String> translation,
      required int bookId,
      required int chapter,
      required int verseStart,
      required int verseEnd,
      required String kind,
      Value<String> noteText,
      Value<String?> strongsId,
      Value<int> rowid,
    });
typedef $$SavedScripturesTableUpdateCompanionBuilder =
    SavedScripturesCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      Value<String> translation,
      Value<int> bookId,
      Value<int> chapter,
      Value<int> verseStart,
      Value<int> verseEnd,
      Value<String> kind,
      Value<String> noteText,
      Value<String?> strongsId,
      Value<int> rowid,
    });

class $$SavedScripturesTableFilterComposer
    extends Composer<_$QavahDatabase, $SavedScripturesTable> {
  $$SavedScripturesTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get chapter => $composableBuilder(
    column: $table.chapter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get verseStart => $composableBuilder(
    column: $table.verseStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get verseEnd => $composableBuilder(
    column: $table.verseEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noteText => $composableBuilder(
    column: $table.noteText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get strongsId => $composableBuilder(
    column: $table.strongsId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SavedScripturesTableOrderingComposer
    extends Composer<_$QavahDatabase, $SavedScripturesTable> {
  $$SavedScripturesTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chapter => $composableBuilder(
    column: $table.chapter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get verseStart => $composableBuilder(
    column: $table.verseStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get verseEnd => $composableBuilder(
    column: $table.verseEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noteText => $composableBuilder(
    column: $table.noteText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get strongsId => $composableBuilder(
    column: $table.strongsId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavedScripturesTableAnnotationComposer
    extends Composer<_$QavahDatabase, $SavedScripturesTable> {
  $$SavedScripturesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bookId =>
      $composableBuilder(column: $table.bookId, builder: (column) => column);

  GeneratedColumn<int> get chapter =>
      $composableBuilder(column: $table.chapter, builder: (column) => column);

  GeneratedColumn<int> get verseStart => $composableBuilder(
    column: $table.verseStart,
    builder: (column) => column,
  );

  GeneratedColumn<int> get verseEnd =>
      $composableBuilder(column: $table.verseEnd, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get noteText =>
      $composableBuilder(column: $table.noteText, builder: (column) => column);

  GeneratedColumn<String> get strongsId =>
      $composableBuilder(column: $table.strongsId, builder: (column) => column);
}

class $$SavedScripturesTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $SavedScripturesTable,
          SavedScripture,
          $$SavedScripturesTableFilterComposer,
          $$SavedScripturesTableOrderingComposer,
          $$SavedScripturesTableAnnotationComposer,
          $$SavedScripturesTableCreateCompanionBuilder,
          $$SavedScripturesTableUpdateCompanionBuilder,
          (
            SavedScripture,
            BaseReferences<
              _$QavahDatabase,
              $SavedScripturesTable,
              SavedScripture
            >,
          ),
          SavedScripture,
          PrefetchHooks Function()
        > {
  $$SavedScripturesTableTableManager(
    _$QavahDatabase db,
    $SavedScripturesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedScripturesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedScripturesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedScripturesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> translation = const Value.absent(),
                Value<int> bookId = const Value.absent(),
                Value<int> chapter = const Value.absent(),
                Value<int> verseStart = const Value.absent(),
                Value<int> verseEnd = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> noteText = const Value.absent(),
                Value<String?> strongsId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SavedScripturesCompanion(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                translation: translation,
                bookId: bookId,
                chapter: chapter,
                verseStart: verseStart,
                verseEnd: verseEnd,
                kind: kind,
                noteText: noteText,
                strongsId: strongsId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required int createdAt,
                required int updatedAt,
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> translation = const Value.absent(),
                required int bookId,
                required int chapter,
                required int verseStart,
                required int verseEnd,
                required String kind,
                Value<String> noteText = const Value.absent(),
                Value<String?> strongsId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SavedScripturesCompanion.insert(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                translation: translation,
                bookId: bookId,
                chapter: chapter,
                verseStart: verseStart,
                verseEnd: verseEnd,
                kind: kind,
                noteText: noteText,
                strongsId: strongsId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavedScripturesTable, SavedScripture>(table),
                  BaseReferences<
                    _$QavahDatabase,
                    $SavedScripturesTable,
                    SavedScripture
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavedScripturesTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $SavedScripturesTable,
      SavedScripture,
      $$SavedScripturesTableFilterComposer,
      $$SavedScripturesTableOrderingComposer,
      $$SavedScripturesTableAnnotationComposer,
      $$SavedScripturesTableCreateCompanionBuilder,
      $$SavedScripturesTableUpdateCompanionBuilder,
      (
        SavedScripture,
        BaseReferences<_$QavahDatabase, $SavedScripturesTable, SavedScripture>,
      ),
      SavedScripture,
      PrefetchHooks Function()
    >;
typedef $$MeditationsTableCreateCompanionBuilder =
    MeditationsCompanion Function({
      required String id,
      required String userId,
      required int createdAt,
      required int updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      required String scriptureRef,
      Value<String> translation,
      required int bookId,
      required int chapter,
      required int verseStart,
      required int verseEnd,
      Value<String> reflectionNote,
      Value<int?> scheduledMinutes,
      Value<bool> reminderEnabled,
      Value<int> rowid,
    });
typedef $$MeditationsTableUpdateCompanionBuilder =
    MeditationsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      Value<String> scriptureRef,
      Value<String> translation,
      Value<int> bookId,
      Value<int> chapter,
      Value<int> verseStart,
      Value<int> verseEnd,
      Value<String> reflectionNote,
      Value<int?> scheduledMinutes,
      Value<bool> reminderEnabled,
      Value<int> rowid,
    });

class $$MeditationsTableFilterComposer
    extends Composer<_$QavahDatabase, $MeditationsTable> {
  $$MeditationsTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scriptureRef => $composableBuilder(
    column: $table.scriptureRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get chapter => $composableBuilder(
    column: $table.chapter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get verseStart => $composableBuilder(
    column: $table.verseStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get verseEnd => $composableBuilder(
    column: $table.verseEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reflectionNote => $composableBuilder(
    column: $table.reflectionNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scheduledMinutes => $composableBuilder(
    column: $table.scheduledMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MeditationsTableOrderingComposer
    extends Composer<_$QavahDatabase, $MeditationsTable> {
  $$MeditationsTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scriptureRef => $composableBuilder(
    column: $table.scriptureRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chapter => $composableBuilder(
    column: $table.chapter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get verseStart => $composableBuilder(
    column: $table.verseStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get verseEnd => $composableBuilder(
    column: $table.verseEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reflectionNote => $composableBuilder(
    column: $table.reflectionNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scheduledMinutes => $composableBuilder(
    column: $table.scheduledMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MeditationsTableAnnotationComposer
    extends Composer<_$QavahDatabase, $MeditationsTable> {
  $$MeditationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scriptureRef => $composableBuilder(
    column: $table.scriptureRef,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bookId =>
      $composableBuilder(column: $table.bookId, builder: (column) => column);

  GeneratedColumn<int> get chapter =>
      $composableBuilder(column: $table.chapter, builder: (column) => column);

  GeneratedColumn<int> get verseStart => $composableBuilder(
    column: $table.verseStart,
    builder: (column) => column,
  );

  GeneratedColumn<int> get verseEnd =>
      $composableBuilder(column: $table.verseEnd, builder: (column) => column);

  GeneratedColumn<String> get reflectionNote => $composableBuilder(
    column: $table.reflectionNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get scheduledMinutes => $composableBuilder(
    column: $table.scheduledMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => column,
  );
}

class $$MeditationsTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $MeditationsTable,
          Meditation,
          $$MeditationsTableFilterComposer,
          $$MeditationsTableOrderingComposer,
          $$MeditationsTableAnnotationComposer,
          $$MeditationsTableCreateCompanionBuilder,
          $$MeditationsTableUpdateCompanionBuilder,
          (
            Meditation,
            BaseReferences<_$QavahDatabase, $MeditationsTable, Meditation>,
          ),
          Meditation,
          PrefetchHooks Function()
        > {
  $$MeditationsTableTableManager(_$QavahDatabase db, $MeditationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MeditationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MeditationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MeditationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> scriptureRef = const Value.absent(),
                Value<String> translation = const Value.absent(),
                Value<int> bookId = const Value.absent(),
                Value<int> chapter = const Value.absent(),
                Value<int> verseStart = const Value.absent(),
                Value<int> verseEnd = const Value.absent(),
                Value<String> reflectionNote = const Value.absent(),
                Value<int?> scheduledMinutes = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeditationsCompanion(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                scriptureRef: scriptureRef,
                translation: translation,
                bookId: bookId,
                chapter: chapter,
                verseStart: verseStart,
                verseEnd: verseEnd,
                reflectionNote: reflectionNote,
                scheduledMinutes: scheduledMinutes,
                reminderEnabled: reminderEnabled,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required int createdAt,
                required int updatedAt,
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                required String scriptureRef,
                Value<String> translation = const Value.absent(),
                required int bookId,
                required int chapter,
                required int verseStart,
                required int verseEnd,
                Value<String> reflectionNote = const Value.absent(),
                Value<int?> scheduledMinutes = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeditationsCompanion.insert(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                scriptureRef: scriptureRef,
                translation: translation,
                bookId: bookId,
                chapter: chapter,
                verseStart: verseStart,
                verseEnd: verseEnd,
                reflectionNote: reflectionNote,
                scheduledMinutes: scheduledMinutes,
                reminderEnabled: reminderEnabled,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MeditationsTable, Meditation>(table),
                  BaseReferences<
                    _$QavahDatabase,
                    $MeditationsTable,
                    Meditation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MeditationsTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $MeditationsTable,
      Meditation,
      $$MeditationsTableFilterComposer,
      $$MeditationsTableOrderingComposer,
      $$MeditationsTableAnnotationComposer,
      $$MeditationsTableCreateCompanionBuilder,
      $$MeditationsTableUpdateCompanionBuilder,
      (
        Meditation,
        BaseReferences<_$QavahDatabase, $MeditationsTable, Meditation>,
      ),
      Meditation,
      PrefetchHooks Function()
    >;
typedef $$ReadingProgressEntriesTableCreateCompanionBuilder =
    ReadingProgressEntriesCompanion Function({
      required String id,
      required String userId,
      required int createdAt,
      required int updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      Value<String> translation,
      required int bookId,
      required int chapter,
      Value<int> lastVerse,
      required int readAt,
      Value<int> rowid,
    });
typedef $$ReadingProgressEntriesTableUpdateCompanionBuilder =
    ReadingProgressEntriesCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      Value<String> translation,
      Value<int> bookId,
      Value<int> chapter,
      Value<int> lastVerse,
      Value<int> readAt,
      Value<int> rowid,
    });

class $$ReadingProgressEntriesTableFilterComposer
    extends Composer<_$QavahDatabase, $ReadingProgressEntriesTable> {
  $$ReadingProgressEntriesTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get chapter => $composableBuilder(
    column: $table.chapter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastVerse => $composableBuilder(
    column: $table.lastVerse,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReadingProgressEntriesTableOrderingComposer
    extends Composer<_$QavahDatabase, $ReadingProgressEntriesTable> {
  $$ReadingProgressEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chapter => $composableBuilder(
    column: $table.chapter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastVerse => $composableBuilder(
    column: $table.lastVerse,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReadingProgressEntriesTableAnnotationComposer
    extends Composer<_$QavahDatabase, $ReadingProgressEntriesTable> {
  $$ReadingProgressEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bookId =>
      $composableBuilder(column: $table.bookId, builder: (column) => column);

  GeneratedColumn<int> get chapter =>
      $composableBuilder(column: $table.chapter, builder: (column) => column);

  GeneratedColumn<int> get lastVerse =>
      $composableBuilder(column: $table.lastVerse, builder: (column) => column);

  GeneratedColumn<int> get readAt =>
      $composableBuilder(column: $table.readAt, builder: (column) => column);
}

class $$ReadingProgressEntriesTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $ReadingProgressEntriesTable,
          ReadingProgressEntry,
          $$ReadingProgressEntriesTableFilterComposer,
          $$ReadingProgressEntriesTableOrderingComposer,
          $$ReadingProgressEntriesTableAnnotationComposer,
          $$ReadingProgressEntriesTableCreateCompanionBuilder,
          $$ReadingProgressEntriesTableUpdateCompanionBuilder,
          (
            ReadingProgressEntry,
            BaseReferences<
              _$QavahDatabase,
              $ReadingProgressEntriesTable,
              ReadingProgressEntry
            >,
          ),
          ReadingProgressEntry,
          PrefetchHooks Function()
        > {
  $$ReadingProgressEntriesTableTableManager(
    _$QavahDatabase db,
    $ReadingProgressEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReadingProgressEntriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ReadingProgressEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ReadingProgressEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> translation = const Value.absent(),
                Value<int> bookId = const Value.absent(),
                Value<int> chapter = const Value.absent(),
                Value<int> lastVerse = const Value.absent(),
                Value<int> readAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReadingProgressEntriesCompanion(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                translation: translation,
                bookId: bookId,
                chapter: chapter,
                lastVerse: lastVerse,
                readAt: readAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required int createdAt,
                required int updatedAt,
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> translation = const Value.absent(),
                required int bookId,
                required int chapter,
                Value<int> lastVerse = const Value.absent(),
                required int readAt,
                Value<int> rowid = const Value.absent(),
              }) => ReadingProgressEntriesCompanion.insert(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                translation: translation,
                bookId: bookId,
                chapter: chapter,
                lastVerse: lastVerse,
                readAt: readAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ReadingProgressEntriesTable,
                    ReadingProgressEntry
                  >(table),
                  BaseReferences<
                    _$QavahDatabase,
                    $ReadingProgressEntriesTable,
                    ReadingProgressEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReadingProgressEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $ReadingProgressEntriesTable,
      ReadingProgressEntry,
      $$ReadingProgressEntriesTableFilterComposer,
      $$ReadingProgressEntriesTableOrderingComposer,
      $$ReadingProgressEntriesTableAnnotationComposer,
      $$ReadingProgressEntriesTableCreateCompanionBuilder,
      $$ReadingProgressEntriesTableUpdateCompanionBuilder,
      (
        ReadingProgressEntry,
        BaseReferences<
          _$QavahDatabase,
          $ReadingProgressEntriesTable,
          ReadingProgressEntry
        >,
      ),
      ReadingProgressEntry,
      PrefetchHooks Function()
    >;
typedef $$MoodEntriesTableCreateCompanionBuilder =
    MoodEntriesCompanion Function({
      required String id,
      required String userId,
      required int createdAt,
      required int updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      required String moodKey,
      required int intensity,
      required String verifiedScriptureId,
      required String encouragementText,
      Value<bool> usedAiEncouragement,
      Value<String> personalNote,
      Value<int> rowid,
    });
typedef $$MoodEntriesTableUpdateCompanionBuilder =
    MoodEntriesCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int?> serverUpdatedAt,
      Value<int?> deletedAt,
      Value<String> syncStatus,
      Value<int> schemaVersion,
      Value<String> moodKey,
      Value<int> intensity,
      Value<String> verifiedScriptureId,
      Value<String> encouragementText,
      Value<bool> usedAiEncouragement,
      Value<String> personalNote,
      Value<int> rowid,
    });

class $$MoodEntriesTableFilterComposer
    extends Composer<_$QavahDatabase, $MoodEntriesTable> {
  $$MoodEntriesTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moodKey => $composableBuilder(
    column: $table.moodKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verifiedScriptureId => $composableBuilder(
    column: $table.verifiedScriptureId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get encouragementText => $composableBuilder(
    column: $table.encouragementText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get usedAiEncouragement => $composableBuilder(
    column: $table.usedAiEncouragement,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get personalNote => $composableBuilder(
    column: $table.personalNote,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MoodEntriesTableOrderingComposer
    extends Composer<_$QavahDatabase, $MoodEntriesTable> {
  $$MoodEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moodKey => $composableBuilder(
    column: $table.moodKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verifiedScriptureId => $composableBuilder(
    column: $table.verifiedScriptureId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get encouragementText => $composableBuilder(
    column: $table.encouragementText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get usedAiEncouragement => $composableBuilder(
    column: $table.usedAiEncouragement,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get personalNote => $composableBuilder(
    column: $table.personalNote,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MoodEntriesTableAnnotationComposer
    extends Composer<_$QavahDatabase, $MoodEntriesTable> {
  $$MoodEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get serverUpdatedAt => $composableBuilder(
    column: $table.serverUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get moodKey =>
      $composableBuilder(column: $table.moodKey, builder: (column) => column);

  GeneratedColumn<int> get intensity =>
      $composableBuilder(column: $table.intensity, builder: (column) => column);

  GeneratedColumn<String> get verifiedScriptureId => $composableBuilder(
    column: $table.verifiedScriptureId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get encouragementText => $composableBuilder(
    column: $table.encouragementText,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get usedAiEncouragement => $composableBuilder(
    column: $table.usedAiEncouragement,
    builder: (column) => column,
  );

  GeneratedColumn<String> get personalNote => $composableBuilder(
    column: $table.personalNote,
    builder: (column) => column,
  );
}

class $$MoodEntriesTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $MoodEntriesTable,
          MoodEntry,
          $$MoodEntriesTableFilterComposer,
          $$MoodEntriesTableOrderingComposer,
          $$MoodEntriesTableAnnotationComposer,
          $$MoodEntriesTableCreateCompanionBuilder,
          $$MoodEntriesTableUpdateCompanionBuilder,
          (
            MoodEntry,
            BaseReferences<_$QavahDatabase, $MoodEntriesTable, MoodEntry>,
          ),
          MoodEntry,
          PrefetchHooks Function()
        > {
  $$MoodEntriesTableTableManager(_$QavahDatabase db, $MoodEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MoodEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MoodEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MoodEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> moodKey = const Value.absent(),
                Value<int> intensity = const Value.absent(),
                Value<String> verifiedScriptureId = const Value.absent(),
                Value<String> encouragementText = const Value.absent(),
                Value<bool> usedAiEncouragement = const Value.absent(),
                Value<String> personalNote = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MoodEntriesCompanion(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                moodKey: moodKey,
                intensity: intensity,
                verifiedScriptureId: verifiedScriptureId,
                encouragementText: encouragementText,
                usedAiEncouragement: usedAiEncouragement,
                personalNote: personalNote,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required int createdAt,
                required int updatedAt,
                Value<int?> serverUpdatedAt = const Value.absent(),
                Value<int?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                required String moodKey,
                required int intensity,
                required String verifiedScriptureId,
                required String encouragementText,
                Value<bool> usedAiEncouragement = const Value.absent(),
                Value<String> personalNote = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MoodEntriesCompanion.insert(
                id: id,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                serverUpdatedAt: serverUpdatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                schemaVersion: schemaVersion,
                moodKey: moodKey,
                intensity: intensity,
                verifiedScriptureId: verifiedScriptureId,
                encouragementText: encouragementText,
                usedAiEncouragement: usedAiEncouragement,
                personalNote: personalNote,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MoodEntriesTable, MoodEntry>(table),
                  BaseReferences<_$QavahDatabase, $MoodEntriesTable, MoodEntry>(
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

typedef $$MoodEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $MoodEntriesTable,
      MoodEntry,
      $$MoodEntriesTableFilterComposer,
      $$MoodEntriesTableOrderingComposer,
      $$MoodEntriesTableAnnotationComposer,
      $$MoodEntriesTableCreateCompanionBuilder,
      $$MoodEntriesTableUpdateCompanionBuilder,
      (
        MoodEntry,
        BaseReferences<_$QavahDatabase, $MoodEntriesTable, MoodEntry>,
      ),
      MoodEntry,
      PrefetchHooks Function()
    >;
typedef $$ScheduledRemindersTableCreateCompanionBuilder =
    ScheduledRemindersCompanion Function({
      required String id,
      required String sourceType,
      required String sourceId,
      required int notificationId,
      required int nextTriggerEpochMs,
      Value<String> soundKey,
      Value<bool> active,
      Value<int> rowid,
    });
typedef $$ScheduledRemindersTableUpdateCompanionBuilder =
    ScheduledRemindersCompanion Function({
      Value<String> id,
      Value<String> sourceType,
      Value<String> sourceId,
      Value<int> notificationId,
      Value<int> nextTriggerEpochMs,
      Value<String> soundKey,
      Value<bool> active,
      Value<int> rowid,
    });

class $$ScheduledRemindersTableFilterComposer
    extends Composer<_$QavahDatabase, $ScheduledRemindersTable> {
  $$ScheduledRemindersTableFilterComposer({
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

  ColumnFilters<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextTriggerEpochMs => $composableBuilder(
    column: $table.nextTriggerEpochMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get soundKey => $composableBuilder(
    column: $table.soundKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ScheduledRemindersTableOrderingComposer
    extends Composer<_$QavahDatabase, $ScheduledRemindersTable> {
  $$ScheduledRemindersTableOrderingComposer({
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

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextTriggerEpochMs => $composableBuilder(
    column: $table.nextTriggerEpochMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get soundKey => $composableBuilder(
    column: $table.soundKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ScheduledRemindersTableAnnotationComposer
    extends Composer<_$QavahDatabase, $ScheduledRemindersTable> {
  $$ScheduledRemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceId =>
      $composableBuilder(column: $table.sourceId, builder: (column) => column);

  GeneratedColumn<int> get notificationId => $composableBuilder(
    column: $table.notificationId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nextTriggerEpochMs => $composableBuilder(
    column: $table.nextTriggerEpochMs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get soundKey =>
      $composableBuilder(column: $table.soundKey, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);
}

class $$ScheduledRemindersTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $ScheduledRemindersTable,
          ScheduledReminder,
          $$ScheduledRemindersTableFilterComposer,
          $$ScheduledRemindersTableOrderingComposer,
          $$ScheduledRemindersTableAnnotationComposer,
          $$ScheduledRemindersTableCreateCompanionBuilder,
          $$ScheduledRemindersTableUpdateCompanionBuilder,
          (
            ScheduledReminder,
            BaseReferences<
              _$QavahDatabase,
              $ScheduledRemindersTable,
              ScheduledReminder
            >,
          ),
          ScheduledReminder,
          PrefetchHooks Function()
        > {
  $$ScheduledRemindersTableTableManager(
    _$QavahDatabase db,
    $ScheduledRemindersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScheduledRemindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScheduledRemindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ScheduledRemindersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sourceType = const Value.absent(),
                Value<String> sourceId = const Value.absent(),
                Value<int> notificationId = const Value.absent(),
                Value<int> nextTriggerEpochMs = const Value.absent(),
                Value<String> soundKey = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScheduledRemindersCompanion(
                id: id,
                sourceType: sourceType,
                sourceId: sourceId,
                notificationId: notificationId,
                nextTriggerEpochMs: nextTriggerEpochMs,
                soundKey: soundKey,
                active: active,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sourceType,
                required String sourceId,
                required int notificationId,
                required int nextTriggerEpochMs,
                Value<String> soundKey = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScheduledRemindersCompanion.insert(
                id: id,
                sourceType: sourceType,
                sourceId: sourceId,
                notificationId: notificationId,
                nextTriggerEpochMs: nextTriggerEpochMs,
                soundKey: soundKey,
                active: active,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ScheduledRemindersTable, ScheduledReminder>(
                    table,
                  ),
                  BaseReferences<
                    _$QavahDatabase,
                    $ScheduledRemindersTable,
                    ScheduledReminder
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ScheduledRemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $ScheduledRemindersTable,
      ScheduledReminder,
      $$ScheduledRemindersTableFilterComposer,
      $$ScheduledRemindersTableOrderingComposer,
      $$ScheduledRemindersTableAnnotationComposer,
      $$ScheduledRemindersTableCreateCompanionBuilder,
      $$ScheduledRemindersTableUpdateCompanionBuilder,
      (
        ScheduledReminder,
        BaseReferences<
          _$QavahDatabase,
          $ScheduledRemindersTable,
          ScheduledReminder
        >,
      ),
      ScheduledReminder,
      PrefetchHooks Function()
    >;
typedef $$SyncOutboxEntriesTableCreateCompanionBuilder =
    SyncOutboxEntriesCompanion Function({
      required String id,
      required String userId,
      required String entityType,
      required String entityId,
      required String operation,
      required String payloadJson,
      Value<int> retryCount,
      Value<String?> lastError,
      required int createdAt,
      required int nextRetryAt,
      Value<int> rowid,
    });
typedef $$SyncOutboxEntriesTableUpdateCompanionBuilder =
    SyncOutboxEntriesCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> entityType,
      Value<String> entityId,
      Value<String> operation,
      Value<String> payloadJson,
      Value<int> retryCount,
      Value<String?> lastError,
      Value<int> createdAt,
      Value<int> nextRetryAt,
      Value<int> rowid,
    });

class $$SyncOutboxEntriesTableFilterComposer
    extends Composer<_$QavahDatabase, $SyncOutboxEntriesTable> {
  $$SyncOutboxEntriesTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncOutboxEntriesTableOrderingComposer
    extends Composer<_$QavahDatabase, $SyncOutboxEntriesTable> {
  $$SyncOutboxEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncOutboxEntriesTableAnnotationComposer
    extends Composer<_$QavahDatabase, $SyncOutboxEntriesTable> {
  $$SyncOutboxEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => column,
  );
}

class $$SyncOutboxEntriesTableTableManager
    extends
        RootTableManager<
          _$QavahDatabase,
          $SyncOutboxEntriesTable,
          SyncOutboxEntry,
          $$SyncOutboxEntriesTableFilterComposer,
          $$SyncOutboxEntriesTableOrderingComposer,
          $$SyncOutboxEntriesTableAnnotationComposer,
          $$SyncOutboxEntriesTableCreateCompanionBuilder,
          $$SyncOutboxEntriesTableUpdateCompanionBuilder,
          (
            SyncOutboxEntry,
            BaseReferences<
              _$QavahDatabase,
              $SyncOutboxEntriesTable,
              SyncOutboxEntry
            >,
          ),
          SyncOutboxEntry,
          PrefetchHooks Function()
        > {
  $$SyncOutboxEntriesTableTableManager(
    _$QavahDatabase db,
    $SyncOutboxEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncOutboxEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncOutboxEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncOutboxEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> nextRetryAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncOutboxEntriesCompanion(
                id: id,
                userId: userId,
                entityType: entityType,
                entityId: entityId,
                operation: operation,
                payloadJson: payloadJson,
                retryCount: retryCount,
                lastError: lastError,
                createdAt: createdAt,
                nextRetryAt: nextRetryAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String entityType,
                required String entityId,
                required String operation,
                required String payloadJson,
                Value<int> retryCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                required int createdAt,
                required int nextRetryAt,
                Value<int> rowid = const Value.absent(),
              }) => SyncOutboxEntriesCompanion.insert(
                id: id,
                userId: userId,
                entityType: entityType,
                entityId: entityId,
                operation: operation,
                payloadJson: payloadJson,
                retryCount: retryCount,
                lastError: lastError,
                createdAt: createdAt,
                nextRetryAt: nextRetryAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncOutboxEntriesTable, SyncOutboxEntry>(table),
                  BaseReferences<
                    _$QavahDatabase,
                    $SyncOutboxEntriesTable,
                    SyncOutboxEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncOutboxEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$QavahDatabase,
      $SyncOutboxEntriesTable,
      SyncOutboxEntry,
      $$SyncOutboxEntriesTableFilterComposer,
      $$SyncOutboxEntriesTableOrderingComposer,
      $$SyncOutboxEntriesTableAnnotationComposer,
      $$SyncOutboxEntriesTableCreateCompanionBuilder,
      $$SyncOutboxEntriesTableUpdateCompanionBuilder,
      (
        SyncOutboxEntry,
        BaseReferences<
          _$QavahDatabase,
          $SyncOutboxEntriesTable,
          SyncOutboxEntry
        >,
      ),
      SyncOutboxEntry,
      PrefetchHooks Function()
    >;

class $QavahDatabaseManager {
  final _$QavahDatabase _db;
  $QavahDatabaseManager(this._db);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$UserSettingsTableTableTableManager get userSettingsTable =>
      $$UserSettingsTableTableTableManager(_db, _db.userSettingsTable);
  $$PrayersTableTableManager get prayers =>
      $$PrayersTableTableManager(_db, _db.prayers);
  $$PrayerExceptionsTableTableManager get prayerExceptions =>
      $$PrayerExceptionsTableTableManager(_db, _db.prayerExceptions);
  $$PrayerCompletionsTableTableManager get prayerCompletions =>
      $$PrayerCompletionsTableTableManager(_db, _db.prayerCompletions);
  $$FastingPlansTableTableManager get fastingPlans =>
      $$FastingPlansTableTableManager(_db, _db.fastingPlans);
  $$FastingDaysTableTableManager get fastingDays =>
      $$FastingDaysTableTableManager(_db, _db.fastingDays);
  $$CalendarEventsTableTableManager get calendarEvents =>
      $$CalendarEventsTableTableManager(_db, _db.calendarEvents);
  $$ExternalCalendarLinksTableTableManager get externalCalendarLinks =>
      $$ExternalCalendarLinksTableTableManager(_db, _db.externalCalendarLinks);
  $$JournalEntriesTableTableManager get journalEntries =>
      $$JournalEntriesTableTableManager(_db, _db.journalEntries);
  $$SavedScripturesTableTableManager get savedScriptures =>
      $$SavedScripturesTableTableManager(_db, _db.savedScriptures);
  $$MeditationsTableTableManager get meditations =>
      $$MeditationsTableTableManager(_db, _db.meditations);
  $$ReadingProgressEntriesTableTableManager get readingProgressEntries =>
      $$ReadingProgressEntriesTableTableManager(
        _db,
        _db.readingProgressEntries,
      );
  $$MoodEntriesTableTableManager get moodEntries =>
      $$MoodEntriesTableTableManager(_db, _db.moodEntries);
  $$ScheduledRemindersTableTableManager get scheduledReminders =>
      $$ScheduledRemindersTableTableManager(_db, _db.scheduledReminders);
  $$SyncOutboxEntriesTableTableManager get syncOutboxEntries =>
      $$SyncOutboxEntriesTableTableManager(_db, _db.syncOutboxEntries);
}
