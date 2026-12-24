// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CacheMetadataTable extends CacheMetadata
    with TableInfo<$CacheMetadataTable, CacheMetadataRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CacheMetadataTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cacheKeyMeta = const VerificationMeta(
    'cacheKey',
  );
  @override
  late final GeneratedColumn<String> cacheKey = GeneratedColumn<String>(
    'cache_key',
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
  static const VerificationMeta _scopeIdMeta = const VerificationMeta(
    'scopeId',
  );
  @override
  late final GeneratedColumn<String> scopeId = GeneratedColumn<String>(
    'scope_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isValidMeta = const VerificationMeta(
    'isValid',
  );
  @override
  late final GeneratedColumn<bool> isValid = GeneratedColumn<bool>(
    'is_valid',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_valid" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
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
    cacheKey,
    entityType,
    scopeId,
    isValid,
    version,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cache_metadata';
  @override
  VerificationContext validateIntegrity(
    Insertable<CacheMetadataRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('cache_key')) {
      context.handle(
        _cacheKeyMeta,
        cacheKey.isAcceptableOrUnknown(data['cache_key']!, _cacheKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_cacheKeyMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('scope_id')) {
      context.handle(
        _scopeIdMeta,
        scopeId.isAcceptableOrUnknown(data['scope_id']!, _scopeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeIdMeta);
    }
    if (data.containsKey('is_valid')) {
      context.handle(
        _isValidMeta,
        isValid.isAcceptableOrUnknown(data['is_valid']!, _isValidMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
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
  Set<GeneratedColumn> get $primaryKey => {cacheKey};
  @override
  CacheMetadataRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CacheMetadataRow(
      cacheKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cache_key'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      scopeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope_id'],
      )!,
      isValid: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_valid'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CacheMetadataTable createAlias(String alias) {
    return $CacheMetadataTable(attachedDatabase, alias);
  }
}

class CacheMetadataRow extends DataClass
    implements Insertable<CacheMetadataRow> {
  final String cacheKey;
  final String entityType;
  final String scopeId;
  final bool isValid;
  final int version;
  final DateTime updatedAt;
  const CacheMetadataRow({
    required this.cacheKey,
    required this.entityType,
    required this.scopeId,
    required this.isValid,
    required this.version,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['cache_key'] = Variable<String>(cacheKey);
    map['entity_type'] = Variable<String>(entityType);
    map['scope_id'] = Variable<String>(scopeId);
    map['is_valid'] = Variable<bool>(isValid);
    map['version'] = Variable<int>(version);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CacheMetadataCompanion toCompanion(bool nullToAbsent) {
    return CacheMetadataCompanion(
      cacheKey: Value(cacheKey),
      entityType: Value(entityType),
      scopeId: Value(scopeId),
      isValid: Value(isValid),
      version: Value(version),
      updatedAt: Value(updatedAt),
    );
  }

  factory CacheMetadataRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CacheMetadataRow(
      cacheKey: serializer.fromJson<String>(json['cacheKey']),
      entityType: serializer.fromJson<String>(json['entityType']),
      scopeId: serializer.fromJson<String>(json['scopeId']),
      isValid: serializer.fromJson<bool>(json['isValid']),
      version: serializer.fromJson<int>(json['version']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cacheKey': serializer.toJson<String>(cacheKey),
      'entityType': serializer.toJson<String>(entityType),
      'scopeId': serializer.toJson<String>(scopeId),
      'isValid': serializer.toJson<bool>(isValid),
      'version': serializer.toJson<int>(version),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CacheMetadataRow copyWith({
    String? cacheKey,
    String? entityType,
    String? scopeId,
    bool? isValid,
    int? version,
    DateTime? updatedAt,
  }) => CacheMetadataRow(
    cacheKey: cacheKey ?? this.cacheKey,
    entityType: entityType ?? this.entityType,
    scopeId: scopeId ?? this.scopeId,
    isValid: isValid ?? this.isValid,
    version: version ?? this.version,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CacheMetadataRow copyWithCompanion(CacheMetadataCompanion data) {
    return CacheMetadataRow(
      cacheKey: data.cacheKey.present ? data.cacheKey.value : this.cacheKey,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      scopeId: data.scopeId.present ? data.scopeId.value : this.scopeId,
      isValid: data.isValid.present ? data.isValid.value : this.isValid,
      version: data.version.present ? data.version.value : this.version,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CacheMetadataRow(')
          ..write('cacheKey: $cacheKey, ')
          ..write('entityType: $entityType, ')
          ..write('scopeId: $scopeId, ')
          ..write('isValid: $isValid, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(cacheKey, entityType, scopeId, isValid, version, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CacheMetadataRow &&
          other.cacheKey == this.cacheKey &&
          other.entityType == this.entityType &&
          other.scopeId == this.scopeId &&
          other.isValid == this.isValid &&
          other.version == this.version &&
          other.updatedAt == this.updatedAt);
}

class CacheMetadataCompanion extends UpdateCompanion<CacheMetadataRow> {
  final Value<String> cacheKey;
  final Value<String> entityType;
  final Value<String> scopeId;
  final Value<bool> isValid;
  final Value<int> version;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CacheMetadataCompanion({
    this.cacheKey = const Value.absent(),
    this.entityType = const Value.absent(),
    this.scopeId = const Value.absent(),
    this.isValid = const Value.absent(),
    this.version = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CacheMetadataCompanion.insert({
    required String cacheKey,
    required String entityType,
    required String scopeId,
    this.isValid = const Value.absent(),
    this.version = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : cacheKey = Value(cacheKey),
       entityType = Value(entityType),
       scopeId = Value(scopeId),
       updatedAt = Value(updatedAt);
  static Insertable<CacheMetadataRow> custom({
    Expression<String>? cacheKey,
    Expression<String>? entityType,
    Expression<String>? scopeId,
    Expression<bool>? isValid,
    Expression<int>? version,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cacheKey != null) 'cache_key': cacheKey,
      if (entityType != null) 'entity_type': entityType,
      if (scopeId != null) 'scope_id': scopeId,
      if (isValid != null) 'is_valid': isValid,
      if (version != null) 'version': version,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CacheMetadataCompanion copyWith({
    Value<String>? cacheKey,
    Value<String>? entityType,
    Value<String>? scopeId,
    Value<bool>? isValid,
    Value<int>? version,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CacheMetadataCompanion(
      cacheKey: cacheKey ?? this.cacheKey,
      entityType: entityType ?? this.entityType,
      scopeId: scopeId ?? this.scopeId,
      isValid: isValid ?? this.isValid,
      version: version ?? this.version,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cacheKey.present) {
      map['cache_key'] = Variable<String>(cacheKey.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (scopeId.present) {
      map['scope_id'] = Variable<String>(scopeId.value);
    }
    if (isValid.present) {
      map['is_valid'] = Variable<bool>(isValid.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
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
    return (StringBuffer('CacheMetadataCompanion(')
          ..write('cacheKey: $cacheKey, ')
          ..write('entityType: $entityType, ')
          ..write('scopeId: $scopeId, ')
          ..write('isValid: $isValid, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedProfilesTable extends CachedProfiles
    with TableInfo<$CachedProfilesTable, CachedProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userNameMeta = const VerificationMeta(
    'userName',
  );
  @override
  late final GeneratedColumn<String> userName = GeneratedColumn<String>(
    'user_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _restaurantIdMeta = const VerificationMeta(
    'restaurantId',
  );
  @override
  late final GeneratedColumn<String> restaurantId = GeneratedColumn<String>(
    'restaurant_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _restaurantNameMeta = const VerificationMeta(
    'restaurantName',
  );
  @override
  late final GeneratedColumn<String> restaurantName = GeneratedColumn<String>(
    'restaurant_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _restaurantAddressMeta = const VerificationMeta(
    'restaurantAddress',
  );
  @override
  late final GeneratedColumn<String> restaurantAddress =
      GeneratedColumn<String>(
        'restaurant_address',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _restaurantLogoUrlMeta = const VerificationMeta(
    'restaurantLogoUrl',
  );
  @override
  late final GeneratedColumn<String> restaurantLogoUrl =
      GeneratedColumn<String>(
        'restaurant_logo_url',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _restaurantDescriptionMeta =
      const VerificationMeta('restaurantDescription');
  @override
  late final GeneratedColumn<String> restaurantDescription =
      GeneratedColumn<String>(
        'restaurant_description',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _menuIdMeta = const VerificationMeta('menuId');
  @override
  late final GeneratedColumn<String> menuId = GeneratedColumn<String>(
    'menu_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _menuUrlMeta = const VerificationMeta(
    'menuUrl',
  );
  @override
  late final GeneratedColumn<String> menuUrl = GeneratedColumn<String>(
    'menu_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _menuTitleMeta = const VerificationMeta(
    'menuTitle',
  );
  @override
  late final GeneratedColumn<String> menuTitle = GeneratedColumn<String>(
    'menu_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _themeIdMeta = const VerificationMeta(
    'themeId',
  );
  @override
  late final GeneratedColumn<String> themeId = GeneratedColumn<String>(
    'theme_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _lngMeta = const VerificationMeta('lng');
  @override
  late final GeneratedColumn<double> lng = GeneratedColumn<double>(
    'lng',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _opensAtMeta = const VerificationMeta(
    'opensAt',
  );
  @override
  late final GeneratedColumn<String> opensAt = GeneratedColumn<String>(
    'opens_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _closesAtMeta = const VerificationMeta(
    'closesAt',
  );
  @override
  late final GeneratedColumn<String> closesAt = GeneratedColumn<String>(
    'closes_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userName,
    email,
    phone,
    restaurantId,
    restaurantName,
    restaurantAddress,
    restaurantLogoUrl,
    restaurantDescription,
    createdAt,
    menuId,
    menuUrl,
    menuTitle,
    themeId,
    lat,
    lng,
    opensAt,
    closesAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_name')) {
      context.handle(
        _userNameMeta,
        userName.isAcceptableOrUnknown(data['user_name']!, _userNameMeta),
      );
    } else if (isInserting) {
      context.missing(_userNameMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    if (data.containsKey('restaurant_id')) {
      context.handle(
        _restaurantIdMeta,
        restaurantId.isAcceptableOrUnknown(
          data['restaurant_id']!,
          _restaurantIdMeta,
        ),
      );
    }
    if (data.containsKey('restaurant_name')) {
      context.handle(
        _restaurantNameMeta,
        restaurantName.isAcceptableOrUnknown(
          data['restaurant_name']!,
          _restaurantNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_restaurantNameMeta);
    }
    if (data.containsKey('restaurant_address')) {
      context.handle(
        _restaurantAddressMeta,
        restaurantAddress.isAcceptableOrUnknown(
          data['restaurant_address']!,
          _restaurantAddressMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_restaurantAddressMeta);
    }
    if (data.containsKey('restaurant_logo_url')) {
      context.handle(
        _restaurantLogoUrlMeta,
        restaurantLogoUrl.isAcceptableOrUnknown(
          data['restaurant_logo_url']!,
          _restaurantLogoUrlMeta,
        ),
      );
    }
    if (data.containsKey('restaurant_description')) {
      context.handle(
        _restaurantDescriptionMeta,
        restaurantDescription.isAcceptableOrUnknown(
          data['restaurant_description']!,
          _restaurantDescriptionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('menu_id')) {
      context.handle(
        _menuIdMeta,
        menuId.isAcceptableOrUnknown(data['menu_id']!, _menuIdMeta),
      );
    }
    if (data.containsKey('menu_url')) {
      context.handle(
        _menuUrlMeta,
        menuUrl.isAcceptableOrUnknown(data['menu_url']!, _menuUrlMeta),
      );
    }
    if (data.containsKey('menu_title')) {
      context.handle(
        _menuTitleMeta,
        menuTitle.isAcceptableOrUnknown(data['menu_title']!, _menuTitleMeta),
      );
    }
    if (data.containsKey('theme_id')) {
      context.handle(
        _themeIdMeta,
        themeId.isAcceptableOrUnknown(data['theme_id']!, _themeIdMeta),
      );
    }
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    }
    if (data.containsKey('lng')) {
      context.handle(
        _lngMeta,
        lng.isAcceptableOrUnknown(data['lng']!, _lngMeta),
      );
    }
    if (data.containsKey('opens_at')) {
      context.handle(
        _opensAtMeta,
        opensAt.isAcceptableOrUnknown(data['opens_at']!, _opensAtMeta),
      );
    }
    if (data.containsKey('closes_at')) {
      context.handle(
        _closesAtMeta,
        closesAt.isAcceptableOrUnknown(data['closes_at']!, _closesAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedProfileRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_name'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      restaurantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}restaurant_id'],
      ),
      restaurantName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}restaurant_name'],
      )!,
      restaurantAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}restaurant_address'],
      )!,
      restaurantLogoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}restaurant_logo_url'],
      ),
      restaurantDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}restaurant_description'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      menuId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}menu_id'],
      ),
      menuUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}menu_url'],
      ),
      menuTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}menu_title'],
      ),
      themeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_id'],
      ),
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      )!,
      lng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lng'],
      )!,
      opensAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}opens_at'],
      ),
      closesAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}closes_at'],
      ),
    );
  }

  @override
  $CachedProfilesTable createAlias(String alias) {
    return $CachedProfilesTable(attachedDatabase, alias);
  }
}

class CachedProfileRow extends DataClass
    implements Insertable<CachedProfileRow> {
  final String id;
  final String userName;
  final String email;
  final String phone;
  final String? restaurantId;
  final String restaurantName;
  final String restaurantAddress;
  final String? restaurantLogoUrl;
  final String? restaurantDescription;
  final DateTime? createdAt;
  final String? menuId;
  final String? menuUrl;
  final String? menuTitle;
  final String? themeId;
  final double lat;
  final double lng;
  final String? opensAt;
  final String? closesAt;
  const CachedProfileRow({
    required this.id,
    required this.userName,
    required this.email,
    required this.phone,
    this.restaurantId,
    required this.restaurantName,
    required this.restaurantAddress,
    this.restaurantLogoUrl,
    this.restaurantDescription,
    this.createdAt,
    this.menuId,
    this.menuUrl,
    this.menuTitle,
    this.themeId,
    required this.lat,
    required this.lng,
    this.opensAt,
    this.closesAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_name'] = Variable<String>(userName);
    map['email'] = Variable<String>(email);
    map['phone'] = Variable<String>(phone);
    if (!nullToAbsent || restaurantId != null) {
      map['restaurant_id'] = Variable<String>(restaurantId);
    }
    map['restaurant_name'] = Variable<String>(restaurantName);
    map['restaurant_address'] = Variable<String>(restaurantAddress);
    if (!nullToAbsent || restaurantLogoUrl != null) {
      map['restaurant_logo_url'] = Variable<String>(restaurantLogoUrl);
    }
    if (!nullToAbsent || restaurantDescription != null) {
      map['restaurant_description'] = Variable<String>(restaurantDescription);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || menuId != null) {
      map['menu_id'] = Variable<String>(menuId);
    }
    if (!nullToAbsent || menuUrl != null) {
      map['menu_url'] = Variable<String>(menuUrl);
    }
    if (!nullToAbsent || menuTitle != null) {
      map['menu_title'] = Variable<String>(menuTitle);
    }
    if (!nullToAbsent || themeId != null) {
      map['theme_id'] = Variable<String>(themeId);
    }
    map['lat'] = Variable<double>(lat);
    map['lng'] = Variable<double>(lng);
    if (!nullToAbsent || opensAt != null) {
      map['opens_at'] = Variable<String>(opensAt);
    }
    if (!nullToAbsent || closesAt != null) {
      map['closes_at'] = Variable<String>(closesAt);
    }
    return map;
  }

  CachedProfilesCompanion toCompanion(bool nullToAbsent) {
    return CachedProfilesCompanion(
      id: Value(id),
      userName: Value(userName),
      email: Value(email),
      phone: Value(phone),
      restaurantId: restaurantId == null && nullToAbsent
          ? const Value.absent()
          : Value(restaurantId),
      restaurantName: Value(restaurantName),
      restaurantAddress: Value(restaurantAddress),
      restaurantLogoUrl: restaurantLogoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(restaurantLogoUrl),
      restaurantDescription: restaurantDescription == null && nullToAbsent
          ? const Value.absent()
          : Value(restaurantDescription),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      menuId: menuId == null && nullToAbsent
          ? const Value.absent()
          : Value(menuId),
      menuUrl: menuUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(menuUrl),
      menuTitle: menuTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(menuTitle),
      themeId: themeId == null && nullToAbsent
          ? const Value.absent()
          : Value(themeId),
      lat: Value(lat),
      lng: Value(lng),
      opensAt: opensAt == null && nullToAbsent
          ? const Value.absent()
          : Value(opensAt),
      closesAt: closesAt == null && nullToAbsent
          ? const Value.absent()
          : Value(closesAt),
    );
  }

  factory CachedProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedProfileRow(
      id: serializer.fromJson<String>(json['id']),
      userName: serializer.fromJson<String>(json['userName']),
      email: serializer.fromJson<String>(json['email']),
      phone: serializer.fromJson<String>(json['phone']),
      restaurantId: serializer.fromJson<String?>(json['restaurantId']),
      restaurantName: serializer.fromJson<String>(json['restaurantName']),
      restaurantAddress: serializer.fromJson<String>(json['restaurantAddress']),
      restaurantLogoUrl: serializer.fromJson<String?>(
        json['restaurantLogoUrl'],
      ),
      restaurantDescription: serializer.fromJson<String?>(
        json['restaurantDescription'],
      ),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      menuId: serializer.fromJson<String?>(json['menuId']),
      menuUrl: serializer.fromJson<String?>(json['menuUrl']),
      menuTitle: serializer.fromJson<String?>(json['menuTitle']),
      themeId: serializer.fromJson<String?>(json['themeId']),
      lat: serializer.fromJson<double>(json['lat']),
      lng: serializer.fromJson<double>(json['lng']),
      opensAt: serializer.fromJson<String?>(json['opensAt']),
      closesAt: serializer.fromJson<String?>(json['closesAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userName': serializer.toJson<String>(userName),
      'email': serializer.toJson<String>(email),
      'phone': serializer.toJson<String>(phone),
      'restaurantId': serializer.toJson<String?>(restaurantId),
      'restaurantName': serializer.toJson<String>(restaurantName),
      'restaurantAddress': serializer.toJson<String>(restaurantAddress),
      'restaurantLogoUrl': serializer.toJson<String?>(restaurantLogoUrl),
      'restaurantDescription': serializer.toJson<String?>(
        restaurantDescription,
      ),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'menuId': serializer.toJson<String?>(menuId),
      'menuUrl': serializer.toJson<String?>(menuUrl),
      'menuTitle': serializer.toJson<String?>(menuTitle),
      'themeId': serializer.toJson<String?>(themeId),
      'lat': serializer.toJson<double>(lat),
      'lng': serializer.toJson<double>(lng),
      'opensAt': serializer.toJson<String?>(opensAt),
      'closesAt': serializer.toJson<String?>(closesAt),
    };
  }

  CachedProfileRow copyWith({
    String? id,
    String? userName,
    String? email,
    String? phone,
    Value<String?> restaurantId = const Value.absent(),
    String? restaurantName,
    String? restaurantAddress,
    Value<String?> restaurantLogoUrl = const Value.absent(),
    Value<String?> restaurantDescription = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<String?> menuId = const Value.absent(),
    Value<String?> menuUrl = const Value.absent(),
    Value<String?> menuTitle = const Value.absent(),
    Value<String?> themeId = const Value.absent(),
    double? lat,
    double? lng,
    Value<String?> opensAt = const Value.absent(),
    Value<String?> closesAt = const Value.absent(),
  }) => CachedProfileRow(
    id: id ?? this.id,
    userName: userName ?? this.userName,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    restaurantId: restaurantId.present ? restaurantId.value : this.restaurantId,
    restaurantName: restaurantName ?? this.restaurantName,
    restaurantAddress: restaurantAddress ?? this.restaurantAddress,
    restaurantLogoUrl: restaurantLogoUrl.present
        ? restaurantLogoUrl.value
        : this.restaurantLogoUrl,
    restaurantDescription: restaurantDescription.present
        ? restaurantDescription.value
        : this.restaurantDescription,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    menuId: menuId.present ? menuId.value : this.menuId,
    menuUrl: menuUrl.present ? menuUrl.value : this.menuUrl,
    menuTitle: menuTitle.present ? menuTitle.value : this.menuTitle,
    themeId: themeId.present ? themeId.value : this.themeId,
    lat: lat ?? this.lat,
    lng: lng ?? this.lng,
    opensAt: opensAt.present ? opensAt.value : this.opensAt,
    closesAt: closesAt.present ? closesAt.value : this.closesAt,
  );
  CachedProfileRow copyWithCompanion(CachedProfilesCompanion data) {
    return CachedProfileRow(
      id: data.id.present ? data.id.value : this.id,
      userName: data.userName.present ? data.userName.value : this.userName,
      email: data.email.present ? data.email.value : this.email,
      phone: data.phone.present ? data.phone.value : this.phone,
      restaurantId: data.restaurantId.present
          ? data.restaurantId.value
          : this.restaurantId,
      restaurantName: data.restaurantName.present
          ? data.restaurantName.value
          : this.restaurantName,
      restaurantAddress: data.restaurantAddress.present
          ? data.restaurantAddress.value
          : this.restaurantAddress,
      restaurantLogoUrl: data.restaurantLogoUrl.present
          ? data.restaurantLogoUrl.value
          : this.restaurantLogoUrl,
      restaurantDescription: data.restaurantDescription.present
          ? data.restaurantDescription.value
          : this.restaurantDescription,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      menuId: data.menuId.present ? data.menuId.value : this.menuId,
      menuUrl: data.menuUrl.present ? data.menuUrl.value : this.menuUrl,
      menuTitle: data.menuTitle.present ? data.menuTitle.value : this.menuTitle,
      themeId: data.themeId.present ? data.themeId.value : this.themeId,
      lat: data.lat.present ? data.lat.value : this.lat,
      lng: data.lng.present ? data.lng.value : this.lng,
      opensAt: data.opensAt.present ? data.opensAt.value : this.opensAt,
      closesAt: data.closesAt.present ? data.closesAt.value : this.closesAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedProfileRow(')
          ..write('id: $id, ')
          ..write('userName: $userName, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('restaurantId: $restaurantId, ')
          ..write('restaurantName: $restaurantName, ')
          ..write('restaurantAddress: $restaurantAddress, ')
          ..write('restaurantLogoUrl: $restaurantLogoUrl, ')
          ..write('restaurantDescription: $restaurantDescription, ')
          ..write('createdAt: $createdAt, ')
          ..write('menuId: $menuId, ')
          ..write('menuUrl: $menuUrl, ')
          ..write('menuTitle: $menuTitle, ')
          ..write('themeId: $themeId, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('opensAt: $opensAt, ')
          ..write('closesAt: $closesAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userName,
    email,
    phone,
    restaurantId,
    restaurantName,
    restaurantAddress,
    restaurantLogoUrl,
    restaurantDescription,
    createdAt,
    menuId,
    menuUrl,
    menuTitle,
    themeId,
    lat,
    lng,
    opensAt,
    closesAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedProfileRow &&
          other.id == this.id &&
          other.userName == this.userName &&
          other.email == this.email &&
          other.phone == this.phone &&
          other.restaurantId == this.restaurantId &&
          other.restaurantName == this.restaurantName &&
          other.restaurantAddress == this.restaurantAddress &&
          other.restaurantLogoUrl == this.restaurantLogoUrl &&
          other.restaurantDescription == this.restaurantDescription &&
          other.createdAt == this.createdAt &&
          other.menuId == this.menuId &&
          other.menuUrl == this.menuUrl &&
          other.menuTitle == this.menuTitle &&
          other.themeId == this.themeId &&
          other.lat == this.lat &&
          other.lng == this.lng &&
          other.opensAt == this.opensAt &&
          other.closesAt == this.closesAt);
}

class CachedProfilesCompanion extends UpdateCompanion<CachedProfileRow> {
  final Value<String> id;
  final Value<String> userName;
  final Value<String> email;
  final Value<String> phone;
  final Value<String?> restaurantId;
  final Value<String> restaurantName;
  final Value<String> restaurantAddress;
  final Value<String?> restaurantLogoUrl;
  final Value<String?> restaurantDescription;
  final Value<DateTime?> createdAt;
  final Value<String?> menuId;
  final Value<String?> menuUrl;
  final Value<String?> menuTitle;
  final Value<String?> themeId;
  final Value<double> lat;
  final Value<double> lng;
  final Value<String?> opensAt;
  final Value<String?> closesAt;
  final Value<int> rowid;
  const CachedProfilesCompanion({
    this.id = const Value.absent(),
    this.userName = const Value.absent(),
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.restaurantId = const Value.absent(),
    this.restaurantName = const Value.absent(),
    this.restaurantAddress = const Value.absent(),
    this.restaurantLogoUrl = const Value.absent(),
    this.restaurantDescription = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.menuId = const Value.absent(),
    this.menuUrl = const Value.absent(),
    this.menuTitle = const Value.absent(),
    this.themeId = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.opensAt = const Value.absent(),
    this.closesAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedProfilesCompanion.insert({
    required String id,
    required String userName,
    required String email,
    required String phone,
    this.restaurantId = const Value.absent(),
    required String restaurantName,
    required String restaurantAddress,
    this.restaurantLogoUrl = const Value.absent(),
    this.restaurantDescription = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.menuId = const Value.absent(),
    this.menuUrl = const Value.absent(),
    this.menuTitle = const Value.absent(),
    this.themeId = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.opensAt = const Value.absent(),
    this.closesAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userName = Value(userName),
       email = Value(email),
       phone = Value(phone),
       restaurantName = Value(restaurantName),
       restaurantAddress = Value(restaurantAddress);
  static Insertable<CachedProfileRow> custom({
    Expression<String>? id,
    Expression<String>? userName,
    Expression<String>? email,
    Expression<String>? phone,
    Expression<String>? restaurantId,
    Expression<String>? restaurantName,
    Expression<String>? restaurantAddress,
    Expression<String>? restaurantLogoUrl,
    Expression<String>? restaurantDescription,
    Expression<DateTime>? createdAt,
    Expression<String>? menuId,
    Expression<String>? menuUrl,
    Expression<String>? menuTitle,
    Expression<String>? themeId,
    Expression<double>? lat,
    Expression<double>? lng,
    Expression<String>? opensAt,
    Expression<String>? closesAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userName != null) 'user_name': userName,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (restaurantId != null) 'restaurant_id': restaurantId,
      if (restaurantName != null) 'restaurant_name': restaurantName,
      if (restaurantAddress != null) 'restaurant_address': restaurantAddress,
      if (restaurantLogoUrl != null) 'restaurant_logo_url': restaurantLogoUrl,
      if (restaurantDescription != null)
        'restaurant_description': restaurantDescription,
      if (createdAt != null) 'created_at': createdAt,
      if (menuId != null) 'menu_id': menuId,
      if (menuUrl != null) 'menu_url': menuUrl,
      if (menuTitle != null) 'menu_title': menuTitle,
      if (themeId != null) 'theme_id': themeId,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (opensAt != null) 'opens_at': opensAt,
      if (closesAt != null) 'closes_at': closesAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? userName,
    Value<String>? email,
    Value<String>? phone,
    Value<String?>? restaurantId,
    Value<String>? restaurantName,
    Value<String>? restaurantAddress,
    Value<String?>? restaurantLogoUrl,
    Value<String?>? restaurantDescription,
    Value<DateTime?>? createdAt,
    Value<String?>? menuId,
    Value<String?>? menuUrl,
    Value<String?>? menuTitle,
    Value<String?>? themeId,
    Value<double>? lat,
    Value<double>? lng,
    Value<String?>? opensAt,
    Value<String?>? closesAt,
    Value<int>? rowid,
  }) {
    return CachedProfilesCompanion(
      id: id ?? this.id,
      userName: userName ?? this.userName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      restaurantId: restaurantId ?? this.restaurantId,
      restaurantName: restaurantName ?? this.restaurantName,
      restaurantAddress: restaurantAddress ?? this.restaurantAddress,
      restaurantLogoUrl: restaurantLogoUrl ?? this.restaurantLogoUrl,
      restaurantDescription:
          restaurantDescription ?? this.restaurantDescription,
      createdAt: createdAt ?? this.createdAt,
      menuId: menuId ?? this.menuId,
      menuUrl: menuUrl ?? this.menuUrl,
      menuTitle: menuTitle ?? this.menuTitle,
      themeId: themeId ?? this.themeId,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      opensAt: opensAt ?? this.opensAt,
      closesAt: closesAt ?? this.closesAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userName.present) {
      map['user_name'] = Variable<String>(userName.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (restaurantId.present) {
      map['restaurant_id'] = Variable<String>(restaurantId.value);
    }
    if (restaurantName.present) {
      map['restaurant_name'] = Variable<String>(restaurantName.value);
    }
    if (restaurantAddress.present) {
      map['restaurant_address'] = Variable<String>(restaurantAddress.value);
    }
    if (restaurantLogoUrl.present) {
      map['restaurant_logo_url'] = Variable<String>(restaurantLogoUrl.value);
    }
    if (restaurantDescription.present) {
      map['restaurant_description'] = Variable<String>(
        restaurantDescription.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (menuId.present) {
      map['menu_id'] = Variable<String>(menuId.value);
    }
    if (menuUrl.present) {
      map['menu_url'] = Variable<String>(menuUrl.value);
    }
    if (menuTitle.present) {
      map['menu_title'] = Variable<String>(menuTitle.value);
    }
    if (themeId.present) {
      map['theme_id'] = Variable<String>(themeId.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lng.present) {
      map['lng'] = Variable<double>(lng.value);
    }
    if (opensAt.present) {
      map['opens_at'] = Variable<String>(opensAt.value);
    }
    if (closesAt.present) {
      map['closes_at'] = Variable<String>(closesAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedProfilesCompanion(')
          ..write('id: $id, ')
          ..write('userName: $userName, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('restaurantId: $restaurantId, ')
          ..write('restaurantName: $restaurantName, ')
          ..write('restaurantAddress: $restaurantAddress, ')
          ..write('restaurantLogoUrl: $restaurantLogoUrl, ')
          ..write('restaurantDescription: $restaurantDescription, ')
          ..write('createdAt: $createdAt, ')
          ..write('menuId: $menuId, ')
          ..write('menuUrl: $menuUrl, ')
          ..write('menuTitle: $menuTitle, ')
          ..write('themeId: $themeId, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('opensAt: $opensAt, ')
          ..write('closesAt: $closesAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedCategoriesTable extends CachedCategories
    with TableInfo<$CachedCategoriesTable, CachedCategoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _menuIdMeta = const VerificationMeta('menuId');
  @override
  late final GeneratedColumn<String> menuId = GeneratedColumn<String>(
    'menu_id',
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
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _itemsCountMeta = const VerificationMeta(
    'itemsCount',
  );
  @override
  late final GeneratedColumn<int> itemsCount = GeneratedColumn<int>(
    'items_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isVisibleMeta = const VerificationMeta(
    'isVisible',
  );
  @override
  late final GeneratedColumn<bool> isVisible = GeneratedColumn<bool>(
    'is_visible',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_visible" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    menuId,
    name,
    imageUrl,
    createdAt,
    itemsCount,
    isVisible,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedCategoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('menu_id')) {
      context.handle(
        _menuIdMeta,
        menuId.isAcceptableOrUnknown(data['menu_id']!, _menuIdMeta),
      );
    } else if (isInserting) {
      context.missing(_menuIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('items_count')) {
      context.handle(
        _itemsCountMeta,
        itemsCount.isAcceptableOrUnknown(data['items_count']!, _itemsCountMeta),
      );
    }
    if (data.containsKey('is_visible')) {
      context.handle(
        _isVisibleMeta,
        isVisible.isAcceptableOrUnknown(data['is_visible']!, _isVisibleMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedCategoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedCategoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      menuId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}menu_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      itemsCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}items_count'],
      )!,
      isVisible: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_visible'],
      )!,
    );
  }

  @override
  $CachedCategoriesTable createAlias(String alias) {
    return $CachedCategoriesTable(attachedDatabase, alias);
  }
}

class CachedCategoryRow extends DataClass
    implements Insertable<CachedCategoryRow> {
  final String id;
  final String menuId;
  final String name;
  final String? imageUrl;
  final DateTime? createdAt;
  final int itemsCount;
  final bool isVisible;
  const CachedCategoryRow({
    required this.id,
    required this.menuId,
    required this.name,
    this.imageUrl,
    this.createdAt,
    required this.itemsCount,
    required this.isVisible,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['menu_id'] = Variable<String>(menuId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    map['items_count'] = Variable<int>(itemsCount);
    map['is_visible'] = Variable<bool>(isVisible);
    return map;
  }

  CachedCategoriesCompanion toCompanion(bool nullToAbsent) {
    return CachedCategoriesCompanion(
      id: Value(id),
      menuId: Value(menuId),
      name: Value(name),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      itemsCount: Value(itemsCount),
      isVisible: Value(isVisible),
    );
  }

  factory CachedCategoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedCategoryRow(
      id: serializer.fromJson<String>(json['id']),
      menuId: serializer.fromJson<String>(json['menuId']),
      name: serializer.fromJson<String>(json['name']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      itemsCount: serializer.fromJson<int>(json['itemsCount']),
      isVisible: serializer.fromJson<bool>(json['isVisible']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'menuId': serializer.toJson<String>(menuId),
      'name': serializer.toJson<String>(name),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'itemsCount': serializer.toJson<int>(itemsCount),
      'isVisible': serializer.toJson<bool>(isVisible),
    };
  }

  CachedCategoryRow copyWith({
    String? id,
    String? menuId,
    String? name,
    Value<String?> imageUrl = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    int? itemsCount,
    bool? isVisible,
  }) => CachedCategoryRow(
    id: id ?? this.id,
    menuId: menuId ?? this.menuId,
    name: name ?? this.name,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    itemsCount: itemsCount ?? this.itemsCount,
    isVisible: isVisible ?? this.isVisible,
  );
  CachedCategoryRow copyWithCompanion(CachedCategoriesCompanion data) {
    return CachedCategoryRow(
      id: data.id.present ? data.id.value : this.id,
      menuId: data.menuId.present ? data.menuId.value : this.menuId,
      name: data.name.present ? data.name.value : this.name,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      itemsCount: data.itemsCount.present
          ? data.itemsCount.value
          : this.itemsCount,
      isVisible: data.isVisible.present ? data.isVisible.value : this.isVisible,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedCategoryRow(')
          ..write('id: $id, ')
          ..write('menuId: $menuId, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('itemsCount: $itemsCount, ')
          ..write('isVisible: $isVisible')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, menuId, name, imageUrl, createdAt, itemsCount, isVisible);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedCategoryRow &&
          other.id == this.id &&
          other.menuId == this.menuId &&
          other.name == this.name &&
          other.imageUrl == this.imageUrl &&
          other.createdAt == this.createdAt &&
          other.itemsCount == this.itemsCount &&
          other.isVisible == this.isVisible);
}

class CachedCategoriesCompanion extends UpdateCompanion<CachedCategoryRow> {
  final Value<String> id;
  final Value<String> menuId;
  final Value<String> name;
  final Value<String?> imageUrl;
  final Value<DateTime?> createdAt;
  final Value<int> itemsCount;
  final Value<bool> isVisible;
  final Value<int> rowid;
  const CachedCategoriesCompanion({
    this.id = const Value.absent(),
    this.menuId = const Value.absent(),
    this.name = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.itemsCount = const Value.absent(),
    this.isVisible = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedCategoriesCompanion.insert({
    required String id,
    required String menuId,
    required String name,
    this.imageUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.itemsCount = const Value.absent(),
    this.isVisible = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       menuId = Value(menuId),
       name = Value(name);
  static Insertable<CachedCategoryRow> custom({
    Expression<String>? id,
    Expression<String>? menuId,
    Expression<String>? name,
    Expression<String>? imageUrl,
    Expression<DateTime>? createdAt,
    Expression<int>? itemsCount,
    Expression<bool>? isVisible,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (menuId != null) 'menu_id': menuId,
      if (name != null) 'name': name,
      if (imageUrl != null) 'image_url': imageUrl,
      if (createdAt != null) 'created_at': createdAt,
      if (itemsCount != null) 'items_count': itemsCount,
      if (isVisible != null) 'is_visible': isVisible,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedCategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? menuId,
    Value<String>? name,
    Value<String?>? imageUrl,
    Value<DateTime?>? createdAt,
    Value<int>? itemsCount,
    Value<bool>? isVisible,
    Value<int>? rowid,
  }) {
    return CachedCategoriesCompanion(
      id: id ?? this.id,
      menuId: menuId ?? this.menuId,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      itemsCount: itemsCount ?? this.itemsCount,
      isVisible: isVisible ?? this.isVisible,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (menuId.present) {
      map['menu_id'] = Variable<String>(menuId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (itemsCount.present) {
      map['items_count'] = Variable<int>(itemsCount.value);
    }
    if (isVisible.present) {
      map['is_visible'] = Variable<bool>(isVisible.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('menuId: $menuId, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('itemsCount: $itemsCount, ')
          ..write('isVisible: $isVisible, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedItemsTable extends CachedItems
    with TableInfo<$CachedItemsTable, CachedItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _restaurantIdMeta = const VerificationMeta(
    'restaurantId',
  );
  @override
  late final GeneratedColumn<String> restaurantId = GeneratedColumn<String>(
    'restaurant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<String> price = GeneratedColumn<String>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> imageUrls =
      GeneratedColumn<String>(
        'image_urls',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($CachedItemsTable.$converterimageUrls);
  static const VerificationMeta _discountMeta = const VerificationMeta(
    'discount',
  );
  @override
  late final GeneratedColumn<String> discount = GeneratedColumn<String>(
    'discount',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _discountPercentMeta = const VerificationMeta(
    'discountPercent',
  );
  @override
  late final GeneratedColumn<String> discountPercent = GeneratedColumn<String>(
    'discount_percent',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
    'expires_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _viewsCountMeta = const VerificationMeta(
    'viewsCount',
  );
  @override
  late final GeneratedColumn<int> viewsCount = GeneratedColumn<int>(
    'views_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String>
  ingredients = GeneratedColumn<String>(
    'ingredients',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<List<String>?>($CachedItemsTable.$converteringredients);
  static const VerificationMeta _isVisibleMeta = const VerificationMeta(
    'isVisible',
  );
  @override
  late final GeneratedColumn<bool> isVisible = GeneratedColumn<bool>(
    'is_visible',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_visible" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    restaurantId,
    ownerId,
    name,
    description,
    price,
    imageUrls,
    discount,
    discountPercent,
    expiresAt,
    createdAt,
    viewsCount,
    ingredients,
    isVisible,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('restaurant_id')) {
      context.handle(
        _restaurantIdMeta,
        restaurantId.isAcceptableOrUnknown(
          data['restaurant_id']!,
          _restaurantIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_restaurantIdMeta);
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('discount')) {
      context.handle(
        _discountMeta,
        discount.isAcceptableOrUnknown(data['discount']!, _discountMeta),
      );
    }
    if (data.containsKey('discount_percent')) {
      context.handle(
        _discountPercentMeta,
        discountPercent.isAcceptableOrUnknown(
          data['discount_percent']!,
          _discountPercentMeta,
        ),
      );
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('views_count')) {
      context.handle(
        _viewsCountMeta,
        viewsCount.isAcceptableOrUnknown(data['views_count']!, _viewsCountMeta),
      );
    }
    if (data.containsKey('is_visible')) {
      context.handle(
        _isVisibleMeta,
        isVisible.isAcceptableOrUnknown(data['is_visible']!, _isVisibleMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      restaurantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}restaurant_id'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}price'],
      )!,
      imageUrls: $CachedItemsTable.$converterimageUrls.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}image_urls'],
        )!,
      ),
      discount: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}discount'],
      ),
      discountPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}discount_percent'],
      ),
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expires_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      viewsCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}views_count'],
      )!,
      ingredients: $CachedItemsTable.$converteringredients.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}ingredients'],
        ),
      ),
      isVisible: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_visible'],
      )!,
    );
  }

  @override
  $CachedItemsTable createAlias(String alias) {
    return $CachedItemsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterimageUrls =
      const StringListConverter();
  static TypeConverter<List<String>?, String?> $converteringredients =
      const NullableStringListConverter();
}

class CachedItemRow extends DataClass implements Insertable<CachedItemRow> {
  final String id;
  final String categoryId;
  final String restaurantId;
  final String ownerId;
  final String name;
  final String description;
  final String price;
  final List<String> imageUrls;
  final String? discount;
  final String? discountPercent;
  final DateTime? expiresAt;
  final DateTime? createdAt;
  final int viewsCount;
  final List<String>? ingredients;
  final bool isVisible;
  const CachedItemRow({
    required this.id,
    required this.categoryId,
    required this.restaurantId,
    required this.ownerId,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrls,
    this.discount,
    this.discountPercent,
    this.expiresAt,
    this.createdAt,
    required this.viewsCount,
    this.ingredients,
    required this.isVisible,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['category_id'] = Variable<String>(categoryId);
    map['restaurant_id'] = Variable<String>(restaurantId);
    map['owner_id'] = Variable<String>(ownerId);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['price'] = Variable<String>(price);
    {
      map['image_urls'] = Variable<String>(
        $CachedItemsTable.$converterimageUrls.toSql(imageUrls),
      );
    }
    if (!nullToAbsent || discount != null) {
      map['discount'] = Variable<String>(discount);
    }
    if (!nullToAbsent || discountPercent != null) {
      map['discount_percent'] = Variable<String>(discountPercent);
    }
    if (!nullToAbsent || expiresAt != null) {
      map['expires_at'] = Variable<DateTime>(expiresAt);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    map['views_count'] = Variable<int>(viewsCount);
    if (!nullToAbsent || ingredients != null) {
      map['ingredients'] = Variable<String>(
        $CachedItemsTable.$converteringredients.toSql(ingredients),
      );
    }
    map['is_visible'] = Variable<bool>(isVisible);
    return map;
  }

  CachedItemsCompanion toCompanion(bool nullToAbsent) {
    return CachedItemsCompanion(
      id: Value(id),
      categoryId: Value(categoryId),
      restaurantId: Value(restaurantId),
      ownerId: Value(ownerId),
      name: Value(name),
      description: Value(description),
      price: Value(price),
      imageUrls: Value(imageUrls),
      discount: discount == null && nullToAbsent
          ? const Value.absent()
          : Value(discount),
      discountPercent: discountPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(discountPercent),
      expiresAt: expiresAt == null && nullToAbsent
          ? const Value.absent()
          : Value(expiresAt),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      viewsCount: Value(viewsCount),
      ingredients: ingredients == null && nullToAbsent
          ? const Value.absent()
          : Value(ingredients),
      isVisible: Value(isVisible),
    );
  }

  factory CachedItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedItemRow(
      id: serializer.fromJson<String>(json['id']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      restaurantId: serializer.fromJson<String>(json['restaurantId']),
      ownerId: serializer.fromJson<String>(json['ownerId']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      price: serializer.fromJson<String>(json['price']),
      imageUrls: serializer.fromJson<List<String>>(json['imageUrls']),
      discount: serializer.fromJson<String?>(json['discount']),
      discountPercent: serializer.fromJson<String?>(json['discountPercent']),
      expiresAt: serializer.fromJson<DateTime?>(json['expiresAt']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      viewsCount: serializer.fromJson<int>(json['viewsCount']),
      ingredients: serializer.fromJson<List<String>?>(json['ingredients']),
      isVisible: serializer.fromJson<bool>(json['isVisible']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'categoryId': serializer.toJson<String>(categoryId),
      'restaurantId': serializer.toJson<String>(restaurantId),
      'ownerId': serializer.toJson<String>(ownerId),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'price': serializer.toJson<String>(price),
      'imageUrls': serializer.toJson<List<String>>(imageUrls),
      'discount': serializer.toJson<String?>(discount),
      'discountPercent': serializer.toJson<String?>(discountPercent),
      'expiresAt': serializer.toJson<DateTime?>(expiresAt),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'viewsCount': serializer.toJson<int>(viewsCount),
      'ingredients': serializer.toJson<List<String>?>(ingredients),
      'isVisible': serializer.toJson<bool>(isVisible),
    };
  }

  CachedItemRow copyWith({
    String? id,
    String? categoryId,
    String? restaurantId,
    String? ownerId,
    String? name,
    String? description,
    String? price,
    List<String>? imageUrls,
    Value<String?> discount = const Value.absent(),
    Value<String?> discountPercent = const Value.absent(),
    Value<DateTime?> expiresAt = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    int? viewsCount,
    Value<List<String>?> ingredients = const Value.absent(),
    bool? isVisible,
  }) => CachedItemRow(
    id: id ?? this.id,
    categoryId: categoryId ?? this.categoryId,
    restaurantId: restaurantId ?? this.restaurantId,
    ownerId: ownerId ?? this.ownerId,
    name: name ?? this.name,
    description: description ?? this.description,
    price: price ?? this.price,
    imageUrls: imageUrls ?? this.imageUrls,
    discount: discount.present ? discount.value : this.discount,
    discountPercent: discountPercent.present
        ? discountPercent.value
        : this.discountPercent,
    expiresAt: expiresAt.present ? expiresAt.value : this.expiresAt,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    viewsCount: viewsCount ?? this.viewsCount,
    ingredients: ingredients.present ? ingredients.value : this.ingredients,
    isVisible: isVisible ?? this.isVisible,
  );
  CachedItemRow copyWithCompanion(CachedItemsCompanion data) {
    return CachedItemRow(
      id: data.id.present ? data.id.value : this.id,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      restaurantId: data.restaurantId.present
          ? data.restaurantId.value
          : this.restaurantId,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      price: data.price.present ? data.price.value : this.price,
      imageUrls: data.imageUrls.present ? data.imageUrls.value : this.imageUrls,
      discount: data.discount.present ? data.discount.value : this.discount,
      discountPercent: data.discountPercent.present
          ? data.discountPercent.value
          : this.discountPercent,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      viewsCount: data.viewsCount.present
          ? data.viewsCount.value
          : this.viewsCount,
      ingredients: data.ingredients.present
          ? data.ingredients.value
          : this.ingredients,
      isVisible: data.isVisible.present ? data.isVisible.value : this.isVisible,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedItemRow(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('restaurantId: $restaurantId, ')
          ..write('ownerId: $ownerId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('price: $price, ')
          ..write('imageUrls: $imageUrls, ')
          ..write('discount: $discount, ')
          ..write('discountPercent: $discountPercent, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('viewsCount: $viewsCount, ')
          ..write('ingredients: $ingredients, ')
          ..write('isVisible: $isVisible')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    categoryId,
    restaurantId,
    ownerId,
    name,
    description,
    price,
    imageUrls,
    discount,
    discountPercent,
    expiresAt,
    createdAt,
    viewsCount,
    ingredients,
    isVisible,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedItemRow &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.restaurantId == this.restaurantId &&
          other.ownerId == this.ownerId &&
          other.name == this.name &&
          other.description == this.description &&
          other.price == this.price &&
          other.imageUrls == this.imageUrls &&
          other.discount == this.discount &&
          other.discountPercent == this.discountPercent &&
          other.expiresAt == this.expiresAt &&
          other.createdAt == this.createdAt &&
          other.viewsCount == this.viewsCount &&
          other.ingredients == this.ingredients &&
          other.isVisible == this.isVisible);
}

class CachedItemsCompanion extends UpdateCompanion<CachedItemRow> {
  final Value<String> id;
  final Value<String> categoryId;
  final Value<String> restaurantId;
  final Value<String> ownerId;
  final Value<String> name;
  final Value<String> description;
  final Value<String> price;
  final Value<List<String>> imageUrls;
  final Value<String?> discount;
  final Value<String?> discountPercent;
  final Value<DateTime?> expiresAt;
  final Value<DateTime?> createdAt;
  final Value<int> viewsCount;
  final Value<List<String>?> ingredients;
  final Value<bool> isVisible;
  final Value<int> rowid;
  const CachedItemsCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.restaurantId = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.price = const Value.absent(),
    this.imageUrls = const Value.absent(),
    this.discount = const Value.absent(),
    this.discountPercent = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.viewsCount = const Value.absent(),
    this.ingredients = const Value.absent(),
    this.isVisible = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedItemsCompanion.insert({
    required String id,
    required String categoryId,
    required String restaurantId,
    required String ownerId,
    required String name,
    required String description,
    required String price,
    required List<String> imageUrls,
    this.discount = const Value.absent(),
    this.discountPercent = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.viewsCount = const Value.absent(),
    this.ingredients = const Value.absent(),
    this.isVisible = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       categoryId = Value(categoryId),
       restaurantId = Value(restaurantId),
       ownerId = Value(ownerId),
       name = Value(name),
       description = Value(description),
       price = Value(price),
       imageUrls = Value(imageUrls);
  static Insertable<CachedItemRow> custom({
    Expression<String>? id,
    Expression<String>? categoryId,
    Expression<String>? restaurantId,
    Expression<String>? ownerId,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? price,
    Expression<String>? imageUrls,
    Expression<String>? discount,
    Expression<String>? discountPercent,
    Expression<DateTime>? expiresAt,
    Expression<DateTime>? createdAt,
    Expression<int>? viewsCount,
    Expression<String>? ingredients,
    Expression<bool>? isVisible,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (restaurantId != null) 'restaurant_id': restaurantId,
      if (ownerId != null) 'owner_id': ownerId,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (price != null) 'price': price,
      if (imageUrls != null) 'image_urls': imageUrls,
      if (discount != null) 'discount': discount,
      if (discountPercent != null) 'discount_percent': discountPercent,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (createdAt != null) 'created_at': createdAt,
      if (viewsCount != null) 'views_count': viewsCount,
      if (ingredients != null) 'ingredients': ingredients,
      if (isVisible != null) 'is_visible': isVisible,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? categoryId,
    Value<String>? restaurantId,
    Value<String>? ownerId,
    Value<String>? name,
    Value<String>? description,
    Value<String>? price,
    Value<List<String>>? imageUrls,
    Value<String?>? discount,
    Value<String?>? discountPercent,
    Value<DateTime?>? expiresAt,
    Value<DateTime?>? createdAt,
    Value<int>? viewsCount,
    Value<List<String>?>? ingredients,
    Value<bool>? isVisible,
    Value<int>? rowid,
  }) {
    return CachedItemsCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      restaurantId: restaurantId ?? this.restaurantId,
      ownerId: ownerId ?? this.ownerId,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrls: imageUrls ?? this.imageUrls,
      discount: discount ?? this.discount,
      discountPercent: discountPercent ?? this.discountPercent,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
      viewsCount: viewsCount ?? this.viewsCount,
      ingredients: ingredients ?? this.ingredients,
      isVisible: isVisible ?? this.isVisible,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (restaurantId.present) {
      map['restaurant_id'] = Variable<String>(restaurantId.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (price.present) {
      map['price'] = Variable<String>(price.value);
    }
    if (imageUrls.present) {
      map['image_urls'] = Variable<String>(
        $CachedItemsTable.$converterimageUrls.toSql(imageUrls.value),
      );
    }
    if (discount.present) {
      map['discount'] = Variable<String>(discount.value);
    }
    if (discountPercent.present) {
      map['discount_percent'] = Variable<String>(discountPercent.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (viewsCount.present) {
      map['views_count'] = Variable<int>(viewsCount.value);
    }
    if (ingredients.present) {
      map['ingredients'] = Variable<String>(
        $CachedItemsTable.$converteringredients.toSql(ingredients.value),
      );
    }
    if (isVisible.present) {
      map['is_visible'] = Variable<bool>(isVisible.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedItemsCompanion(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('restaurantId: $restaurantId, ')
          ..write('ownerId: $ownerId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('price: $price, ')
          ..write('imageUrls: $imageUrls, ')
          ..write('discount: $discount, ')
          ..write('discountPercent: $discountPercent, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('viewsCount: $viewsCount, ')
          ..write('ingredients: $ingredients, ')
          ..write('isVisible: $isVisible, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedOffersTable extends CachedOffers
    with TableInfo<$CachedOffersTable, CachedOfferRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedOffersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _menuIdMeta = const VerificationMeta('menuId');
  @override
  late final GeneratedColumn<String> menuId = GeneratedColumn<String>(
    'menu_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _restaurantIdMeta = const VerificationMeta(
    'restaurantId',
  );
  @override
  late final GeneratedColumn<String> restaurantId = GeneratedColumn<String>(
    'restaurant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<ItemModel>, String> items =
      GeneratedColumn<String>(
        'items',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<ItemModel>>($CachedOffersTable.$converteritems);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<String> price = GeneratedColumn<String>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isVisibleMeta = const VerificationMeta(
    'isVisible',
  );
  @override
  late final GeneratedColumn<bool> isVisible = GeneratedColumn<bool>(
    'is_visible',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_visible" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _viewsCountMeta = const VerificationMeta(
    'viewsCount',
  );
  @override
  late final GeneratedColumn<int> viewsCount = GeneratedColumn<int>(
    'views_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _startsAtMeta = const VerificationMeta(
    'startsAt',
  );
  @override
  late final GeneratedColumn<DateTime> startsAt = GeneratedColumn<DateTime>(
    'starts_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endsAtMeta = const VerificationMeta('endsAt');
  @override
  late final GeneratedColumn<DateTime> endsAt = GeneratedColumn<DateTime>(
    'ends_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    menuId,
    restaurantId,
    ownerId,
    items,
    name,
    description,
    price,
    imageUrl,
    isVisible,
    viewsCount,
    startsAt,
    endsAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_offers';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedOfferRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('menu_id')) {
      context.handle(
        _menuIdMeta,
        menuId.isAcceptableOrUnknown(data['menu_id']!, _menuIdMeta),
      );
    } else if (isInserting) {
      context.missing(_menuIdMeta);
    }
    if (data.containsKey('restaurant_id')) {
      context.handle(
        _restaurantIdMeta,
        restaurantId.isAcceptableOrUnknown(
          data['restaurant_id']!,
          _restaurantIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_restaurantIdMeta);
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_imageUrlMeta);
    }
    if (data.containsKey('is_visible')) {
      context.handle(
        _isVisibleMeta,
        isVisible.isAcceptableOrUnknown(data['is_visible']!, _isVisibleMeta),
      );
    }
    if (data.containsKey('views_count')) {
      context.handle(
        _viewsCountMeta,
        viewsCount.isAcceptableOrUnknown(data['views_count']!, _viewsCountMeta),
      );
    }
    if (data.containsKey('starts_at')) {
      context.handle(
        _startsAtMeta,
        startsAt.isAcceptableOrUnknown(data['starts_at']!, _startsAtMeta),
      );
    }
    if (data.containsKey('ends_at')) {
      context.handle(
        _endsAtMeta,
        endsAt.isAcceptableOrUnknown(data['ends_at']!, _endsAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedOfferRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedOfferRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      menuId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}menu_id'],
      )!,
      restaurantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}restaurant_id'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      )!,
      items: $CachedOffersTable.$converteritems.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}items'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}price'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      )!,
      isVisible: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_visible'],
      )!,
      viewsCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}views_count'],
      )!,
      startsAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}starts_at'],
      ),
      endsAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ends_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
    );
  }

  @override
  $CachedOffersTable createAlias(String alias) {
    return $CachedOffersTable(attachedDatabase, alias);
  }

  static TypeConverter<List<ItemModel>, String> $converteritems =
      const OfferItemsConverter();
}

class CachedOfferRow extends DataClass implements Insertable<CachedOfferRow> {
  final int id;
  final String menuId;
  final String restaurantId;
  final String ownerId;
  final List<ItemModel> items;
  final String name;
  final String description;
  final String price;
  final String imageUrl;
  final bool isVisible;
  final int viewsCount;
  final DateTime? startsAt;
  final DateTime? endsAt;
  final DateTime? createdAt;
  const CachedOfferRow({
    required this.id,
    required this.menuId,
    required this.restaurantId,
    required this.ownerId,
    required this.items,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.isVisible,
    required this.viewsCount,
    this.startsAt,
    this.endsAt,
    this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['menu_id'] = Variable<String>(menuId);
    map['restaurant_id'] = Variable<String>(restaurantId);
    map['owner_id'] = Variable<String>(ownerId);
    {
      map['items'] = Variable<String>(
        $CachedOffersTable.$converteritems.toSql(items),
      );
    }
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['price'] = Variable<String>(price);
    map['image_url'] = Variable<String>(imageUrl);
    map['is_visible'] = Variable<bool>(isVisible);
    map['views_count'] = Variable<int>(viewsCount);
    if (!nullToAbsent || startsAt != null) {
      map['starts_at'] = Variable<DateTime>(startsAt);
    }
    if (!nullToAbsent || endsAt != null) {
      map['ends_at'] = Variable<DateTime>(endsAt);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    return map;
  }

  CachedOffersCompanion toCompanion(bool nullToAbsent) {
    return CachedOffersCompanion(
      id: Value(id),
      menuId: Value(menuId),
      restaurantId: Value(restaurantId),
      ownerId: Value(ownerId),
      items: Value(items),
      name: Value(name),
      description: Value(description),
      price: Value(price),
      imageUrl: Value(imageUrl),
      isVisible: Value(isVisible),
      viewsCount: Value(viewsCount),
      startsAt: startsAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startsAt),
      endsAt: endsAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endsAt),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory CachedOfferRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedOfferRow(
      id: serializer.fromJson<int>(json['id']),
      menuId: serializer.fromJson<String>(json['menuId']),
      restaurantId: serializer.fromJson<String>(json['restaurantId']),
      ownerId: serializer.fromJson<String>(json['ownerId']),
      items: serializer.fromJson<List<ItemModel>>(json['items']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      price: serializer.fromJson<String>(json['price']),
      imageUrl: serializer.fromJson<String>(json['imageUrl']),
      isVisible: serializer.fromJson<bool>(json['isVisible']),
      viewsCount: serializer.fromJson<int>(json['viewsCount']),
      startsAt: serializer.fromJson<DateTime?>(json['startsAt']),
      endsAt: serializer.fromJson<DateTime?>(json['endsAt']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'menuId': serializer.toJson<String>(menuId),
      'restaurantId': serializer.toJson<String>(restaurantId),
      'ownerId': serializer.toJson<String>(ownerId),
      'items': serializer.toJson<List<ItemModel>>(items),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'price': serializer.toJson<String>(price),
      'imageUrl': serializer.toJson<String>(imageUrl),
      'isVisible': serializer.toJson<bool>(isVisible),
      'viewsCount': serializer.toJson<int>(viewsCount),
      'startsAt': serializer.toJson<DateTime?>(startsAt),
      'endsAt': serializer.toJson<DateTime?>(endsAt),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
    };
  }

  CachedOfferRow copyWith({
    int? id,
    String? menuId,
    String? restaurantId,
    String? ownerId,
    List<ItemModel>? items,
    String? name,
    String? description,
    String? price,
    String? imageUrl,
    bool? isVisible,
    int? viewsCount,
    Value<DateTime?> startsAt = const Value.absent(),
    Value<DateTime?> endsAt = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
  }) => CachedOfferRow(
    id: id ?? this.id,
    menuId: menuId ?? this.menuId,
    restaurantId: restaurantId ?? this.restaurantId,
    ownerId: ownerId ?? this.ownerId,
    items: items ?? this.items,
    name: name ?? this.name,
    description: description ?? this.description,
    price: price ?? this.price,
    imageUrl: imageUrl ?? this.imageUrl,
    isVisible: isVisible ?? this.isVisible,
    viewsCount: viewsCount ?? this.viewsCount,
    startsAt: startsAt.present ? startsAt.value : this.startsAt,
    endsAt: endsAt.present ? endsAt.value : this.endsAt,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
  );
  CachedOfferRow copyWithCompanion(CachedOffersCompanion data) {
    return CachedOfferRow(
      id: data.id.present ? data.id.value : this.id,
      menuId: data.menuId.present ? data.menuId.value : this.menuId,
      restaurantId: data.restaurantId.present
          ? data.restaurantId.value
          : this.restaurantId,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      items: data.items.present ? data.items.value : this.items,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      price: data.price.present ? data.price.value : this.price,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      isVisible: data.isVisible.present ? data.isVisible.value : this.isVisible,
      viewsCount: data.viewsCount.present
          ? data.viewsCount.value
          : this.viewsCount,
      startsAt: data.startsAt.present ? data.startsAt.value : this.startsAt,
      endsAt: data.endsAt.present ? data.endsAt.value : this.endsAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedOfferRow(')
          ..write('id: $id, ')
          ..write('menuId: $menuId, ')
          ..write('restaurantId: $restaurantId, ')
          ..write('ownerId: $ownerId, ')
          ..write('items: $items, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('price: $price, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('isVisible: $isVisible, ')
          ..write('viewsCount: $viewsCount, ')
          ..write('startsAt: $startsAt, ')
          ..write('endsAt: $endsAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    menuId,
    restaurantId,
    ownerId,
    items,
    name,
    description,
    price,
    imageUrl,
    isVisible,
    viewsCount,
    startsAt,
    endsAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedOfferRow &&
          other.id == this.id &&
          other.menuId == this.menuId &&
          other.restaurantId == this.restaurantId &&
          other.ownerId == this.ownerId &&
          other.items == this.items &&
          other.name == this.name &&
          other.description == this.description &&
          other.price == this.price &&
          other.imageUrl == this.imageUrl &&
          other.isVisible == this.isVisible &&
          other.viewsCount == this.viewsCount &&
          other.startsAt == this.startsAt &&
          other.endsAt == this.endsAt &&
          other.createdAt == this.createdAt);
}

class CachedOffersCompanion extends UpdateCompanion<CachedOfferRow> {
  final Value<int> id;
  final Value<String> menuId;
  final Value<String> restaurantId;
  final Value<String> ownerId;
  final Value<List<ItemModel>> items;
  final Value<String> name;
  final Value<String> description;
  final Value<String> price;
  final Value<String> imageUrl;
  final Value<bool> isVisible;
  final Value<int> viewsCount;
  final Value<DateTime?> startsAt;
  final Value<DateTime?> endsAt;
  final Value<DateTime?> createdAt;
  const CachedOffersCompanion({
    this.id = const Value.absent(),
    this.menuId = const Value.absent(),
    this.restaurantId = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.items = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.price = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.isVisible = const Value.absent(),
    this.viewsCount = const Value.absent(),
    this.startsAt = const Value.absent(),
    this.endsAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  CachedOffersCompanion.insert({
    this.id = const Value.absent(),
    required String menuId,
    required String restaurantId,
    required String ownerId,
    required List<ItemModel> items,
    required String name,
    required String description,
    required String price,
    required String imageUrl,
    this.isVisible = const Value.absent(),
    this.viewsCount = const Value.absent(),
    this.startsAt = const Value.absent(),
    this.endsAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : menuId = Value(menuId),
       restaurantId = Value(restaurantId),
       ownerId = Value(ownerId),
       items = Value(items),
       name = Value(name),
       description = Value(description),
       price = Value(price),
       imageUrl = Value(imageUrl);
  static Insertable<CachedOfferRow> custom({
    Expression<int>? id,
    Expression<String>? menuId,
    Expression<String>? restaurantId,
    Expression<String>? ownerId,
    Expression<String>? items,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? price,
    Expression<String>? imageUrl,
    Expression<bool>? isVisible,
    Expression<int>? viewsCount,
    Expression<DateTime>? startsAt,
    Expression<DateTime>? endsAt,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (menuId != null) 'menu_id': menuId,
      if (restaurantId != null) 'restaurant_id': restaurantId,
      if (ownerId != null) 'owner_id': ownerId,
      if (items != null) 'items': items,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (price != null) 'price': price,
      if (imageUrl != null) 'image_url': imageUrl,
      if (isVisible != null) 'is_visible': isVisible,
      if (viewsCount != null) 'views_count': viewsCount,
      if (startsAt != null) 'starts_at': startsAt,
      if (endsAt != null) 'ends_at': endsAt,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  CachedOffersCompanion copyWith({
    Value<int>? id,
    Value<String>? menuId,
    Value<String>? restaurantId,
    Value<String>? ownerId,
    Value<List<ItemModel>>? items,
    Value<String>? name,
    Value<String>? description,
    Value<String>? price,
    Value<String>? imageUrl,
    Value<bool>? isVisible,
    Value<int>? viewsCount,
    Value<DateTime?>? startsAt,
    Value<DateTime?>? endsAt,
    Value<DateTime?>? createdAt,
  }) {
    return CachedOffersCompanion(
      id: id ?? this.id,
      menuId: menuId ?? this.menuId,
      restaurantId: restaurantId ?? this.restaurantId,
      ownerId: ownerId ?? this.ownerId,
      items: items ?? this.items,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      isVisible: isVisible ?? this.isVisible,
      viewsCount: viewsCount ?? this.viewsCount,
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (menuId.present) {
      map['menu_id'] = Variable<String>(menuId.value);
    }
    if (restaurantId.present) {
      map['restaurant_id'] = Variable<String>(restaurantId.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (items.present) {
      map['items'] = Variable<String>(
        $CachedOffersTable.$converteritems.toSql(items.value),
      );
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (price.present) {
      map['price'] = Variable<String>(price.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (isVisible.present) {
      map['is_visible'] = Variable<bool>(isVisible.value);
    }
    if (viewsCount.present) {
      map['views_count'] = Variable<int>(viewsCount.value);
    }
    if (startsAt.present) {
      map['starts_at'] = Variable<DateTime>(startsAt.value);
    }
    if (endsAt.present) {
      map['ends_at'] = Variable<DateTime>(endsAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedOffersCompanion(')
          ..write('id: $id, ')
          ..write('menuId: $menuId, ')
          ..write('restaurantId: $restaurantId, ')
          ..write('ownerId: $ownerId, ')
          ..write('items: $items, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('price: $price, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('isVisible: $isVisible, ')
          ..write('viewsCount: $viewsCount, ')
          ..write('startsAt: $startsAt, ')
          ..write('endsAt: $endsAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $CachedBannersTable extends CachedBanners
    with TableInfo<$CachedBannersTable, CachedBannerRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedBannersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _menuIdMeta = const VerificationMeta('menuId');
  @override
  late final GeneratedColumn<String> menuId = GeneratedColumn<String>(
    'menu_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _redirectUrlMeta = const VerificationMeta(
    'redirectUrl',
  );
  @override
  late final GeneratedColumn<String> redirectUrl = GeneratedColumn<String>(
    'redirect_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isLiveMeta = const VerificationMeta('isLive');
  @override
  late final GeneratedColumn<bool> isLive = GeneratedColumn<bool>(
    'is_live',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_live" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _interactionsMeta = const VerificationMeta(
    'interactions',
  );
  @override
  late final GeneratedColumn<int> interactions = GeneratedColumn<int>(
    'interactions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
    'expires_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    menuId,
    imageUrl,
    redirectUrl,
    isLive,
    interactions,
    createdAt,
    expiresAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_banners';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedBannerRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('menu_id')) {
      context.handle(
        _menuIdMeta,
        menuId.isAcceptableOrUnknown(data['menu_id']!, _menuIdMeta),
      );
    } else if (isInserting) {
      context.missing(_menuIdMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_imageUrlMeta);
    }
    if (data.containsKey('redirect_url')) {
      context.handle(
        _redirectUrlMeta,
        redirectUrl.isAcceptableOrUnknown(
          data['redirect_url']!,
          _redirectUrlMeta,
        ),
      );
    }
    if (data.containsKey('is_live')) {
      context.handle(
        _isLiveMeta,
        isLive.isAcceptableOrUnknown(data['is_live']!, _isLiveMeta),
      );
    }
    if (data.containsKey('interactions')) {
      context.handle(
        _interactionsMeta,
        interactions.isAcceptableOrUnknown(
          data['interactions']!,
          _interactionsMeta,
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
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedBannerRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedBannerRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      menuId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}menu_id'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      )!,
      redirectUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}redirect_url'],
      ),
      isLive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_live'],
      )!,
      interactions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interactions'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expires_at'],
      ),
    );
  }

  @override
  $CachedBannersTable createAlias(String alias) {
    return $CachedBannersTable(attachedDatabase, alias);
  }
}

class CachedBannerRow extends DataClass implements Insertable<CachedBannerRow> {
  final String id;
  final String menuId;
  final String imageUrl;
  final String? redirectUrl;
  final bool isLive;
  final int interactions;
  final DateTime createdAt;
  final DateTime? expiresAt;
  const CachedBannerRow({
    required this.id,
    required this.menuId,
    required this.imageUrl,
    this.redirectUrl,
    required this.isLive,
    required this.interactions,
    required this.createdAt,
    this.expiresAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['menu_id'] = Variable<String>(menuId);
    map['image_url'] = Variable<String>(imageUrl);
    if (!nullToAbsent || redirectUrl != null) {
      map['redirect_url'] = Variable<String>(redirectUrl);
    }
    map['is_live'] = Variable<bool>(isLive);
    map['interactions'] = Variable<int>(interactions);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || expiresAt != null) {
      map['expires_at'] = Variable<DateTime>(expiresAt);
    }
    return map;
  }

  CachedBannersCompanion toCompanion(bool nullToAbsent) {
    return CachedBannersCompanion(
      id: Value(id),
      menuId: Value(menuId),
      imageUrl: Value(imageUrl),
      redirectUrl: redirectUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(redirectUrl),
      isLive: Value(isLive),
      interactions: Value(interactions),
      createdAt: Value(createdAt),
      expiresAt: expiresAt == null && nullToAbsent
          ? const Value.absent()
          : Value(expiresAt),
    );
  }

  factory CachedBannerRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedBannerRow(
      id: serializer.fromJson<String>(json['id']),
      menuId: serializer.fromJson<String>(json['menuId']),
      imageUrl: serializer.fromJson<String>(json['imageUrl']),
      redirectUrl: serializer.fromJson<String?>(json['redirectUrl']),
      isLive: serializer.fromJson<bool>(json['isLive']),
      interactions: serializer.fromJson<int>(json['interactions']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      expiresAt: serializer.fromJson<DateTime?>(json['expiresAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'menuId': serializer.toJson<String>(menuId),
      'imageUrl': serializer.toJson<String>(imageUrl),
      'redirectUrl': serializer.toJson<String?>(redirectUrl),
      'isLive': serializer.toJson<bool>(isLive),
      'interactions': serializer.toJson<int>(interactions),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'expiresAt': serializer.toJson<DateTime?>(expiresAt),
    };
  }

  CachedBannerRow copyWith({
    String? id,
    String? menuId,
    String? imageUrl,
    Value<String?> redirectUrl = const Value.absent(),
    bool? isLive,
    int? interactions,
    DateTime? createdAt,
    Value<DateTime?> expiresAt = const Value.absent(),
  }) => CachedBannerRow(
    id: id ?? this.id,
    menuId: menuId ?? this.menuId,
    imageUrl: imageUrl ?? this.imageUrl,
    redirectUrl: redirectUrl.present ? redirectUrl.value : this.redirectUrl,
    isLive: isLive ?? this.isLive,
    interactions: interactions ?? this.interactions,
    createdAt: createdAt ?? this.createdAt,
    expiresAt: expiresAt.present ? expiresAt.value : this.expiresAt,
  );
  CachedBannerRow copyWithCompanion(CachedBannersCompanion data) {
    return CachedBannerRow(
      id: data.id.present ? data.id.value : this.id,
      menuId: data.menuId.present ? data.menuId.value : this.menuId,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      redirectUrl: data.redirectUrl.present
          ? data.redirectUrl.value
          : this.redirectUrl,
      isLive: data.isLive.present ? data.isLive.value : this.isLive,
      interactions: data.interactions.present
          ? data.interactions.value
          : this.interactions,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedBannerRow(')
          ..write('id: $id, ')
          ..write('menuId: $menuId, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('redirectUrl: $redirectUrl, ')
          ..write('isLive: $isLive, ')
          ..write('interactions: $interactions, ')
          ..write('createdAt: $createdAt, ')
          ..write('expiresAt: $expiresAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    menuId,
    imageUrl,
    redirectUrl,
    isLive,
    interactions,
    createdAt,
    expiresAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedBannerRow &&
          other.id == this.id &&
          other.menuId == this.menuId &&
          other.imageUrl == this.imageUrl &&
          other.redirectUrl == this.redirectUrl &&
          other.isLive == this.isLive &&
          other.interactions == this.interactions &&
          other.createdAt == this.createdAt &&
          other.expiresAt == this.expiresAt);
}

class CachedBannersCompanion extends UpdateCompanion<CachedBannerRow> {
  final Value<String> id;
  final Value<String> menuId;
  final Value<String> imageUrl;
  final Value<String?> redirectUrl;
  final Value<bool> isLive;
  final Value<int> interactions;
  final Value<DateTime> createdAt;
  final Value<DateTime?> expiresAt;
  final Value<int> rowid;
  const CachedBannersCompanion({
    this.id = const Value.absent(),
    this.menuId = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.redirectUrl = const Value.absent(),
    this.isLive = const Value.absent(),
    this.interactions = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedBannersCompanion.insert({
    required String id,
    required String menuId,
    required String imageUrl,
    this.redirectUrl = const Value.absent(),
    this.isLive = const Value.absent(),
    this.interactions = const Value.absent(),
    required DateTime createdAt,
    this.expiresAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       menuId = Value(menuId),
       imageUrl = Value(imageUrl),
       createdAt = Value(createdAt);
  static Insertable<CachedBannerRow> custom({
    Expression<String>? id,
    Expression<String>? menuId,
    Expression<String>? imageUrl,
    Expression<String>? redirectUrl,
    Expression<bool>? isLive,
    Expression<int>? interactions,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? expiresAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (menuId != null) 'menu_id': menuId,
      if (imageUrl != null) 'image_url': imageUrl,
      if (redirectUrl != null) 'redirect_url': redirectUrl,
      if (isLive != null) 'is_live': isLive,
      if (interactions != null) 'interactions': interactions,
      if (createdAt != null) 'created_at': createdAt,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedBannersCompanion copyWith({
    Value<String>? id,
    Value<String>? menuId,
    Value<String>? imageUrl,
    Value<String?>? redirectUrl,
    Value<bool>? isLive,
    Value<int>? interactions,
    Value<DateTime>? createdAt,
    Value<DateTime?>? expiresAt,
    Value<int>? rowid,
  }) {
    return CachedBannersCompanion(
      id: id ?? this.id,
      menuId: menuId ?? this.menuId,
      imageUrl: imageUrl ?? this.imageUrl,
      redirectUrl: redirectUrl ?? this.redirectUrl,
      isLive: isLive ?? this.isLive,
      interactions: interactions ?? this.interactions,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (menuId.present) {
      map['menu_id'] = Variable<String>(menuId.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (redirectUrl.present) {
      map['redirect_url'] = Variable<String>(redirectUrl.value);
    }
    if (isLive.present) {
      map['is_live'] = Variable<bool>(isLive.value);
    }
    if (interactions.present) {
      map['interactions'] = Variable<int>(interactions.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedBannersCompanion(')
          ..write('id: $id, ')
          ..write('menuId: $menuId, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('redirectUrl: $redirectUrl, ')
          ..write('isLive: $isLive, ')
          ..write('interactions: $interactions, ')
          ..write('createdAt: $createdAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedCommentsTable extends CachedComments
    with TableInfo<$CachedCommentsTable, CachedCommentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedCommentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _restaurantIdMeta = const VerificationMeta(
    'restaurantId',
  );
  @override
  late final GeneratedColumn<String> restaurantId = GeneratedColumn<String>(
    'restaurant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reviewerNameMeta = const VerificationMeta(
    'reviewerName',
  );
  @override
  late final GeneratedColumn<String> reviewerName = GeneratedColumn<String>(
    'reviewer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userPhoneMeta = const VerificationMeta(
    'userPhone',
  );
  @override
  late final GeneratedColumn<String> userPhone = GeneratedColumn<String>(
    'user_phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
    'rating',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _commentMeta = const VerificationMeta(
    'comment',
  );
  @override
  late final GeneratedColumn<String> comment = GeneratedColumn<String>(
    'comment',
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
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    restaurantId,
    reviewerName,
    userPhone,
    rating,
    comment,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_comments';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedCommentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('restaurant_id')) {
      context.handle(
        _restaurantIdMeta,
        restaurantId.isAcceptableOrUnknown(
          data['restaurant_id']!,
          _restaurantIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_restaurantIdMeta);
    }
    if (data.containsKey('reviewer_name')) {
      context.handle(
        _reviewerNameMeta,
        reviewerName.isAcceptableOrUnknown(
          data['reviewer_name']!,
          _reviewerNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reviewerNameMeta);
    }
    if (data.containsKey('user_phone')) {
      context.handle(
        _userPhoneMeta,
        userPhone.isAcceptableOrUnknown(data['user_phone']!, _userPhoneMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    } else if (isInserting) {
      context.missing(_ratingMeta);
    }
    if (data.containsKey('comment')) {
      context.handle(
        _commentMeta,
        comment.isAcceptableOrUnknown(data['comment']!, _commentMeta),
      );
    } else if (isInserting) {
      context.missing(_commentMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedCommentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedCommentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      restaurantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}restaurant_id'],
      )!,
      reviewerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reviewer_name'],
      )!,
      userPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_phone'],
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating'],
      )!,
      comment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comment'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
    );
  }

  @override
  $CachedCommentsTable createAlias(String alias) {
    return $CachedCommentsTable(attachedDatabase, alias);
  }
}

class CachedCommentRow extends DataClass
    implements Insertable<CachedCommentRow> {
  final String id;
  final String restaurantId;
  final String reviewerName;
  final String? userPhone;
  final int rating;
  final String comment;
  final DateTime? createdAt;
  const CachedCommentRow({
    required this.id,
    required this.restaurantId,
    required this.reviewerName,
    this.userPhone,
    required this.rating,
    required this.comment,
    this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['restaurant_id'] = Variable<String>(restaurantId);
    map['reviewer_name'] = Variable<String>(reviewerName);
    if (!nullToAbsent || userPhone != null) {
      map['user_phone'] = Variable<String>(userPhone);
    }
    map['rating'] = Variable<int>(rating);
    map['comment'] = Variable<String>(comment);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    return map;
  }

  CachedCommentsCompanion toCompanion(bool nullToAbsent) {
    return CachedCommentsCompanion(
      id: Value(id),
      restaurantId: Value(restaurantId),
      reviewerName: Value(reviewerName),
      userPhone: userPhone == null && nullToAbsent
          ? const Value.absent()
          : Value(userPhone),
      rating: Value(rating),
      comment: Value(comment),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory CachedCommentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedCommentRow(
      id: serializer.fromJson<String>(json['id']),
      restaurantId: serializer.fromJson<String>(json['restaurantId']),
      reviewerName: serializer.fromJson<String>(json['reviewerName']),
      userPhone: serializer.fromJson<String?>(json['userPhone']),
      rating: serializer.fromJson<int>(json['rating']),
      comment: serializer.fromJson<String>(json['comment']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'restaurantId': serializer.toJson<String>(restaurantId),
      'reviewerName': serializer.toJson<String>(reviewerName),
      'userPhone': serializer.toJson<String?>(userPhone),
      'rating': serializer.toJson<int>(rating),
      'comment': serializer.toJson<String>(comment),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
    };
  }

  CachedCommentRow copyWith({
    String? id,
    String? restaurantId,
    String? reviewerName,
    Value<String?> userPhone = const Value.absent(),
    int? rating,
    String? comment,
    Value<DateTime?> createdAt = const Value.absent(),
  }) => CachedCommentRow(
    id: id ?? this.id,
    restaurantId: restaurantId ?? this.restaurantId,
    reviewerName: reviewerName ?? this.reviewerName,
    userPhone: userPhone.present ? userPhone.value : this.userPhone,
    rating: rating ?? this.rating,
    comment: comment ?? this.comment,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
  );
  CachedCommentRow copyWithCompanion(CachedCommentsCompanion data) {
    return CachedCommentRow(
      id: data.id.present ? data.id.value : this.id,
      restaurantId: data.restaurantId.present
          ? data.restaurantId.value
          : this.restaurantId,
      reviewerName: data.reviewerName.present
          ? data.reviewerName.value
          : this.reviewerName,
      userPhone: data.userPhone.present ? data.userPhone.value : this.userPhone,
      rating: data.rating.present ? data.rating.value : this.rating,
      comment: data.comment.present ? data.comment.value : this.comment,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedCommentRow(')
          ..write('id: $id, ')
          ..write('restaurantId: $restaurantId, ')
          ..write('reviewerName: $reviewerName, ')
          ..write('userPhone: $userPhone, ')
          ..write('rating: $rating, ')
          ..write('comment: $comment, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    restaurantId,
    reviewerName,
    userPhone,
    rating,
    comment,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedCommentRow &&
          other.id == this.id &&
          other.restaurantId == this.restaurantId &&
          other.reviewerName == this.reviewerName &&
          other.userPhone == this.userPhone &&
          other.rating == this.rating &&
          other.comment == this.comment &&
          other.createdAt == this.createdAt);
}

class CachedCommentsCompanion extends UpdateCompanion<CachedCommentRow> {
  final Value<String> id;
  final Value<String> restaurantId;
  final Value<String> reviewerName;
  final Value<String?> userPhone;
  final Value<int> rating;
  final Value<String> comment;
  final Value<DateTime?> createdAt;
  final Value<int> rowid;
  const CachedCommentsCompanion({
    this.id = const Value.absent(),
    this.restaurantId = const Value.absent(),
    this.reviewerName = const Value.absent(),
    this.userPhone = const Value.absent(),
    this.rating = const Value.absent(),
    this.comment = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedCommentsCompanion.insert({
    required String id,
    required String restaurantId,
    required String reviewerName,
    this.userPhone = const Value.absent(),
    required int rating,
    required String comment,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       restaurantId = Value(restaurantId),
       reviewerName = Value(reviewerName),
       rating = Value(rating),
       comment = Value(comment);
  static Insertable<CachedCommentRow> custom({
    Expression<String>? id,
    Expression<String>? restaurantId,
    Expression<String>? reviewerName,
    Expression<String>? userPhone,
    Expression<int>? rating,
    Expression<String>? comment,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (restaurantId != null) 'restaurant_id': restaurantId,
      if (reviewerName != null) 'reviewer_name': reviewerName,
      if (userPhone != null) 'user_phone': userPhone,
      if (rating != null) 'rating': rating,
      if (comment != null) 'comment': comment,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedCommentsCompanion copyWith({
    Value<String>? id,
    Value<String>? restaurantId,
    Value<String>? reviewerName,
    Value<String?>? userPhone,
    Value<int>? rating,
    Value<String>? comment,
    Value<DateTime?>? createdAt,
    Value<int>? rowid,
  }) {
    return CachedCommentsCompanion(
      id: id ?? this.id,
      restaurantId: restaurantId ?? this.restaurantId,
      reviewerName: reviewerName ?? this.reviewerName,
      userPhone: userPhone ?? this.userPhone,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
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
    if (restaurantId.present) {
      map['restaurant_id'] = Variable<String>(restaurantId.value);
    }
    if (reviewerName.present) {
      map['reviewer_name'] = Variable<String>(reviewerName.value);
    }
    if (userPhone.present) {
      map['user_phone'] = Variable<String>(userPhone.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (comment.present) {
      map['comment'] = Variable<String>(comment.value);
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
    return (StringBuffer('CachedCommentsCompanion(')
          ..write('id: $id, ')
          ..write('restaurantId: $restaurantId, ')
          ..write('reviewerName: $reviewerName, ')
          ..write('userPhone: $userPhone, ')
          ..write('rating: $rating, ')
          ..write('comment: $comment, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedEntitlementsTable extends CachedEntitlements
    with TableInfo<$CachedEntitlementsTable, CachedEntitlementRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedEntitlementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entitlementJsonMeta = const VerificationMeta(
    'entitlementJson',
  );
  @override
  late final GeneratedColumn<String> entitlementJson = GeneratedColumn<String>(
    'entitlement_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fetchedAtMeta = const VerificationMeta(
    'fetchedAt',
  );
  @override
  late final GeneratedColumn<DateTime> fetchedAt = GeneratedColumn<DateTime>(
    'fetched_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [userId, entitlementJson, fetchedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_entitlements';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedEntitlementRow> instance, {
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
    if (data.containsKey('entitlement_json')) {
      context.handle(
        _entitlementJsonMeta,
        entitlementJson.isAcceptableOrUnknown(
          data['entitlement_json']!,
          _entitlementJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_entitlementJsonMeta);
    }
    if (data.containsKey('fetched_at')) {
      context.handle(
        _fetchedAtMeta,
        fetchedAt.isAcceptableOrUnknown(data['fetched_at']!, _fetchedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_fetchedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId};
  @override
  CachedEntitlementRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedEntitlementRow(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      entitlementJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entitlement_json'],
      )!,
      fetchedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fetched_at'],
      )!,
    );
  }

  @override
  $CachedEntitlementsTable createAlias(String alias) {
    return $CachedEntitlementsTable(attachedDatabase, alias);
  }
}

class CachedEntitlementRow extends DataClass
    implements Insertable<CachedEntitlementRow> {
  final String userId;
  final String entitlementJson;
  final DateTime fetchedAt;
  const CachedEntitlementRow({
    required this.userId,
    required this.entitlementJson,
    required this.fetchedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['entitlement_json'] = Variable<String>(entitlementJson);
    map['fetched_at'] = Variable<DateTime>(fetchedAt);
    return map;
  }

  CachedEntitlementsCompanion toCompanion(bool nullToAbsent) {
    return CachedEntitlementsCompanion(
      userId: Value(userId),
      entitlementJson: Value(entitlementJson),
      fetchedAt: Value(fetchedAt),
    );
  }

  factory CachedEntitlementRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedEntitlementRow(
      userId: serializer.fromJson<String>(json['userId']),
      entitlementJson: serializer.fromJson<String>(json['entitlementJson']),
      fetchedAt: serializer.fromJson<DateTime>(json['fetchedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'entitlementJson': serializer.toJson<String>(entitlementJson),
      'fetchedAt': serializer.toJson<DateTime>(fetchedAt),
    };
  }

  CachedEntitlementRow copyWith({
    String? userId,
    String? entitlementJson,
    DateTime? fetchedAt,
  }) => CachedEntitlementRow(
    userId: userId ?? this.userId,
    entitlementJson: entitlementJson ?? this.entitlementJson,
    fetchedAt: fetchedAt ?? this.fetchedAt,
  );
  CachedEntitlementRow copyWithCompanion(CachedEntitlementsCompanion data) {
    return CachedEntitlementRow(
      userId: data.userId.present ? data.userId.value : this.userId,
      entitlementJson: data.entitlementJson.present
          ? data.entitlementJson.value
          : this.entitlementJson,
      fetchedAt: data.fetchedAt.present ? data.fetchedAt.value : this.fetchedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedEntitlementRow(')
          ..write('userId: $userId, ')
          ..write('entitlementJson: $entitlementJson, ')
          ..write('fetchedAt: $fetchedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(userId, entitlementJson, fetchedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedEntitlementRow &&
          other.userId == this.userId &&
          other.entitlementJson == this.entitlementJson &&
          other.fetchedAt == this.fetchedAt);
}

class CachedEntitlementsCompanion
    extends UpdateCompanion<CachedEntitlementRow> {
  final Value<String> userId;
  final Value<String> entitlementJson;
  final Value<DateTime> fetchedAt;
  final Value<int> rowid;
  const CachedEntitlementsCompanion({
    this.userId = const Value.absent(),
    this.entitlementJson = const Value.absent(),
    this.fetchedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedEntitlementsCompanion.insert({
    required String userId,
    required String entitlementJson,
    required DateTime fetchedAt,
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       entitlementJson = Value(entitlementJson),
       fetchedAt = Value(fetchedAt);
  static Insertable<CachedEntitlementRow> custom({
    Expression<String>? userId,
    Expression<String>? entitlementJson,
    Expression<DateTime>? fetchedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (entitlementJson != null) 'entitlement_json': entitlementJson,
      if (fetchedAt != null) 'fetched_at': fetchedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedEntitlementsCompanion copyWith({
    Value<String>? userId,
    Value<String>? entitlementJson,
    Value<DateTime>? fetchedAt,
    Value<int>? rowid,
  }) {
    return CachedEntitlementsCompanion(
      userId: userId ?? this.userId,
      entitlementJson: entitlementJson ?? this.entitlementJson,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (entitlementJson.present) {
      map['entitlement_json'] = Variable<String>(entitlementJson.value);
    }
    if (fetchedAt.present) {
      map['fetched_at'] = Variable<DateTime>(fetchedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedEntitlementsCompanion(')
          ..write('userId: $userId, ')
          ..write('entitlementJson: $entitlementJson, ')
          ..write('fetchedAt: $fetchedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CacheMetadataTable cacheMetadata = $CacheMetadataTable(this);
  late final $CachedProfilesTable cachedProfiles = $CachedProfilesTable(this);
  late final $CachedCategoriesTable cachedCategories = $CachedCategoriesTable(
    this,
  );
  late final $CachedItemsTable cachedItems = $CachedItemsTable(this);
  late final $CachedOffersTable cachedOffers = $CachedOffersTable(this);
  late final $CachedBannersTable cachedBanners = $CachedBannersTable(this);
  late final $CachedCommentsTable cachedComments = $CachedCommentsTable(this);
  late final $CachedEntitlementsTable cachedEntitlements =
      $CachedEntitlementsTable(this);
  late final Index idxCacheMetaEntity = Index(
    'idx_cache_meta_entity',
    'CREATE INDEX idx_cache_meta_entity ON cache_metadata (entity_type)',
  );
  late final Index idxCacheMetaScope = Index(
    'idx_cache_meta_scope',
    'CREATE INDEX idx_cache_meta_scope ON cache_metadata (entity_type, scope_id)',
  );
  late final Index idxCachedCategoriesMenu = Index(
    'idx_cached_categories_menu',
    'CREATE INDEX idx_cached_categories_menu ON cached_categories (menu_id)',
  );
  late final Index idxCachedItemsCategory = Index(
    'idx_cached_items_category',
    'CREATE INDEX idx_cached_items_category ON cached_items (category_id)',
  );
  late final Index idxCachedItemsRestaurant = Index(
    'idx_cached_items_restaurant',
    'CREATE INDEX idx_cached_items_restaurant ON cached_items (restaurant_id)',
  );
  late final Index idxCachedOffersMenu = Index(
    'idx_cached_offers_menu',
    'CREATE INDEX idx_cached_offers_menu ON cached_offers (menu_id)',
  );
  late final Index idxCachedBannersMenu = Index(
    'idx_cached_banners_menu',
    'CREATE INDEX idx_cached_banners_menu ON cached_banners (menu_id)',
  );
  late final Index idxCachedCommentsRestaurant = Index(
    'idx_cached_comments_restaurant',
    'CREATE INDEX idx_cached_comments_restaurant ON cached_comments (restaurant_id)',
  );
  late final Index idxCachedCommentsRestaurantRating = Index(
    'idx_cached_comments_restaurant_rating',
    'CREATE INDEX idx_cached_comments_restaurant_rating ON cached_comments (restaurant_id, rating)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    cacheMetadata,
    cachedProfiles,
    cachedCategories,
    cachedItems,
    cachedOffers,
    cachedBanners,
    cachedComments,
    cachedEntitlements,
    idxCacheMetaEntity,
    idxCacheMetaScope,
    idxCachedCategoriesMenu,
    idxCachedItemsCategory,
    idxCachedItemsRestaurant,
    idxCachedOffersMenu,
    idxCachedBannersMenu,
    idxCachedCommentsRestaurant,
    idxCachedCommentsRestaurantRating,
  ];
}

typedef $$CacheMetadataTableCreateCompanionBuilder =
    CacheMetadataCompanion Function({
      required String cacheKey,
      required String entityType,
      required String scopeId,
      Value<bool> isValid,
      Value<int> version,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$CacheMetadataTableUpdateCompanionBuilder =
    CacheMetadataCompanion Function({
      Value<String> cacheKey,
      Value<String> entityType,
      Value<String> scopeId,
      Value<bool> isValid,
      Value<int> version,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$CacheMetadataTableFilterComposer
    extends Composer<_$AppDatabase, $CacheMetadataTable> {
  $$CacheMetadataTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get cacheKey => $composableBuilder(
    column: $table.cacheKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scopeId => $composableBuilder(
    column: $table.scopeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isValid => $composableBuilder(
    column: $table.isValid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CacheMetadataTableOrderingComposer
    extends Composer<_$AppDatabase, $CacheMetadataTable> {
  $$CacheMetadataTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get cacheKey => $composableBuilder(
    column: $table.cacheKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scopeId => $composableBuilder(
    column: $table.scopeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isValid => $composableBuilder(
    column: $table.isValid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CacheMetadataTableAnnotationComposer
    extends Composer<_$AppDatabase, $CacheMetadataTable> {
  $$CacheMetadataTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get cacheKey =>
      $composableBuilder(column: $table.cacheKey, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scopeId =>
      $composableBuilder(column: $table.scopeId, builder: (column) => column);

  GeneratedColumn<bool> get isValid =>
      $composableBuilder(column: $table.isValid, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CacheMetadataTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CacheMetadataTable,
          CacheMetadataRow,
          $$CacheMetadataTableFilterComposer,
          $$CacheMetadataTableOrderingComposer,
          $$CacheMetadataTableAnnotationComposer,
          $$CacheMetadataTableCreateCompanionBuilder,
          $$CacheMetadataTableUpdateCompanionBuilder,
          (
            CacheMetadataRow,
            BaseReferences<
              _$AppDatabase,
              $CacheMetadataTable,
              CacheMetadataRow
            >,
          ),
          CacheMetadataRow,
          PrefetchHooks Function()
        > {
  $$CacheMetadataTableTableManager(_$AppDatabase db, $CacheMetadataTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CacheMetadataTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CacheMetadataTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CacheMetadataTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> cacheKey = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> scopeId = const Value.absent(),
                Value<bool> isValid = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CacheMetadataCompanion(
                cacheKey: cacheKey,
                entityType: entityType,
                scopeId: scopeId,
                isValid: isValid,
                version: version,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String cacheKey,
                required String entityType,
                required String scopeId,
                Value<bool> isValid = const Value.absent(),
                Value<int> version = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => CacheMetadataCompanion.insert(
                cacheKey: cacheKey,
                entityType: entityType,
                scopeId: scopeId,
                isValid: isValid,
                version: version,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CacheMetadataTable, CacheMetadataRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CacheMetadataTable,
                    CacheMetadataRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CacheMetadataTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CacheMetadataTable,
      CacheMetadataRow,
      $$CacheMetadataTableFilterComposer,
      $$CacheMetadataTableOrderingComposer,
      $$CacheMetadataTableAnnotationComposer,
      $$CacheMetadataTableCreateCompanionBuilder,
      $$CacheMetadataTableUpdateCompanionBuilder,
      (
        CacheMetadataRow,
        BaseReferences<_$AppDatabase, $CacheMetadataTable, CacheMetadataRow>,
      ),
      CacheMetadataRow,
      PrefetchHooks Function()
    >;
typedef $$CachedProfilesTableCreateCompanionBuilder =
    CachedProfilesCompanion Function({
      required String id,
      required String userName,
      required String email,
      required String phone,
      Value<String?> restaurantId,
      required String restaurantName,
      required String restaurantAddress,
      Value<String?> restaurantLogoUrl,
      Value<String?> restaurantDescription,
      Value<DateTime?> createdAt,
      Value<String?> menuId,
      Value<String?> menuUrl,
      Value<String?> menuTitle,
      Value<String?> themeId,
      Value<double> lat,
      Value<double> lng,
      Value<String?> opensAt,
      Value<String?> closesAt,
      Value<int> rowid,
    });
typedef $$CachedProfilesTableUpdateCompanionBuilder =
    CachedProfilesCompanion Function({
      Value<String> id,
      Value<String> userName,
      Value<String> email,
      Value<String> phone,
      Value<String?> restaurantId,
      Value<String> restaurantName,
      Value<String> restaurantAddress,
      Value<String?> restaurantLogoUrl,
      Value<String?> restaurantDescription,
      Value<DateTime?> createdAt,
      Value<String?> menuId,
      Value<String?> menuUrl,
      Value<String?> menuTitle,
      Value<String?> themeId,
      Value<double> lat,
      Value<double> lng,
      Value<String?> opensAt,
      Value<String?> closesAt,
      Value<int> rowid,
    });

class $$CachedProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedProfilesTable> {
  $$CachedProfilesTableFilterComposer({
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

  ColumnFilters<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get restaurantId => $composableBuilder(
    column: $table.restaurantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get restaurantName => $composableBuilder(
    column: $table.restaurantName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get restaurantAddress => $composableBuilder(
    column: $table.restaurantAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get restaurantLogoUrl => $composableBuilder(
    column: $table.restaurantLogoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get restaurantDescription => $composableBuilder(
    column: $table.restaurantDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get menuId => $composableBuilder(
    column: $table.menuId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get menuUrl => $composableBuilder(
    column: $table.menuUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get menuTitle => $composableBuilder(
    column: $table.menuTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeId => $composableBuilder(
    column: $table.themeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opensAt => $composableBuilder(
    column: $table.opensAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get closesAt => $composableBuilder(
    column: $table.closesAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedProfilesTable> {
  $$CachedProfilesTableOrderingComposer({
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

  ColumnOrderings<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get restaurantId => $composableBuilder(
    column: $table.restaurantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get restaurantName => $composableBuilder(
    column: $table.restaurantName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get restaurantAddress => $composableBuilder(
    column: $table.restaurantAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get restaurantLogoUrl => $composableBuilder(
    column: $table.restaurantLogoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get restaurantDescription => $composableBuilder(
    column: $table.restaurantDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get menuId => $composableBuilder(
    column: $table.menuId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get menuUrl => $composableBuilder(
    column: $table.menuUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get menuTitle => $composableBuilder(
    column: $table.menuTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeId => $composableBuilder(
    column: $table.themeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opensAt => $composableBuilder(
    column: $table.opensAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get closesAt => $composableBuilder(
    column: $table.closesAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedProfilesTable> {
  $$CachedProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userName =>
      $composableBuilder(column: $table.userName, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get restaurantId => $composableBuilder(
    column: $table.restaurantId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get restaurantName => $composableBuilder(
    column: $table.restaurantName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get restaurantAddress => $composableBuilder(
    column: $table.restaurantAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get restaurantLogoUrl => $composableBuilder(
    column: $table.restaurantLogoUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get restaurantDescription => $composableBuilder(
    column: $table.restaurantDescription,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get menuId =>
      $composableBuilder(column: $table.menuId, builder: (column) => column);

  GeneratedColumn<String> get menuUrl =>
      $composableBuilder(column: $table.menuUrl, builder: (column) => column);

  GeneratedColumn<String> get menuTitle =>
      $composableBuilder(column: $table.menuTitle, builder: (column) => column);

  GeneratedColumn<String> get themeId =>
      $composableBuilder(column: $table.themeId, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lng =>
      $composableBuilder(column: $table.lng, builder: (column) => column);

  GeneratedColumn<String> get opensAt =>
      $composableBuilder(column: $table.opensAt, builder: (column) => column);

  GeneratedColumn<String> get closesAt =>
      $composableBuilder(column: $table.closesAt, builder: (column) => column);
}

class $$CachedProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedProfilesTable,
          CachedProfileRow,
          $$CachedProfilesTableFilterComposer,
          $$CachedProfilesTableOrderingComposer,
          $$CachedProfilesTableAnnotationComposer,
          $$CachedProfilesTableCreateCompanionBuilder,
          $$CachedProfilesTableUpdateCompanionBuilder,
          (
            CachedProfileRow,
            BaseReferences<
              _$AppDatabase,
              $CachedProfilesTable,
              CachedProfileRow
            >,
          ),
          CachedProfileRow,
          PrefetchHooks Function()
        > {
  $$CachedProfilesTableTableManager(
    _$AppDatabase db,
    $CachedProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userName = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String?> restaurantId = const Value.absent(),
                Value<String> restaurantName = const Value.absent(),
                Value<String> restaurantAddress = const Value.absent(),
                Value<String?> restaurantLogoUrl = const Value.absent(),
                Value<String?> restaurantDescription = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String?> menuId = const Value.absent(),
                Value<String?> menuUrl = const Value.absent(),
                Value<String?> menuTitle = const Value.absent(),
                Value<String?> themeId = const Value.absent(),
                Value<double> lat = const Value.absent(),
                Value<double> lng = const Value.absent(),
                Value<String?> opensAt = const Value.absent(),
                Value<String?> closesAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedProfilesCompanion(
                id: id,
                userName: userName,
                email: email,
                phone: phone,
                restaurantId: restaurantId,
                restaurantName: restaurantName,
                restaurantAddress: restaurantAddress,
                restaurantLogoUrl: restaurantLogoUrl,
                restaurantDescription: restaurantDescription,
                createdAt: createdAt,
                menuId: menuId,
                menuUrl: menuUrl,
                menuTitle: menuTitle,
                themeId: themeId,
                lat: lat,
                lng: lng,
                opensAt: opensAt,
                closesAt: closesAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userName,
                required String email,
                required String phone,
                Value<String?> restaurantId = const Value.absent(),
                required String restaurantName,
                required String restaurantAddress,
                Value<String?> restaurantLogoUrl = const Value.absent(),
                Value<String?> restaurantDescription = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String?> menuId = const Value.absent(),
                Value<String?> menuUrl = const Value.absent(),
                Value<String?> menuTitle = const Value.absent(),
                Value<String?> themeId = const Value.absent(),
                Value<double> lat = const Value.absent(),
                Value<double> lng = const Value.absent(),
                Value<String?> opensAt = const Value.absent(),
                Value<String?> closesAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedProfilesCompanion.insert(
                id: id,
                userName: userName,
                email: email,
                phone: phone,
                restaurantId: restaurantId,
                restaurantName: restaurantName,
                restaurantAddress: restaurantAddress,
                restaurantLogoUrl: restaurantLogoUrl,
                restaurantDescription: restaurantDescription,
                createdAt: createdAt,
                menuId: menuId,
                menuUrl: menuUrl,
                menuTitle: menuTitle,
                themeId: themeId,
                lat: lat,
                lng: lng,
                opensAt: opensAt,
                closesAt: closesAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedProfilesTable, CachedProfileRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedProfilesTable,
                    CachedProfileRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedProfilesTable,
      CachedProfileRow,
      $$CachedProfilesTableFilterComposer,
      $$CachedProfilesTableOrderingComposer,
      $$CachedProfilesTableAnnotationComposer,
      $$CachedProfilesTableCreateCompanionBuilder,
      $$CachedProfilesTableUpdateCompanionBuilder,
      (
        CachedProfileRow,
        BaseReferences<_$AppDatabase, $CachedProfilesTable, CachedProfileRow>,
      ),
      CachedProfileRow,
      PrefetchHooks Function()
    >;
typedef $$CachedCategoriesTableCreateCompanionBuilder =
    CachedCategoriesCompanion Function({
      required String id,
      required String menuId,
      required String name,
      Value<String?> imageUrl,
      Value<DateTime?> createdAt,
      Value<int> itemsCount,
      Value<bool> isVisible,
      Value<int> rowid,
    });
typedef $$CachedCategoriesTableUpdateCompanionBuilder =
    CachedCategoriesCompanion Function({
      Value<String> id,
      Value<String> menuId,
      Value<String> name,
      Value<String?> imageUrl,
      Value<DateTime?> createdAt,
      Value<int> itemsCount,
      Value<bool> isVisible,
      Value<int> rowid,
    });

class $$CachedCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedCategoriesTable> {
  $$CachedCategoriesTableFilterComposer({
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

  ColumnFilters<String> get menuId => $composableBuilder(
    column: $table.menuId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get itemsCount => $composableBuilder(
    column: $table.itemsCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVisible => $composableBuilder(
    column: $table.isVisible,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedCategoriesTable> {
  $$CachedCategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get menuId => $composableBuilder(
    column: $table.menuId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get itemsCount => $composableBuilder(
    column: $table.itemsCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVisible => $composableBuilder(
    column: $table.isVisible,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedCategoriesTable> {
  $$CachedCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get menuId =>
      $composableBuilder(column: $table.menuId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get itemsCount => $composableBuilder(
    column: $table.itemsCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isVisible =>
      $composableBuilder(column: $table.isVisible, builder: (column) => column);
}

class $$CachedCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedCategoriesTable,
          CachedCategoryRow,
          $$CachedCategoriesTableFilterComposer,
          $$CachedCategoriesTableOrderingComposer,
          $$CachedCategoriesTableAnnotationComposer,
          $$CachedCategoriesTableCreateCompanionBuilder,
          $$CachedCategoriesTableUpdateCompanionBuilder,
          (
            CachedCategoryRow,
            BaseReferences<
              _$AppDatabase,
              $CachedCategoriesTable,
              CachedCategoryRow
            >,
          ),
          CachedCategoryRow,
          PrefetchHooks Function()
        > {
  $$CachedCategoriesTableTableManager(
    _$AppDatabase db,
    $CachedCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedCategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> menuId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<int> itemsCount = const Value.absent(),
                Value<bool> isVisible = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedCategoriesCompanion(
                id: id,
                menuId: menuId,
                name: name,
                imageUrl: imageUrl,
                createdAt: createdAt,
                itemsCount: itemsCount,
                isVisible: isVisible,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String menuId,
                required String name,
                Value<String?> imageUrl = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<int> itemsCount = const Value.absent(),
                Value<bool> isVisible = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedCategoriesCompanion.insert(
                id: id,
                menuId: menuId,
                name: name,
                imageUrl: imageUrl,
                createdAt: createdAt,
                itemsCount: itemsCount,
                isVisible: isVisible,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedCategoriesTable, CachedCategoryRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedCategoriesTable,
                    CachedCategoryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedCategoriesTable,
      CachedCategoryRow,
      $$CachedCategoriesTableFilterComposer,
      $$CachedCategoriesTableOrderingComposer,
      $$CachedCategoriesTableAnnotationComposer,
      $$CachedCategoriesTableCreateCompanionBuilder,
      $$CachedCategoriesTableUpdateCompanionBuilder,
      (
        CachedCategoryRow,
        BaseReferences<
          _$AppDatabase,
          $CachedCategoriesTable,
          CachedCategoryRow
        >,
      ),
      CachedCategoryRow,
      PrefetchHooks Function()
    >;
typedef $$CachedItemsTableCreateCompanionBuilder =
    CachedItemsCompanion Function({
      required String id,
      required String categoryId,
      required String restaurantId,
      required String ownerId,
      required String name,
      required String description,
      required String price,
      required List<String> imageUrls,
      Value<String?> discount,
      Value<String?> discountPercent,
      Value<DateTime?> expiresAt,
      Value<DateTime?> createdAt,
      Value<int> viewsCount,
      Value<List<String>?> ingredients,
      Value<bool> isVisible,
      Value<int> rowid,
    });
typedef $$CachedItemsTableUpdateCompanionBuilder =
    CachedItemsCompanion Function({
      Value<String> id,
      Value<String> categoryId,
      Value<String> restaurantId,
      Value<String> ownerId,
      Value<String> name,
      Value<String> description,
      Value<String> price,
      Value<List<String>> imageUrls,
      Value<String?> discount,
      Value<String?> discountPercent,
      Value<DateTime?> expiresAt,
      Value<DateTime?> createdAt,
      Value<int> viewsCount,
      Value<List<String>?> ingredients,
      Value<bool> isVisible,
      Value<int> rowid,
    });

class $$CachedItemsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedItemsTable> {
  $$CachedItemsTableFilterComposer({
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

  ColumnFilters<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get restaurantId => $composableBuilder(
    column: $table.restaurantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get imageUrls => $composableBuilder(
    column: $table.imageUrls,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get discount => $composableBuilder(
    column: $table.discount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get discountPercent => $composableBuilder(
    column: $table.discountPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get viewsCount => $composableBuilder(
    column: $table.viewsCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String>
  get ingredients => $composableBuilder(
    column: $table.ingredients,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get isVisible => $composableBuilder(
    column: $table.isVisible,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedItemsTable> {
  $$CachedItemsTableOrderingComposer({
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

  ColumnOrderings<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get restaurantId => $composableBuilder(
    column: $table.restaurantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrls => $composableBuilder(
    column: $table.imageUrls,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get discount => $composableBuilder(
    column: $table.discount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get discountPercent => $composableBuilder(
    column: $table.discountPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get viewsCount => $composableBuilder(
    column: $table.viewsCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ingredients => $composableBuilder(
    column: $table.ingredients,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVisible => $composableBuilder(
    column: $table.isVisible,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedItemsTable> {
  $$CachedItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get restaurantId => $composableBuilder(
    column: $table.restaurantId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get imageUrls =>
      $composableBuilder(column: $table.imageUrls, builder: (column) => column);

  GeneratedColumn<String> get discount =>
      $composableBuilder(column: $table.discount, builder: (column) => column);

  GeneratedColumn<String> get discountPercent => $composableBuilder(
    column: $table.discountPercent,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get viewsCount => $composableBuilder(
    column: $table.viewsCount,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>?, String> get ingredients =>
      $composableBuilder(
        column: $table.ingredients,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get isVisible =>
      $composableBuilder(column: $table.isVisible, builder: (column) => column);
}

class $$CachedItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedItemsTable,
          CachedItemRow,
          $$CachedItemsTableFilterComposer,
          $$CachedItemsTableOrderingComposer,
          $$CachedItemsTableAnnotationComposer,
          $$CachedItemsTableCreateCompanionBuilder,
          $$CachedItemsTableUpdateCompanionBuilder,
          (
            CachedItemRow,
            BaseReferences<_$AppDatabase, $CachedItemsTable, CachedItemRow>,
          ),
          CachedItemRow,
          PrefetchHooks Function()
        > {
  $$CachedItemsTableTableManager(_$AppDatabase db, $CachedItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String> restaurantId = const Value.absent(),
                Value<String> ownerId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> price = const Value.absent(),
                Value<List<String>> imageUrls = const Value.absent(),
                Value<String?> discount = const Value.absent(),
                Value<String?> discountPercent = const Value.absent(),
                Value<DateTime?> expiresAt = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<int> viewsCount = const Value.absent(),
                Value<List<String>?> ingredients = const Value.absent(),
                Value<bool> isVisible = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedItemsCompanion(
                id: id,
                categoryId: categoryId,
                restaurantId: restaurantId,
                ownerId: ownerId,
                name: name,
                description: description,
                price: price,
                imageUrls: imageUrls,
                discount: discount,
                discountPercent: discountPercent,
                expiresAt: expiresAt,
                createdAt: createdAt,
                viewsCount: viewsCount,
                ingredients: ingredients,
                isVisible: isVisible,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String categoryId,
                required String restaurantId,
                required String ownerId,
                required String name,
                required String description,
                required String price,
                required List<String> imageUrls,
                Value<String?> discount = const Value.absent(),
                Value<String?> discountPercent = const Value.absent(),
                Value<DateTime?> expiresAt = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<int> viewsCount = const Value.absent(),
                Value<List<String>?> ingredients = const Value.absent(),
                Value<bool> isVisible = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedItemsCompanion.insert(
                id: id,
                categoryId: categoryId,
                restaurantId: restaurantId,
                ownerId: ownerId,
                name: name,
                description: description,
                price: price,
                imageUrls: imageUrls,
                discount: discount,
                discountPercent: discountPercent,
                expiresAt: expiresAt,
                createdAt: createdAt,
                viewsCount: viewsCount,
                ingredients: ingredients,
                isVisible: isVisible,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedItemsTable, CachedItemRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedItemsTable,
                    CachedItemRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedItemsTable,
      CachedItemRow,
      $$CachedItemsTableFilterComposer,
      $$CachedItemsTableOrderingComposer,
      $$CachedItemsTableAnnotationComposer,
      $$CachedItemsTableCreateCompanionBuilder,
      $$CachedItemsTableUpdateCompanionBuilder,
      (
        CachedItemRow,
        BaseReferences<_$AppDatabase, $CachedItemsTable, CachedItemRow>,
      ),
      CachedItemRow,
      PrefetchHooks Function()
    >;
typedef $$CachedOffersTableCreateCompanionBuilder =
    CachedOffersCompanion Function({
      Value<int> id,
      required String menuId,
      required String restaurantId,
      required String ownerId,
      required List<ItemModel> items,
      required String name,
      required String description,
      required String price,
      required String imageUrl,
      Value<bool> isVisible,
      Value<int> viewsCount,
      Value<DateTime?> startsAt,
      Value<DateTime?> endsAt,
      Value<DateTime?> createdAt,
    });
typedef $$CachedOffersTableUpdateCompanionBuilder =
    CachedOffersCompanion Function({
      Value<int> id,
      Value<String> menuId,
      Value<String> restaurantId,
      Value<String> ownerId,
      Value<List<ItemModel>> items,
      Value<String> name,
      Value<String> description,
      Value<String> price,
      Value<String> imageUrl,
      Value<bool> isVisible,
      Value<int> viewsCount,
      Value<DateTime?> startsAt,
      Value<DateTime?> endsAt,
      Value<DateTime?> createdAt,
    });

class $$CachedOffersTableFilterComposer
    extends Composer<_$AppDatabase, $CachedOffersTable> {
  $$CachedOffersTableFilterComposer({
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

  ColumnFilters<String> get menuId => $composableBuilder(
    column: $table.menuId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get restaurantId => $composableBuilder(
    column: $table.restaurantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<ItemModel>, List<ItemModel>, String>
  get items => $composableBuilder(
    column: $table.items,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVisible => $composableBuilder(
    column: $table.isVisible,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get viewsCount => $composableBuilder(
    column: $table.viewsCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startsAt => $composableBuilder(
    column: $table.startsAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedOffersTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedOffersTable> {
  $$CachedOffersTableOrderingComposer({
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

  ColumnOrderings<String> get menuId => $composableBuilder(
    column: $table.menuId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get restaurantId => $composableBuilder(
    column: $table.restaurantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get items => $composableBuilder(
    column: $table.items,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVisible => $composableBuilder(
    column: $table.isVisible,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get viewsCount => $composableBuilder(
    column: $table.viewsCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startsAt => $composableBuilder(
    column: $table.startsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedOffersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedOffersTable> {
  $$CachedOffersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get menuId =>
      $composableBuilder(column: $table.menuId, builder: (column) => column);

  GeneratedColumn<String> get restaurantId => $composableBuilder(
    column: $table.restaurantId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<ItemModel>, String> get items =>
      $composableBuilder(column: $table.items, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<bool> get isVisible =>
      $composableBuilder(column: $table.isVisible, builder: (column) => column);

  GeneratedColumn<int> get viewsCount => $composableBuilder(
    column: $table.viewsCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startsAt =>
      $composableBuilder(column: $table.startsAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endsAt =>
      $composableBuilder(column: $table.endsAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CachedOffersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedOffersTable,
          CachedOfferRow,
          $$CachedOffersTableFilterComposer,
          $$CachedOffersTableOrderingComposer,
          $$CachedOffersTableAnnotationComposer,
          $$CachedOffersTableCreateCompanionBuilder,
          $$CachedOffersTableUpdateCompanionBuilder,
          (
            CachedOfferRow,
            BaseReferences<_$AppDatabase, $CachedOffersTable, CachedOfferRow>,
          ),
          CachedOfferRow,
          PrefetchHooks Function()
        > {
  $$CachedOffersTableTableManager(_$AppDatabase db, $CachedOffersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedOffersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedOffersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedOffersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> menuId = const Value.absent(),
                Value<String> restaurantId = const Value.absent(),
                Value<String> ownerId = const Value.absent(),
                Value<List<ItemModel>> items = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> price = const Value.absent(),
                Value<String> imageUrl = const Value.absent(),
                Value<bool> isVisible = const Value.absent(),
                Value<int> viewsCount = const Value.absent(),
                Value<DateTime?> startsAt = const Value.absent(),
                Value<DateTime?> endsAt = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
              }) => CachedOffersCompanion(
                id: id,
                menuId: menuId,
                restaurantId: restaurantId,
                ownerId: ownerId,
                items: items,
                name: name,
                description: description,
                price: price,
                imageUrl: imageUrl,
                isVisible: isVisible,
                viewsCount: viewsCount,
                startsAt: startsAt,
                endsAt: endsAt,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String menuId,
                required String restaurantId,
                required String ownerId,
                required List<ItemModel> items,
                required String name,
                required String description,
                required String price,
                required String imageUrl,
                Value<bool> isVisible = const Value.absent(),
                Value<int> viewsCount = const Value.absent(),
                Value<DateTime?> startsAt = const Value.absent(),
                Value<DateTime?> endsAt = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
              }) => CachedOffersCompanion.insert(
                id: id,
                menuId: menuId,
                restaurantId: restaurantId,
                ownerId: ownerId,
                items: items,
                name: name,
                description: description,
                price: price,
                imageUrl: imageUrl,
                isVisible: isVisible,
                viewsCount: viewsCount,
                startsAt: startsAt,
                endsAt: endsAt,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedOffersTable, CachedOfferRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedOffersTable,
                    CachedOfferRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedOffersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedOffersTable,
      CachedOfferRow,
      $$CachedOffersTableFilterComposer,
      $$CachedOffersTableOrderingComposer,
      $$CachedOffersTableAnnotationComposer,
      $$CachedOffersTableCreateCompanionBuilder,
      $$CachedOffersTableUpdateCompanionBuilder,
      (
        CachedOfferRow,
        BaseReferences<_$AppDatabase, $CachedOffersTable, CachedOfferRow>,
      ),
      CachedOfferRow,
      PrefetchHooks Function()
    >;
typedef $$CachedBannersTableCreateCompanionBuilder =
    CachedBannersCompanion Function({
      required String id,
      required String menuId,
      required String imageUrl,
      Value<String?> redirectUrl,
      Value<bool> isLive,
      Value<int> interactions,
      required DateTime createdAt,
      Value<DateTime?> expiresAt,
      Value<int> rowid,
    });
typedef $$CachedBannersTableUpdateCompanionBuilder =
    CachedBannersCompanion Function({
      Value<String> id,
      Value<String> menuId,
      Value<String> imageUrl,
      Value<String?> redirectUrl,
      Value<bool> isLive,
      Value<int> interactions,
      Value<DateTime> createdAt,
      Value<DateTime?> expiresAt,
      Value<int> rowid,
    });

class $$CachedBannersTableFilterComposer
    extends Composer<_$AppDatabase, $CachedBannersTable> {
  $$CachedBannersTableFilterComposer({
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

  ColumnFilters<String> get menuId => $composableBuilder(
    column: $table.menuId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get redirectUrl => $composableBuilder(
    column: $table.redirectUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLive => $composableBuilder(
    column: $table.isLive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get interactions => $composableBuilder(
    column: $table.interactions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedBannersTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedBannersTable> {
  $$CachedBannersTableOrderingComposer({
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

  ColumnOrderings<String> get menuId => $composableBuilder(
    column: $table.menuId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get redirectUrl => $composableBuilder(
    column: $table.redirectUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLive => $composableBuilder(
    column: $table.isLive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get interactions => $composableBuilder(
    column: $table.interactions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedBannersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedBannersTable> {
  $$CachedBannersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get menuId =>
      $composableBuilder(column: $table.menuId, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<String> get redirectUrl => $composableBuilder(
    column: $table.redirectUrl,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isLive =>
      $composableBuilder(column: $table.isLive, builder: (column) => column);

  GeneratedColumn<int> get interactions => $composableBuilder(
    column: $table.interactions,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);
}

class $$CachedBannersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedBannersTable,
          CachedBannerRow,
          $$CachedBannersTableFilterComposer,
          $$CachedBannersTableOrderingComposer,
          $$CachedBannersTableAnnotationComposer,
          $$CachedBannersTableCreateCompanionBuilder,
          $$CachedBannersTableUpdateCompanionBuilder,
          (
            CachedBannerRow,
            BaseReferences<_$AppDatabase, $CachedBannersTable, CachedBannerRow>,
          ),
          CachedBannerRow,
          PrefetchHooks Function()
        > {
  $$CachedBannersTableTableManager(_$AppDatabase db, $CachedBannersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedBannersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedBannersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedBannersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> menuId = const Value.absent(),
                Value<String> imageUrl = const Value.absent(),
                Value<String?> redirectUrl = const Value.absent(),
                Value<bool> isLive = const Value.absent(),
                Value<int> interactions = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> expiresAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedBannersCompanion(
                id: id,
                menuId: menuId,
                imageUrl: imageUrl,
                redirectUrl: redirectUrl,
                isLive: isLive,
                interactions: interactions,
                createdAt: createdAt,
                expiresAt: expiresAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String menuId,
                required String imageUrl,
                Value<String?> redirectUrl = const Value.absent(),
                Value<bool> isLive = const Value.absent(),
                Value<int> interactions = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> expiresAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedBannersCompanion.insert(
                id: id,
                menuId: menuId,
                imageUrl: imageUrl,
                redirectUrl: redirectUrl,
                isLive: isLive,
                interactions: interactions,
                createdAt: createdAt,
                expiresAt: expiresAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedBannersTable, CachedBannerRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedBannersTable,
                    CachedBannerRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedBannersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedBannersTable,
      CachedBannerRow,
      $$CachedBannersTableFilterComposer,
      $$CachedBannersTableOrderingComposer,
      $$CachedBannersTableAnnotationComposer,
      $$CachedBannersTableCreateCompanionBuilder,
      $$CachedBannersTableUpdateCompanionBuilder,
      (
        CachedBannerRow,
        BaseReferences<_$AppDatabase, $CachedBannersTable, CachedBannerRow>,
      ),
      CachedBannerRow,
      PrefetchHooks Function()
    >;
typedef $$CachedCommentsTableCreateCompanionBuilder =
    CachedCommentsCompanion Function({
      required String id,
      required String restaurantId,
      required String reviewerName,
      Value<String?> userPhone,
      required int rating,
      required String comment,
      Value<DateTime?> createdAt,
      Value<int> rowid,
    });
typedef $$CachedCommentsTableUpdateCompanionBuilder =
    CachedCommentsCompanion Function({
      Value<String> id,
      Value<String> restaurantId,
      Value<String> reviewerName,
      Value<String?> userPhone,
      Value<int> rating,
      Value<String> comment,
      Value<DateTime?> createdAt,
      Value<int> rowid,
    });

class $$CachedCommentsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedCommentsTable> {
  $$CachedCommentsTableFilterComposer({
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

  ColumnFilters<String> get restaurantId => $composableBuilder(
    column: $table.restaurantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewerName => $composableBuilder(
    column: $table.reviewerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userPhone => $composableBuilder(
    column: $table.userPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get comment => $composableBuilder(
    column: $table.comment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedCommentsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedCommentsTable> {
  $$CachedCommentsTableOrderingComposer({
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

  ColumnOrderings<String> get restaurantId => $composableBuilder(
    column: $table.restaurantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewerName => $composableBuilder(
    column: $table.reviewerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userPhone => $composableBuilder(
    column: $table.userPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get comment => $composableBuilder(
    column: $table.comment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedCommentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedCommentsTable> {
  $$CachedCommentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get restaurantId => $composableBuilder(
    column: $table.restaurantId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reviewerName => $composableBuilder(
    column: $table.reviewerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userPhone =>
      $composableBuilder(column: $table.userPhone, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<String> get comment =>
      $composableBuilder(column: $table.comment, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CachedCommentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedCommentsTable,
          CachedCommentRow,
          $$CachedCommentsTableFilterComposer,
          $$CachedCommentsTableOrderingComposer,
          $$CachedCommentsTableAnnotationComposer,
          $$CachedCommentsTableCreateCompanionBuilder,
          $$CachedCommentsTableUpdateCompanionBuilder,
          (
            CachedCommentRow,
            BaseReferences<
              _$AppDatabase,
              $CachedCommentsTable,
              CachedCommentRow
            >,
          ),
          CachedCommentRow,
          PrefetchHooks Function()
        > {
  $$CachedCommentsTableTableManager(
    _$AppDatabase db,
    $CachedCommentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedCommentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedCommentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedCommentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> restaurantId = const Value.absent(),
                Value<String> reviewerName = const Value.absent(),
                Value<String?> userPhone = const Value.absent(),
                Value<int> rating = const Value.absent(),
                Value<String> comment = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedCommentsCompanion(
                id: id,
                restaurantId: restaurantId,
                reviewerName: reviewerName,
                userPhone: userPhone,
                rating: rating,
                comment: comment,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String restaurantId,
                required String reviewerName,
                Value<String?> userPhone = const Value.absent(),
                required int rating,
                required String comment,
                Value<DateTime?> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedCommentsCompanion.insert(
                id: id,
                restaurantId: restaurantId,
                reviewerName: reviewerName,
                userPhone: userPhone,
                rating: rating,
                comment: comment,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedCommentsTable, CachedCommentRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedCommentsTable,
                    CachedCommentRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedCommentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedCommentsTable,
      CachedCommentRow,
      $$CachedCommentsTableFilterComposer,
      $$CachedCommentsTableOrderingComposer,
      $$CachedCommentsTableAnnotationComposer,
      $$CachedCommentsTableCreateCompanionBuilder,
      $$CachedCommentsTableUpdateCompanionBuilder,
      (
        CachedCommentRow,
        BaseReferences<_$AppDatabase, $CachedCommentsTable, CachedCommentRow>,
      ),
      CachedCommentRow,
      PrefetchHooks Function()
    >;
typedef $$CachedEntitlementsTableCreateCompanionBuilder =
    CachedEntitlementsCompanion Function({
      required String userId,
      required String entitlementJson,
      required DateTime fetchedAt,
      Value<int> rowid,
    });
typedef $$CachedEntitlementsTableUpdateCompanionBuilder =
    CachedEntitlementsCompanion Function({
      Value<String> userId,
      Value<String> entitlementJson,
      Value<DateTime> fetchedAt,
      Value<int> rowid,
    });

class $$CachedEntitlementsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedEntitlementsTable> {
  $$CachedEntitlementsTableFilterComposer({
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

  ColumnFilters<String> get entitlementJson => $composableBuilder(
    column: $table.entitlementJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedEntitlementsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedEntitlementsTable> {
  $$CachedEntitlementsTableOrderingComposer({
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

  ColumnOrderings<String> get entitlementJson => $composableBuilder(
    column: $table.entitlementJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fetchedAt => $composableBuilder(
    column: $table.fetchedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedEntitlementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedEntitlementsTable> {
  $$CachedEntitlementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get entitlementJson => $composableBuilder(
    column: $table.entitlementJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fetchedAt =>
      $composableBuilder(column: $table.fetchedAt, builder: (column) => column);
}

class $$CachedEntitlementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedEntitlementsTable,
          CachedEntitlementRow,
          $$CachedEntitlementsTableFilterComposer,
          $$CachedEntitlementsTableOrderingComposer,
          $$CachedEntitlementsTableAnnotationComposer,
          $$CachedEntitlementsTableCreateCompanionBuilder,
          $$CachedEntitlementsTableUpdateCompanionBuilder,
          (
            CachedEntitlementRow,
            BaseReferences<
              _$AppDatabase,
              $CachedEntitlementsTable,
              CachedEntitlementRow
            >,
          ),
          CachedEntitlementRow,
          PrefetchHooks Function()
        > {
  $$CachedEntitlementsTableTableManager(
    _$AppDatabase db,
    $CachedEntitlementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedEntitlementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedEntitlementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedEntitlementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> entitlementJson = const Value.absent(),
                Value<DateTime> fetchedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedEntitlementsCompanion(
                userId: userId,
                entitlementJson: entitlementJson,
                fetchedAt: fetchedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                required String entitlementJson,
                required DateTime fetchedAt,
                Value<int> rowid = const Value.absent(),
              }) => CachedEntitlementsCompanion.insert(
                userId: userId,
                entitlementJson: entitlementJson,
                fetchedAt: fetchedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedEntitlementsTable, CachedEntitlementRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedEntitlementsTable,
                    CachedEntitlementRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedEntitlementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedEntitlementsTable,
      CachedEntitlementRow,
      $$CachedEntitlementsTableFilterComposer,
      $$CachedEntitlementsTableOrderingComposer,
      $$CachedEntitlementsTableAnnotationComposer,
      $$CachedEntitlementsTableCreateCompanionBuilder,
      $$CachedEntitlementsTableUpdateCompanionBuilder,
      (
        CachedEntitlementRow,
        BaseReferences<
          _$AppDatabase,
          $CachedEntitlementsTable,
          CachedEntitlementRow
        >,
      ),
      CachedEntitlementRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CacheMetadataTableTableManager get cacheMetadata =>
      $$CacheMetadataTableTableManager(_db, _db.cacheMetadata);
  $$CachedProfilesTableTableManager get cachedProfiles =>
      $$CachedProfilesTableTableManager(_db, _db.cachedProfiles);
  $$CachedCategoriesTableTableManager get cachedCategories =>
      $$CachedCategoriesTableTableManager(_db, _db.cachedCategories);
  $$CachedItemsTableTableManager get cachedItems =>
      $$CachedItemsTableTableManager(_db, _db.cachedItems);
  $$CachedOffersTableTableManager get cachedOffers =>
      $$CachedOffersTableTableManager(_db, _db.cachedOffers);
  $$CachedBannersTableTableManager get cachedBanners =>
      $$CachedBannersTableTableManager(_db, _db.cachedBanners);
  $$CachedCommentsTableTableManager get cachedComments =>
      $$CachedCommentsTableTableManager(_db, _db.cachedComments);
  $$CachedEntitlementsTableTableManager get cachedEntitlements =>
      $$CachedEntitlementsTableTableManager(_db, _db.cachedEntitlements);
}
