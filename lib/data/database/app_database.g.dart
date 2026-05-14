// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FavoriteCountriesTable extends FavoriteCountries
    with TableInfo<$FavoriteCountriesTable, FavoriteCountry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoriteCountriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _countryCodeMeta =
      const VerificationMeta('countryCode');
  @override
  late final GeneratedColumn<String> countryCode = GeneratedColumn<String>(
      'country_code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _countryNameMeta =
      const VerificationMeta('countryName');
  @override
  late final GeneratedColumn<String> countryName = GeneratedColumn<String>(
      'country_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _flagEmojiMeta =
      const VerificationMeta('flagEmoji');
  @override
  late final GeneratedColumn<String> flagEmoji = GeneratedColumn<String>(
      'flag_emoji', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _regionMeta = const VerificationMeta('region');
  @override
  late final GeneratedColumn<String> region = GeneratedColumn<String>(
      'region', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _subregionMeta =
      const VerificationMeta('subregion');
  @override
  late final GeneratedColumn<String> subregion = GeneratedColumn<String>(
      'subregion', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _populationMeta =
      const VerificationMeta('population');
  @override
  late final GeneratedColumn<String> population = GeneratedColumn<String>(
      'population', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _areaMeta = const VerificationMeta('area');
  @override
  late final GeneratedColumn<String> area = GeneratedColumn<String>(
      'area', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _capitalMeta =
      const VerificationMeta('capital');
  @override
  late final GeneratedColumn<String> capital = GeneratedColumn<String>(
      'capital', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _currenciesMeta =
      const VerificationMeta('currencies');
  @override
  late final GeneratedColumn<String> currencies = GeneratedColumn<String>(
      'currencies', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _languagesMeta =
      const VerificationMeta('languages');
  @override
  late final GeneratedColumn<String> languages = GeneratedColumn<String>(
      'languages', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _timezonesMeta =
      const VerificationMeta('timezones');
  @override
  late final GeneratedColumn<String> timezones = GeneratedColumn<String>(
      'timezones', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _addedAtMeta =
      const VerificationMeta('addedAt');
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
      'added_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        countryCode,
        countryName,
        flagEmoji,
        region,
        subregion,
        population,
        area,
        capital,
        currencies,
        languages,
        timezones,
        addedAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorite_countries';
  @override
  VerificationContext validateIntegrity(Insertable<FavoriteCountry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('country_code')) {
      context.handle(
          _countryCodeMeta,
          countryCode.isAcceptableOrUnknown(
              data['country_code']!, _countryCodeMeta));
    } else if (isInserting) {
      context.missing(_countryCodeMeta);
    }
    if (data.containsKey('country_name')) {
      context.handle(
          _countryNameMeta,
          countryName.isAcceptableOrUnknown(
              data['country_name']!, _countryNameMeta));
    } else if (isInserting) {
      context.missing(_countryNameMeta);
    }
    if (data.containsKey('flag_emoji')) {
      context.handle(_flagEmojiMeta,
          flagEmoji.isAcceptableOrUnknown(data['flag_emoji']!, _flagEmojiMeta));
    } else if (isInserting) {
      context.missing(_flagEmojiMeta);
    }
    if (data.containsKey('region')) {
      context.handle(_regionMeta,
          region.isAcceptableOrUnknown(data['region']!, _regionMeta));
    } else if (isInserting) {
      context.missing(_regionMeta);
    }
    if (data.containsKey('subregion')) {
      context.handle(_subregionMeta,
          subregion.isAcceptableOrUnknown(data['subregion']!, _subregionMeta));
    }
    if (data.containsKey('population')) {
      context.handle(
          _populationMeta,
          population.isAcceptableOrUnknown(
              data['population']!, _populationMeta));
    } else if (isInserting) {
      context.missing(_populationMeta);
    }
    if (data.containsKey('area')) {
      context.handle(
          _areaMeta, area.isAcceptableOrUnknown(data['area']!, _areaMeta));
    }
    if (data.containsKey('capital')) {
      context.handle(_capitalMeta,
          capital.isAcceptableOrUnknown(data['capital']!, _capitalMeta));
    }
    if (data.containsKey('currencies')) {
      context.handle(
          _currenciesMeta,
          currencies.isAcceptableOrUnknown(
              data['currencies']!, _currenciesMeta));
    } else if (isInserting) {
      context.missing(_currenciesMeta);
    }
    if (data.containsKey('languages')) {
      context.handle(_languagesMeta,
          languages.isAcceptableOrUnknown(data['languages']!, _languagesMeta));
    } else if (isInserting) {
      context.missing(_languagesMeta);
    }
    if (data.containsKey('timezones')) {
      context.handle(_timezonesMeta,
          timezones.isAcceptableOrUnknown(data['timezones']!, _timezonesMeta));
    } else if (isInserting) {
      context.missing(_timezonesMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(_addedAtMeta,
          addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta));
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {countryCode};
  @override
  FavoriteCountry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteCountry(
      countryCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}country_code'])!,
      countryName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}country_name'])!,
      flagEmoji: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}flag_emoji'])!,
      region: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}region'])!,
      subregion: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}subregion']),
      population: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}population'])!,
      area: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}area']),
      capital: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}capital']),
      currencies: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currencies'])!,
      languages: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}languages'])!,
      timezones: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}timezones'])!,
      addedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}added_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $FavoriteCountriesTable createAlias(String alias) {
    return $FavoriteCountriesTable(attachedDatabase, alias);
  }
}

class FavoriteCountry extends DataClass implements Insertable<FavoriteCountry> {
  final String countryCode;
  final String countryName;
  final String flagEmoji;
  final String region;
  final String? subregion;
  final String population;
  final String? area;
  final String? capital;
  final String currencies;
  final String languages;
  final String timezones;
  final DateTime addedAt;
  final DateTime updatedAt;
  const FavoriteCountry(
      {required this.countryCode,
      required this.countryName,
      required this.flagEmoji,
      required this.region,
      this.subregion,
      required this.population,
      this.area,
      this.capital,
      required this.currencies,
      required this.languages,
      required this.timezones,
      required this.addedAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['country_code'] = Variable<String>(countryCode);
    map['country_name'] = Variable<String>(countryName);
    map['flag_emoji'] = Variable<String>(flagEmoji);
    map['region'] = Variable<String>(region);
    if (!nullToAbsent || subregion != null) {
      map['subregion'] = Variable<String>(subregion);
    }
    map['population'] = Variable<String>(population);
    if (!nullToAbsent || area != null) {
      map['area'] = Variable<String>(area);
    }
    if (!nullToAbsent || capital != null) {
      map['capital'] = Variable<String>(capital);
    }
    map['currencies'] = Variable<String>(currencies);
    map['languages'] = Variable<String>(languages);
    map['timezones'] = Variable<String>(timezones);
    map['added_at'] = Variable<DateTime>(addedAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  FavoriteCountriesCompanion toCompanion(bool nullToAbsent) {
    return FavoriteCountriesCompanion(
      countryCode: Value(countryCode),
      countryName: Value(countryName),
      flagEmoji: Value(flagEmoji),
      region: Value(region),
      subregion: subregion == null && nullToAbsent
          ? const Value.absent()
          : Value(subregion),
      population: Value(population),
      area: area == null && nullToAbsent ? const Value.absent() : Value(area),
      capital: capital == null && nullToAbsent
          ? const Value.absent()
          : Value(capital),
      currencies: Value(currencies),
      languages: Value(languages),
      timezones: Value(timezones),
      addedAt: Value(addedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory FavoriteCountry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteCountry(
      countryCode: serializer.fromJson<String>(json['countryCode']),
      countryName: serializer.fromJson<String>(json['countryName']),
      flagEmoji: serializer.fromJson<String>(json['flagEmoji']),
      region: serializer.fromJson<String>(json['region']),
      subregion: serializer.fromJson<String?>(json['subregion']),
      population: serializer.fromJson<String>(json['population']),
      area: serializer.fromJson<String?>(json['area']),
      capital: serializer.fromJson<String?>(json['capital']),
      currencies: serializer.fromJson<String>(json['currencies']),
      languages: serializer.fromJson<String>(json['languages']),
      timezones: serializer.fromJson<String>(json['timezones']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'countryCode': serializer.toJson<String>(countryCode),
      'countryName': serializer.toJson<String>(countryName),
      'flagEmoji': serializer.toJson<String>(flagEmoji),
      'region': serializer.toJson<String>(region),
      'subregion': serializer.toJson<String?>(subregion),
      'population': serializer.toJson<String>(population),
      'area': serializer.toJson<String?>(area),
      'capital': serializer.toJson<String?>(capital),
      'currencies': serializer.toJson<String>(currencies),
      'languages': serializer.toJson<String>(languages),
      'timezones': serializer.toJson<String>(timezones),
      'addedAt': serializer.toJson<DateTime>(addedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  FavoriteCountry copyWith(
          {String? countryCode,
          String? countryName,
          String? flagEmoji,
          String? region,
          Value<String?> subregion = const Value.absent(),
          String? population,
          Value<String?> area = const Value.absent(),
          Value<String?> capital = const Value.absent(),
          String? currencies,
          String? languages,
          String? timezones,
          DateTime? addedAt,
          DateTime? updatedAt}) =>
      FavoriteCountry(
        countryCode: countryCode ?? this.countryCode,
        countryName: countryName ?? this.countryName,
        flagEmoji: flagEmoji ?? this.flagEmoji,
        region: region ?? this.region,
        subregion: subregion.present ? subregion.value : this.subregion,
        population: population ?? this.population,
        area: area.present ? area.value : this.area,
        capital: capital.present ? capital.value : this.capital,
        currencies: currencies ?? this.currencies,
        languages: languages ?? this.languages,
        timezones: timezones ?? this.timezones,
        addedAt: addedAt ?? this.addedAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  FavoriteCountry copyWithCompanion(FavoriteCountriesCompanion data) {
    return FavoriteCountry(
      countryCode:
          data.countryCode.present ? data.countryCode.value : this.countryCode,
      countryName:
          data.countryName.present ? data.countryName.value : this.countryName,
      flagEmoji: data.flagEmoji.present ? data.flagEmoji.value : this.flagEmoji,
      region: data.region.present ? data.region.value : this.region,
      subregion: data.subregion.present ? data.subregion.value : this.subregion,
      population:
          data.population.present ? data.population.value : this.population,
      area: data.area.present ? data.area.value : this.area,
      capital: data.capital.present ? data.capital.value : this.capital,
      currencies:
          data.currencies.present ? data.currencies.value : this.currencies,
      languages: data.languages.present ? data.languages.value : this.languages,
      timezones: data.timezones.present ? data.timezones.value : this.timezones,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteCountry(')
          ..write('countryCode: $countryCode, ')
          ..write('countryName: $countryName, ')
          ..write('flagEmoji: $flagEmoji, ')
          ..write('region: $region, ')
          ..write('subregion: $subregion, ')
          ..write('population: $population, ')
          ..write('area: $area, ')
          ..write('capital: $capital, ')
          ..write('currencies: $currencies, ')
          ..write('languages: $languages, ')
          ..write('timezones: $timezones, ')
          ..write('addedAt: $addedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      countryCode,
      countryName,
      flagEmoji,
      region,
      subregion,
      population,
      area,
      capital,
      currencies,
      languages,
      timezones,
      addedAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteCountry &&
          other.countryCode == this.countryCode &&
          other.countryName == this.countryName &&
          other.flagEmoji == this.flagEmoji &&
          other.region == this.region &&
          other.subregion == this.subregion &&
          other.population == this.population &&
          other.area == this.area &&
          other.capital == this.capital &&
          other.currencies == this.currencies &&
          other.languages == this.languages &&
          other.timezones == this.timezones &&
          other.addedAt == this.addedAt &&
          other.updatedAt == this.updatedAt);
}

class FavoriteCountriesCompanion extends UpdateCompanion<FavoriteCountry> {
  final Value<String> countryCode;
  final Value<String> countryName;
  final Value<String> flagEmoji;
  final Value<String> region;
  final Value<String?> subregion;
  final Value<String> population;
  final Value<String?> area;
  final Value<String?> capital;
  final Value<String> currencies;
  final Value<String> languages;
  final Value<String> timezones;
  final Value<DateTime> addedAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const FavoriteCountriesCompanion({
    this.countryCode = const Value.absent(),
    this.countryName = const Value.absent(),
    this.flagEmoji = const Value.absent(),
    this.region = const Value.absent(),
    this.subregion = const Value.absent(),
    this.population = const Value.absent(),
    this.area = const Value.absent(),
    this.capital = const Value.absent(),
    this.currencies = const Value.absent(),
    this.languages = const Value.absent(),
    this.timezones = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FavoriteCountriesCompanion.insert({
    required String countryCode,
    required String countryName,
    required String flagEmoji,
    required String region,
    this.subregion = const Value.absent(),
    required String population,
    this.area = const Value.absent(),
    this.capital = const Value.absent(),
    required String currencies,
    required String languages,
    required String timezones,
    required DateTime addedAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : countryCode = Value(countryCode),
        countryName = Value(countryName),
        flagEmoji = Value(flagEmoji),
        region = Value(region),
        population = Value(population),
        currencies = Value(currencies),
        languages = Value(languages),
        timezones = Value(timezones),
        addedAt = Value(addedAt),
        updatedAt = Value(updatedAt);
  static Insertable<FavoriteCountry> custom({
    Expression<String>? countryCode,
    Expression<String>? countryName,
    Expression<String>? flagEmoji,
    Expression<String>? region,
    Expression<String>? subregion,
    Expression<String>? population,
    Expression<String>? area,
    Expression<String>? capital,
    Expression<String>? currencies,
    Expression<String>? languages,
    Expression<String>? timezones,
    Expression<DateTime>? addedAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (countryCode != null) 'country_code': countryCode,
      if (countryName != null) 'country_name': countryName,
      if (flagEmoji != null) 'flag_emoji': flagEmoji,
      if (region != null) 'region': region,
      if (subregion != null) 'subregion': subregion,
      if (population != null) 'population': population,
      if (area != null) 'area': area,
      if (capital != null) 'capital': capital,
      if (currencies != null) 'currencies': currencies,
      if (languages != null) 'languages': languages,
      if (timezones != null) 'timezones': timezones,
      if (addedAt != null) 'added_at': addedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FavoriteCountriesCompanion copyWith(
      {Value<String>? countryCode,
      Value<String>? countryName,
      Value<String>? flagEmoji,
      Value<String>? region,
      Value<String?>? subregion,
      Value<String>? population,
      Value<String?>? area,
      Value<String?>? capital,
      Value<String>? currencies,
      Value<String>? languages,
      Value<String>? timezones,
      Value<DateTime>? addedAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return FavoriteCountriesCompanion(
      countryCode: countryCode ?? this.countryCode,
      countryName: countryName ?? this.countryName,
      flagEmoji: flagEmoji ?? this.flagEmoji,
      region: region ?? this.region,
      subregion: subregion ?? this.subregion,
      population: population ?? this.population,
      area: area ?? this.area,
      capital: capital ?? this.capital,
      currencies: currencies ?? this.currencies,
      languages: languages ?? this.languages,
      timezones: timezones ?? this.timezones,
      addedAt: addedAt ?? this.addedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (countryCode.present) {
      map['country_code'] = Variable<String>(countryCode.value);
    }
    if (countryName.present) {
      map['country_name'] = Variable<String>(countryName.value);
    }
    if (flagEmoji.present) {
      map['flag_emoji'] = Variable<String>(flagEmoji.value);
    }
    if (region.present) {
      map['region'] = Variable<String>(region.value);
    }
    if (subregion.present) {
      map['subregion'] = Variable<String>(subregion.value);
    }
    if (population.present) {
      map['population'] = Variable<String>(population.value);
    }
    if (area.present) {
      map['area'] = Variable<String>(area.value);
    }
    if (capital.present) {
      map['capital'] = Variable<String>(capital.value);
    }
    if (currencies.present) {
      map['currencies'] = Variable<String>(currencies.value);
    }
    if (languages.present) {
      map['languages'] = Variable<String>(languages.value);
    }
    if (timezones.present) {
      map['timezones'] = Variable<String>(timezones.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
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
    return (StringBuffer('FavoriteCountriesCompanion(')
          ..write('countryCode: $countryCode, ')
          ..write('countryName: $countryName, ')
          ..write('flagEmoji: $flagEmoji, ')
          ..write('region: $region, ')
          ..write('subregion: $subregion, ')
          ..write('population: $population, ')
          ..write('area: $area, ')
          ..write('capital: $capital, ')
          ..write('currencies: $currencies, ')
          ..write('languages: $languages, ')
          ..write('timezones: $timezones, ')
          ..write('addedAt: $addedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedCountriesTable extends CachedCountries
    with TableInfo<$CachedCountriesTable, CachedCountry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedCountriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _countryCodeMeta =
      const VerificationMeta('countryCode');
  @override
  late final GeneratedColumn<String> countryCode = GeneratedColumn<String>(
      'country_code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _flagEmojiMeta =
      const VerificationMeta('flagEmoji');
  @override
  late final GeneratedColumn<String> flagEmoji = GeneratedColumn<String>(
      'flag_emoji', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _regionMeta = const VerificationMeta('region');
  @override
  late final GeneratedColumn<String> region = GeneratedColumn<String>(
      'region', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _subregionMeta =
      const VerificationMeta('subregion');
  @override
  late final GeneratedColumn<String> subregion = GeneratedColumn<String>(
      'subregion', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _populationMeta =
      const VerificationMeta('population');
  @override
  late final GeneratedColumn<int> population = GeneratedColumn<int>(
      'population', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _areaMeta = const VerificationMeta('area');
  @override
  late final GeneratedColumn<double> area = GeneratedColumn<double>(
      'area', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _capitalMeta =
      const VerificationMeta('capital');
  @override
  late final GeneratedColumn<String> capital = GeneratedColumn<String>(
      'capital', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _currenciesJsonMeta =
      const VerificationMeta('currenciesJson');
  @override
  late final GeneratedColumn<String> currenciesJson = GeneratedColumn<String>(
      'currencies_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _languagesJsonMeta =
      const VerificationMeta('languagesJson');
  @override
  late final GeneratedColumn<String> languagesJson = GeneratedColumn<String>(
      'languages_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _timezonesJsonMeta =
      const VerificationMeta('timezonesJson');
  @override
  late final GeneratedColumn<String> timezonesJson = GeneratedColumn<String>(
      'timezones_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _giniJsonMeta =
      const VerificationMeta('giniJson');
  @override
  late final GeneratedColumn<String> giniJson = GeneratedColumn<String>(
      'gini_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _bordersJsonMeta =
      const VerificationMeta('bordersJson');
  @override
  late final GeneratedColumn<String> bordersJson = GeneratedColumn<String>(
      'borders_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cachedAtMeta =
      const VerificationMeta('cachedAt');
  @override
  late final GeneratedColumn<DateTime> cachedAt = GeneratedColumn<DateTime>(
      'cached_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _expiresAtMeta =
      const VerificationMeta('expiresAt');
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
      'expires_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        countryCode,
        name,
        flagEmoji,
        region,
        subregion,
        population,
        area,
        capital,
        currenciesJson,
        languagesJson,
        timezonesJson,
        giniJson,
        bordersJson,
        cachedAt,
        expiresAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_countries';
  @override
  VerificationContext validateIntegrity(Insertable<CachedCountry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('country_code')) {
      context.handle(
          _countryCodeMeta,
          countryCode.isAcceptableOrUnknown(
              data['country_code']!, _countryCodeMeta));
    } else if (isInserting) {
      context.missing(_countryCodeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('flag_emoji')) {
      context.handle(_flagEmojiMeta,
          flagEmoji.isAcceptableOrUnknown(data['flag_emoji']!, _flagEmojiMeta));
    } else if (isInserting) {
      context.missing(_flagEmojiMeta);
    }
    if (data.containsKey('region')) {
      context.handle(_regionMeta,
          region.isAcceptableOrUnknown(data['region']!, _regionMeta));
    } else if (isInserting) {
      context.missing(_regionMeta);
    }
    if (data.containsKey('subregion')) {
      context.handle(_subregionMeta,
          subregion.isAcceptableOrUnknown(data['subregion']!, _subregionMeta));
    }
    if (data.containsKey('population')) {
      context.handle(
          _populationMeta,
          population.isAcceptableOrUnknown(
              data['population']!, _populationMeta));
    } else if (isInserting) {
      context.missing(_populationMeta);
    }
    if (data.containsKey('area')) {
      context.handle(
          _areaMeta, area.isAcceptableOrUnknown(data['area']!, _areaMeta));
    }
    if (data.containsKey('capital')) {
      context.handle(_capitalMeta,
          capital.isAcceptableOrUnknown(data['capital']!, _capitalMeta));
    }
    if (data.containsKey('currencies_json')) {
      context.handle(
          _currenciesJsonMeta,
          currenciesJson.isAcceptableOrUnknown(
              data['currencies_json']!, _currenciesJsonMeta));
    }
    if (data.containsKey('languages_json')) {
      context.handle(
          _languagesJsonMeta,
          languagesJson.isAcceptableOrUnknown(
              data['languages_json']!, _languagesJsonMeta));
    }
    if (data.containsKey('timezones_json')) {
      context.handle(
          _timezonesJsonMeta,
          timezonesJson.isAcceptableOrUnknown(
              data['timezones_json']!, _timezonesJsonMeta));
    }
    if (data.containsKey('gini_json')) {
      context.handle(_giniJsonMeta,
          giniJson.isAcceptableOrUnknown(data['gini_json']!, _giniJsonMeta));
    }
    if (data.containsKey('borders_json')) {
      context.handle(
          _bordersJsonMeta,
          bordersJson.isAcceptableOrUnknown(
              data['borders_json']!, _bordersJsonMeta));
    }
    if (data.containsKey('cached_at')) {
      context.handle(_cachedAtMeta,
          cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta));
    } else if (isInserting) {
      context.missing(_cachedAtMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(_expiresAtMeta,
          expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta));
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {countryCode};
  @override
  CachedCountry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedCountry(
      countryCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}country_code'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      flagEmoji: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}flag_emoji'])!,
      region: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}region'])!,
      subregion: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}subregion']),
      population: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}population'])!,
      area: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}area']),
      capital: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}capital']),
      currenciesJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currencies_json']),
      languagesJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}languages_json']),
      timezonesJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}timezones_json']),
      giniJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}gini_json']),
      bordersJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}borders_json']),
      cachedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}cached_at'])!,
      expiresAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}expires_at'])!,
    );
  }

  @override
  $CachedCountriesTable createAlias(String alias) {
    return $CachedCountriesTable(attachedDatabase, alias);
  }
}

class CachedCountry extends DataClass implements Insertable<CachedCountry> {
  final String countryCode;
  final String name;
  final String flagEmoji;
  final String region;
  final String? subregion;
  final int population;
  final double? area;
  final String? capital;
  final String? currenciesJson;
  final String? languagesJson;
  final String? timezonesJson;
  final String? giniJson;
  final String? bordersJson;
  final DateTime cachedAt;
  final DateTime expiresAt;
  const CachedCountry(
      {required this.countryCode,
      required this.name,
      required this.flagEmoji,
      required this.region,
      this.subregion,
      required this.population,
      this.area,
      this.capital,
      this.currenciesJson,
      this.languagesJson,
      this.timezonesJson,
      this.giniJson,
      this.bordersJson,
      required this.cachedAt,
      required this.expiresAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['country_code'] = Variable<String>(countryCode);
    map['name'] = Variable<String>(name);
    map['flag_emoji'] = Variable<String>(flagEmoji);
    map['region'] = Variable<String>(region);
    if (!nullToAbsent || subregion != null) {
      map['subregion'] = Variable<String>(subregion);
    }
    map['population'] = Variable<int>(population);
    if (!nullToAbsent || area != null) {
      map['area'] = Variable<double>(area);
    }
    if (!nullToAbsent || capital != null) {
      map['capital'] = Variable<String>(capital);
    }
    if (!nullToAbsent || currenciesJson != null) {
      map['currencies_json'] = Variable<String>(currenciesJson);
    }
    if (!nullToAbsent || languagesJson != null) {
      map['languages_json'] = Variable<String>(languagesJson);
    }
    if (!nullToAbsent || timezonesJson != null) {
      map['timezones_json'] = Variable<String>(timezonesJson);
    }
    if (!nullToAbsent || giniJson != null) {
      map['gini_json'] = Variable<String>(giniJson);
    }
    if (!nullToAbsent || bordersJson != null) {
      map['borders_json'] = Variable<String>(bordersJson);
    }
    map['cached_at'] = Variable<DateTime>(cachedAt);
    map['expires_at'] = Variable<DateTime>(expiresAt);
    return map;
  }

  CachedCountriesCompanion toCompanion(bool nullToAbsent) {
    return CachedCountriesCompanion(
      countryCode: Value(countryCode),
      name: Value(name),
      flagEmoji: Value(flagEmoji),
      region: Value(region),
      subregion: subregion == null && nullToAbsent
          ? const Value.absent()
          : Value(subregion),
      population: Value(population),
      area: area == null && nullToAbsent ? const Value.absent() : Value(area),
      capital: capital == null && nullToAbsent
          ? const Value.absent()
          : Value(capital),
      currenciesJson: currenciesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(currenciesJson),
      languagesJson: languagesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(languagesJson),
      timezonesJson: timezonesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(timezonesJson),
      giniJson: giniJson == null && nullToAbsent
          ? const Value.absent()
          : Value(giniJson),
      bordersJson: bordersJson == null && nullToAbsent
          ? const Value.absent()
          : Value(bordersJson),
      cachedAt: Value(cachedAt),
      expiresAt: Value(expiresAt),
    );
  }

  factory CachedCountry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedCountry(
      countryCode: serializer.fromJson<String>(json['countryCode']),
      name: serializer.fromJson<String>(json['name']),
      flagEmoji: serializer.fromJson<String>(json['flagEmoji']),
      region: serializer.fromJson<String>(json['region']),
      subregion: serializer.fromJson<String?>(json['subregion']),
      population: serializer.fromJson<int>(json['population']),
      area: serializer.fromJson<double?>(json['area']),
      capital: serializer.fromJson<String?>(json['capital']),
      currenciesJson: serializer.fromJson<String?>(json['currenciesJson']),
      languagesJson: serializer.fromJson<String?>(json['languagesJson']),
      timezonesJson: serializer.fromJson<String?>(json['timezonesJson']),
      giniJson: serializer.fromJson<String?>(json['giniJson']),
      bordersJson: serializer.fromJson<String?>(json['bordersJson']),
      cachedAt: serializer.fromJson<DateTime>(json['cachedAt']),
      expiresAt: serializer.fromJson<DateTime>(json['expiresAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'countryCode': serializer.toJson<String>(countryCode),
      'name': serializer.toJson<String>(name),
      'flagEmoji': serializer.toJson<String>(flagEmoji),
      'region': serializer.toJson<String>(region),
      'subregion': serializer.toJson<String?>(subregion),
      'population': serializer.toJson<int>(population),
      'area': serializer.toJson<double?>(area),
      'capital': serializer.toJson<String?>(capital),
      'currenciesJson': serializer.toJson<String?>(currenciesJson),
      'languagesJson': serializer.toJson<String?>(languagesJson),
      'timezonesJson': serializer.toJson<String?>(timezonesJson),
      'giniJson': serializer.toJson<String?>(giniJson),
      'bordersJson': serializer.toJson<String?>(bordersJson),
      'cachedAt': serializer.toJson<DateTime>(cachedAt),
      'expiresAt': serializer.toJson<DateTime>(expiresAt),
    };
  }

  CachedCountry copyWith(
          {String? countryCode,
          String? name,
          String? flagEmoji,
          String? region,
          Value<String?> subregion = const Value.absent(),
          int? population,
          Value<double?> area = const Value.absent(),
          Value<String?> capital = const Value.absent(),
          Value<String?> currenciesJson = const Value.absent(),
          Value<String?> languagesJson = const Value.absent(),
          Value<String?> timezonesJson = const Value.absent(),
          Value<String?> giniJson = const Value.absent(),
          Value<String?> bordersJson = const Value.absent(),
          DateTime? cachedAt,
          DateTime? expiresAt}) =>
      CachedCountry(
        countryCode: countryCode ?? this.countryCode,
        name: name ?? this.name,
        flagEmoji: flagEmoji ?? this.flagEmoji,
        region: region ?? this.region,
        subregion: subregion.present ? subregion.value : this.subregion,
        population: population ?? this.population,
        area: area.present ? area.value : this.area,
        capital: capital.present ? capital.value : this.capital,
        currenciesJson:
            currenciesJson.present ? currenciesJson.value : this.currenciesJson,
        languagesJson:
            languagesJson.present ? languagesJson.value : this.languagesJson,
        timezonesJson:
            timezonesJson.present ? timezonesJson.value : this.timezonesJson,
        giniJson: giniJson.present ? giniJson.value : this.giniJson,
        bordersJson: bordersJson.present ? bordersJson.value : this.bordersJson,
        cachedAt: cachedAt ?? this.cachedAt,
        expiresAt: expiresAt ?? this.expiresAt,
      );
  CachedCountry copyWithCompanion(CachedCountriesCompanion data) {
    return CachedCountry(
      countryCode:
          data.countryCode.present ? data.countryCode.value : this.countryCode,
      name: data.name.present ? data.name.value : this.name,
      flagEmoji: data.flagEmoji.present ? data.flagEmoji.value : this.flagEmoji,
      region: data.region.present ? data.region.value : this.region,
      subregion: data.subregion.present ? data.subregion.value : this.subregion,
      population:
          data.population.present ? data.population.value : this.population,
      area: data.area.present ? data.area.value : this.area,
      capital: data.capital.present ? data.capital.value : this.capital,
      currenciesJson: data.currenciesJson.present
          ? data.currenciesJson.value
          : this.currenciesJson,
      languagesJson: data.languagesJson.present
          ? data.languagesJson.value
          : this.languagesJson,
      timezonesJson: data.timezonesJson.present
          ? data.timezonesJson.value
          : this.timezonesJson,
      giniJson: data.giniJson.present ? data.giniJson.value : this.giniJson,
      bordersJson:
          data.bordersJson.present ? data.bordersJson.value : this.bordersJson,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedCountry(')
          ..write('countryCode: $countryCode, ')
          ..write('name: $name, ')
          ..write('flagEmoji: $flagEmoji, ')
          ..write('region: $region, ')
          ..write('subregion: $subregion, ')
          ..write('population: $population, ')
          ..write('area: $area, ')
          ..write('capital: $capital, ')
          ..write('currenciesJson: $currenciesJson, ')
          ..write('languagesJson: $languagesJson, ')
          ..write('timezonesJson: $timezonesJson, ')
          ..write('giniJson: $giniJson, ')
          ..write('bordersJson: $bordersJson, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('expiresAt: $expiresAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      countryCode,
      name,
      flagEmoji,
      region,
      subregion,
      population,
      area,
      capital,
      currenciesJson,
      languagesJson,
      timezonesJson,
      giniJson,
      bordersJson,
      cachedAt,
      expiresAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedCountry &&
          other.countryCode == this.countryCode &&
          other.name == this.name &&
          other.flagEmoji == this.flagEmoji &&
          other.region == this.region &&
          other.subregion == this.subregion &&
          other.population == this.population &&
          other.area == this.area &&
          other.capital == this.capital &&
          other.currenciesJson == this.currenciesJson &&
          other.languagesJson == this.languagesJson &&
          other.timezonesJson == this.timezonesJson &&
          other.giniJson == this.giniJson &&
          other.bordersJson == this.bordersJson &&
          other.cachedAt == this.cachedAt &&
          other.expiresAt == this.expiresAt);
}

class CachedCountriesCompanion extends UpdateCompanion<CachedCountry> {
  final Value<String> countryCode;
  final Value<String> name;
  final Value<String> flagEmoji;
  final Value<String> region;
  final Value<String?> subregion;
  final Value<int> population;
  final Value<double?> area;
  final Value<String?> capital;
  final Value<String?> currenciesJson;
  final Value<String?> languagesJson;
  final Value<String?> timezonesJson;
  final Value<String?> giniJson;
  final Value<String?> bordersJson;
  final Value<DateTime> cachedAt;
  final Value<DateTime> expiresAt;
  final Value<int> rowid;
  const CachedCountriesCompanion({
    this.countryCode = const Value.absent(),
    this.name = const Value.absent(),
    this.flagEmoji = const Value.absent(),
    this.region = const Value.absent(),
    this.subregion = const Value.absent(),
    this.population = const Value.absent(),
    this.area = const Value.absent(),
    this.capital = const Value.absent(),
    this.currenciesJson = const Value.absent(),
    this.languagesJson = const Value.absent(),
    this.timezonesJson = const Value.absent(),
    this.giniJson = const Value.absent(),
    this.bordersJson = const Value.absent(),
    this.cachedAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedCountriesCompanion.insert({
    required String countryCode,
    required String name,
    required String flagEmoji,
    required String region,
    this.subregion = const Value.absent(),
    required int population,
    this.area = const Value.absent(),
    this.capital = const Value.absent(),
    this.currenciesJson = const Value.absent(),
    this.languagesJson = const Value.absent(),
    this.timezonesJson = const Value.absent(),
    this.giniJson = const Value.absent(),
    this.bordersJson = const Value.absent(),
    required DateTime cachedAt,
    required DateTime expiresAt,
    this.rowid = const Value.absent(),
  })  : countryCode = Value(countryCode),
        name = Value(name),
        flagEmoji = Value(flagEmoji),
        region = Value(region),
        population = Value(population),
        cachedAt = Value(cachedAt),
        expiresAt = Value(expiresAt);
  static Insertable<CachedCountry> custom({
    Expression<String>? countryCode,
    Expression<String>? name,
    Expression<String>? flagEmoji,
    Expression<String>? region,
    Expression<String>? subregion,
    Expression<int>? population,
    Expression<double>? area,
    Expression<String>? capital,
    Expression<String>? currenciesJson,
    Expression<String>? languagesJson,
    Expression<String>? timezonesJson,
    Expression<String>? giniJson,
    Expression<String>? bordersJson,
    Expression<DateTime>? cachedAt,
    Expression<DateTime>? expiresAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (countryCode != null) 'country_code': countryCode,
      if (name != null) 'name': name,
      if (flagEmoji != null) 'flag_emoji': flagEmoji,
      if (region != null) 'region': region,
      if (subregion != null) 'subregion': subregion,
      if (population != null) 'population': population,
      if (area != null) 'area': area,
      if (capital != null) 'capital': capital,
      if (currenciesJson != null) 'currencies_json': currenciesJson,
      if (languagesJson != null) 'languages_json': languagesJson,
      if (timezonesJson != null) 'timezones_json': timezonesJson,
      if (giniJson != null) 'gini_json': giniJson,
      if (bordersJson != null) 'borders_json': bordersJson,
      if (cachedAt != null) 'cached_at': cachedAt,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedCountriesCompanion copyWith(
      {Value<String>? countryCode,
      Value<String>? name,
      Value<String>? flagEmoji,
      Value<String>? region,
      Value<String?>? subregion,
      Value<int>? population,
      Value<double?>? area,
      Value<String?>? capital,
      Value<String?>? currenciesJson,
      Value<String?>? languagesJson,
      Value<String?>? timezonesJson,
      Value<String?>? giniJson,
      Value<String?>? bordersJson,
      Value<DateTime>? cachedAt,
      Value<DateTime>? expiresAt,
      Value<int>? rowid}) {
    return CachedCountriesCompanion(
      countryCode: countryCode ?? this.countryCode,
      name: name ?? this.name,
      flagEmoji: flagEmoji ?? this.flagEmoji,
      region: region ?? this.region,
      subregion: subregion ?? this.subregion,
      population: population ?? this.population,
      area: area ?? this.area,
      capital: capital ?? this.capital,
      currenciesJson: currenciesJson ?? this.currenciesJson,
      languagesJson: languagesJson ?? this.languagesJson,
      timezonesJson: timezonesJson ?? this.timezonesJson,
      giniJson: giniJson ?? this.giniJson,
      bordersJson: bordersJson ?? this.bordersJson,
      cachedAt: cachedAt ?? this.cachedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (countryCode.present) {
      map['country_code'] = Variable<String>(countryCode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (flagEmoji.present) {
      map['flag_emoji'] = Variable<String>(flagEmoji.value);
    }
    if (region.present) {
      map['region'] = Variable<String>(region.value);
    }
    if (subregion.present) {
      map['subregion'] = Variable<String>(subregion.value);
    }
    if (population.present) {
      map['population'] = Variable<int>(population.value);
    }
    if (area.present) {
      map['area'] = Variable<double>(area.value);
    }
    if (capital.present) {
      map['capital'] = Variable<String>(capital.value);
    }
    if (currenciesJson.present) {
      map['currencies_json'] = Variable<String>(currenciesJson.value);
    }
    if (languagesJson.present) {
      map['languages_json'] = Variable<String>(languagesJson.value);
    }
    if (timezonesJson.present) {
      map['timezones_json'] = Variable<String>(timezonesJson.value);
    }
    if (giniJson.present) {
      map['gini_json'] = Variable<String>(giniJson.value);
    }
    if (bordersJson.present) {
      map['borders_json'] = Variable<String>(bordersJson.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<DateTime>(cachedAt.value);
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
    return (StringBuffer('CachedCountriesCompanion(')
          ..write('countryCode: $countryCode, ')
          ..write('name: $name, ')
          ..write('flagEmoji: $flagEmoji, ')
          ..write('region: $region, ')
          ..write('subregion: $subregion, ')
          ..write('population: $population, ')
          ..write('area: $area, ')
          ..write('capital: $capital, ')
          ..write('currenciesJson: $currenciesJson, ')
          ..write('languagesJson: $languagesJson, ')
          ..write('timezonesJson: $timezonesJson, ')
          ..write('giniJson: $giniJson, ')
          ..write('bordersJson: $bordersJson, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedPhotosTable extends CachedPhotos
    with TableInfo<$CachedPhotosTable, CachedPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedPhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _photoIdMeta =
      const VerificationMeta('photoId');
  @override
  late final GeneratedColumn<String> photoId = GeneratedColumn<String>(
      'photo_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _countryQueryMeta =
      const VerificationMeta('countryQuery');
  @override
  late final GeneratedColumn<String> countryQuery = GeneratedColumn<String>(
      'country_query', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _photoUrlMeta =
      const VerificationMeta('photoUrl');
  @override
  late final GeneratedColumn<String> photoUrl = GeneratedColumn<String>(
      'photo_url', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _thumbnailUrlMeta =
      const VerificationMeta('thumbnailUrl');
  @override
  late final GeneratedColumn<String> thumbnailUrl = GeneratedColumn<String>(
      'thumbnail_url', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _photographerNameMeta =
      const VerificationMeta('photographerName');
  @override
  late final GeneratedColumn<String> photographerName = GeneratedColumn<String>(
      'photographer_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _photographerUrlMeta =
      const VerificationMeta('photographerUrl');
  @override
  late final GeneratedColumn<String> photographerUrl = GeneratedColumn<String>(
      'photographer_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _widthMeta = const VerificationMeta('width');
  @override
  late final GeneratedColumn<int> width = GeneratedColumn<int>(
      'width', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<int> height = GeneratedColumn<int>(
      'height', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _cachedAtMeta =
      const VerificationMeta('cachedAt');
  @override
  late final GeneratedColumn<DateTime> cachedAt = GeneratedColumn<DateTime>(
      'cached_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _expiresAtMeta =
      const VerificationMeta('expiresAt');
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
      'expires_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        photoId,
        countryQuery,
        photoUrl,
        thumbnailUrl,
        photographerName,
        photographerUrl,
        width,
        height,
        cachedAt,
        expiresAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_photos';
  @override
  VerificationContext validateIntegrity(Insertable<CachedPhoto> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('photo_id')) {
      context.handle(_photoIdMeta,
          photoId.isAcceptableOrUnknown(data['photo_id']!, _photoIdMeta));
    } else if (isInserting) {
      context.missing(_photoIdMeta);
    }
    if (data.containsKey('country_query')) {
      context.handle(
          _countryQueryMeta,
          countryQuery.isAcceptableOrUnknown(
              data['country_query']!, _countryQueryMeta));
    } else if (isInserting) {
      context.missing(_countryQueryMeta);
    }
    if (data.containsKey('photo_url')) {
      context.handle(_photoUrlMeta,
          photoUrl.isAcceptableOrUnknown(data['photo_url']!, _photoUrlMeta));
    } else if (isInserting) {
      context.missing(_photoUrlMeta);
    }
    if (data.containsKey('thumbnail_url')) {
      context.handle(
          _thumbnailUrlMeta,
          thumbnailUrl.isAcceptableOrUnknown(
              data['thumbnail_url']!, _thumbnailUrlMeta));
    } else if (isInserting) {
      context.missing(_thumbnailUrlMeta);
    }
    if (data.containsKey('photographer_name')) {
      context.handle(
          _photographerNameMeta,
          photographerName.isAcceptableOrUnknown(
              data['photographer_name']!, _photographerNameMeta));
    } else if (isInserting) {
      context.missing(_photographerNameMeta);
    }
    if (data.containsKey('photographer_url')) {
      context.handle(
          _photographerUrlMeta,
          photographerUrl.isAcceptableOrUnknown(
              data['photographer_url']!, _photographerUrlMeta));
    }
    if (data.containsKey('width')) {
      context.handle(
          _widthMeta, width.isAcceptableOrUnknown(data['width']!, _widthMeta));
    } else if (isInserting) {
      context.missing(_widthMeta);
    }
    if (data.containsKey('height')) {
      context.handle(_heightMeta,
          height.isAcceptableOrUnknown(data['height']!, _heightMeta));
    } else if (isInserting) {
      context.missing(_heightMeta);
    }
    if (data.containsKey('cached_at')) {
      context.handle(_cachedAtMeta,
          cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta));
    } else if (isInserting) {
      context.missing(_cachedAtMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(_expiresAtMeta,
          expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta));
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {photoId};
  @override
  CachedPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedPhoto(
      photoId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}photo_id'])!,
      countryQuery: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}country_query'])!,
      photoUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}photo_url'])!,
      thumbnailUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}thumbnail_url'])!,
      photographerName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}photographer_name'])!,
      photographerUrl: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}photographer_url']),
      width: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}width'])!,
      height: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}height'])!,
      cachedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}cached_at'])!,
      expiresAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}expires_at'])!,
    );
  }

  @override
  $CachedPhotosTable createAlias(String alias) {
    return $CachedPhotosTable(attachedDatabase, alias);
  }
}

class CachedPhoto extends DataClass implements Insertable<CachedPhoto> {
  final String photoId;
  final String countryQuery;
  final String photoUrl;
  final String thumbnailUrl;
  final String photographerName;
  final String? photographerUrl;
  final int width;
  final int height;
  final DateTime cachedAt;
  final DateTime expiresAt;
  const CachedPhoto(
      {required this.photoId,
      required this.countryQuery,
      required this.photoUrl,
      required this.thumbnailUrl,
      required this.photographerName,
      this.photographerUrl,
      required this.width,
      required this.height,
      required this.cachedAt,
      required this.expiresAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['photo_id'] = Variable<String>(photoId);
    map['country_query'] = Variable<String>(countryQuery);
    map['photo_url'] = Variable<String>(photoUrl);
    map['thumbnail_url'] = Variable<String>(thumbnailUrl);
    map['photographer_name'] = Variable<String>(photographerName);
    if (!nullToAbsent || photographerUrl != null) {
      map['photographer_url'] = Variable<String>(photographerUrl);
    }
    map['width'] = Variable<int>(width);
    map['height'] = Variable<int>(height);
    map['cached_at'] = Variable<DateTime>(cachedAt);
    map['expires_at'] = Variable<DateTime>(expiresAt);
    return map;
  }

  CachedPhotosCompanion toCompanion(bool nullToAbsent) {
    return CachedPhotosCompanion(
      photoId: Value(photoId),
      countryQuery: Value(countryQuery),
      photoUrl: Value(photoUrl),
      thumbnailUrl: Value(thumbnailUrl),
      photographerName: Value(photographerName),
      photographerUrl: photographerUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(photographerUrl),
      width: Value(width),
      height: Value(height),
      cachedAt: Value(cachedAt),
      expiresAt: Value(expiresAt),
    );
  }

  factory CachedPhoto.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedPhoto(
      photoId: serializer.fromJson<String>(json['photoId']),
      countryQuery: serializer.fromJson<String>(json['countryQuery']),
      photoUrl: serializer.fromJson<String>(json['photoUrl']),
      thumbnailUrl: serializer.fromJson<String>(json['thumbnailUrl']),
      photographerName: serializer.fromJson<String>(json['photographerName']),
      photographerUrl: serializer.fromJson<String?>(json['photographerUrl']),
      width: serializer.fromJson<int>(json['width']),
      height: serializer.fromJson<int>(json['height']),
      cachedAt: serializer.fromJson<DateTime>(json['cachedAt']),
      expiresAt: serializer.fromJson<DateTime>(json['expiresAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'photoId': serializer.toJson<String>(photoId),
      'countryQuery': serializer.toJson<String>(countryQuery),
      'photoUrl': serializer.toJson<String>(photoUrl),
      'thumbnailUrl': serializer.toJson<String>(thumbnailUrl),
      'photographerName': serializer.toJson<String>(photographerName),
      'photographerUrl': serializer.toJson<String?>(photographerUrl),
      'width': serializer.toJson<int>(width),
      'height': serializer.toJson<int>(height),
      'cachedAt': serializer.toJson<DateTime>(cachedAt),
      'expiresAt': serializer.toJson<DateTime>(expiresAt),
    };
  }

  CachedPhoto copyWith(
          {String? photoId,
          String? countryQuery,
          String? photoUrl,
          String? thumbnailUrl,
          String? photographerName,
          Value<String?> photographerUrl = const Value.absent(),
          int? width,
          int? height,
          DateTime? cachedAt,
          DateTime? expiresAt}) =>
      CachedPhoto(
        photoId: photoId ?? this.photoId,
        countryQuery: countryQuery ?? this.countryQuery,
        photoUrl: photoUrl ?? this.photoUrl,
        thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
        photographerName: photographerName ?? this.photographerName,
        photographerUrl: photographerUrl.present
            ? photographerUrl.value
            : this.photographerUrl,
        width: width ?? this.width,
        height: height ?? this.height,
        cachedAt: cachedAt ?? this.cachedAt,
        expiresAt: expiresAt ?? this.expiresAt,
      );
  CachedPhoto copyWithCompanion(CachedPhotosCompanion data) {
    return CachedPhoto(
      photoId: data.photoId.present ? data.photoId.value : this.photoId,
      countryQuery: data.countryQuery.present
          ? data.countryQuery.value
          : this.countryQuery,
      photoUrl: data.photoUrl.present ? data.photoUrl.value : this.photoUrl,
      thumbnailUrl: data.thumbnailUrl.present
          ? data.thumbnailUrl.value
          : this.thumbnailUrl,
      photographerName: data.photographerName.present
          ? data.photographerName.value
          : this.photographerName,
      photographerUrl: data.photographerUrl.present
          ? data.photographerUrl.value
          : this.photographerUrl,
      width: data.width.present ? data.width.value : this.width,
      height: data.height.present ? data.height.value : this.height,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedPhoto(')
          ..write('photoId: $photoId, ')
          ..write('countryQuery: $countryQuery, ')
          ..write('photoUrl: $photoUrl, ')
          ..write('thumbnailUrl: $thumbnailUrl, ')
          ..write('photographerName: $photographerName, ')
          ..write('photographerUrl: $photographerUrl, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('expiresAt: $expiresAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(photoId, countryQuery, photoUrl, thumbnailUrl,
      photographerName, photographerUrl, width, height, cachedAt, expiresAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedPhoto &&
          other.photoId == this.photoId &&
          other.countryQuery == this.countryQuery &&
          other.photoUrl == this.photoUrl &&
          other.thumbnailUrl == this.thumbnailUrl &&
          other.photographerName == this.photographerName &&
          other.photographerUrl == this.photographerUrl &&
          other.width == this.width &&
          other.height == this.height &&
          other.cachedAt == this.cachedAt &&
          other.expiresAt == this.expiresAt);
}

class CachedPhotosCompanion extends UpdateCompanion<CachedPhoto> {
  final Value<String> photoId;
  final Value<String> countryQuery;
  final Value<String> photoUrl;
  final Value<String> thumbnailUrl;
  final Value<String> photographerName;
  final Value<String?> photographerUrl;
  final Value<int> width;
  final Value<int> height;
  final Value<DateTime> cachedAt;
  final Value<DateTime> expiresAt;
  final Value<int> rowid;
  const CachedPhotosCompanion({
    this.photoId = const Value.absent(),
    this.countryQuery = const Value.absent(),
    this.photoUrl = const Value.absent(),
    this.thumbnailUrl = const Value.absent(),
    this.photographerName = const Value.absent(),
    this.photographerUrl = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.cachedAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedPhotosCompanion.insert({
    required String photoId,
    required String countryQuery,
    required String photoUrl,
    required String thumbnailUrl,
    required String photographerName,
    this.photographerUrl = const Value.absent(),
    required int width,
    required int height,
    required DateTime cachedAt,
    required DateTime expiresAt,
    this.rowid = const Value.absent(),
  })  : photoId = Value(photoId),
        countryQuery = Value(countryQuery),
        photoUrl = Value(photoUrl),
        thumbnailUrl = Value(thumbnailUrl),
        photographerName = Value(photographerName),
        width = Value(width),
        height = Value(height),
        cachedAt = Value(cachedAt),
        expiresAt = Value(expiresAt);
  static Insertable<CachedPhoto> custom({
    Expression<String>? photoId,
    Expression<String>? countryQuery,
    Expression<String>? photoUrl,
    Expression<String>? thumbnailUrl,
    Expression<String>? photographerName,
    Expression<String>? photographerUrl,
    Expression<int>? width,
    Expression<int>? height,
    Expression<DateTime>? cachedAt,
    Expression<DateTime>? expiresAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (photoId != null) 'photo_id': photoId,
      if (countryQuery != null) 'country_query': countryQuery,
      if (photoUrl != null) 'photo_url': photoUrl,
      if (thumbnailUrl != null) 'thumbnail_url': thumbnailUrl,
      if (photographerName != null) 'photographer_name': photographerName,
      if (photographerUrl != null) 'photographer_url': photographerUrl,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (cachedAt != null) 'cached_at': cachedAt,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedPhotosCompanion copyWith(
      {Value<String>? photoId,
      Value<String>? countryQuery,
      Value<String>? photoUrl,
      Value<String>? thumbnailUrl,
      Value<String>? photographerName,
      Value<String?>? photographerUrl,
      Value<int>? width,
      Value<int>? height,
      Value<DateTime>? cachedAt,
      Value<DateTime>? expiresAt,
      Value<int>? rowid}) {
    return CachedPhotosCompanion(
      photoId: photoId ?? this.photoId,
      countryQuery: countryQuery ?? this.countryQuery,
      photoUrl: photoUrl ?? this.photoUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      photographerName: photographerName ?? this.photographerName,
      photographerUrl: photographerUrl ?? this.photographerUrl,
      width: width ?? this.width,
      height: height ?? this.height,
      cachedAt: cachedAt ?? this.cachedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (photoId.present) {
      map['photo_id'] = Variable<String>(photoId.value);
    }
    if (countryQuery.present) {
      map['country_query'] = Variable<String>(countryQuery.value);
    }
    if (photoUrl.present) {
      map['photo_url'] = Variable<String>(photoUrl.value);
    }
    if (thumbnailUrl.present) {
      map['thumbnail_url'] = Variable<String>(thumbnailUrl.value);
    }
    if (photographerName.present) {
      map['photographer_name'] = Variable<String>(photographerName.value);
    }
    if (photographerUrl.present) {
      map['photographer_url'] = Variable<String>(photographerUrl.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<DateTime>(cachedAt.value);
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
    return (StringBuffer('CachedPhotosCompanion(')
          ..write('photoId: $photoId, ')
          ..write('countryQuery: $countryQuery, ')
          ..write('photoUrl: $photoUrl, ')
          ..write('thumbnailUrl: $thumbnailUrl, ')
          ..write('photographerName: $photographerName, ')
          ..write('photographerUrl: $photographerUrl, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedNewsArticlesTable extends CachedNewsArticles
    with TableInfo<$CachedNewsArticlesTable, CachedNews> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedNewsArticlesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _articleIdMeta =
      const VerificationMeta('articleId');
  @override
  late final GeneratedColumn<String> articleId = GeneratedColumn<String>(
      'article_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _contentMeta =
      const VerificationMeta('content');
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
      'content', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _imageUrlMeta =
      const VerificationMeta('imageUrl');
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
      'image_url', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _sourceUrlMeta =
      const VerificationMeta('sourceUrl');
  @override
  late final GeneratedColumn<String> sourceUrl = GeneratedColumn<String>(
      'source_url', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sourceNameMeta =
      const VerificationMeta('sourceName');
  @override
  late final GeneratedColumn<String> sourceName = GeneratedColumn<String>(
      'source_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
      'author', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _publishedAtMeta =
      const VerificationMeta('publishedAt');
  @override
  late final GeneratedColumn<DateTime> publishedAt = GeneratedColumn<DateTime>(
      'published_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _countryCodeMeta =
      const VerificationMeta('countryCode');
  @override
  late final GeneratedColumn<String> countryCode = GeneratedColumn<String>(
      'country_code', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _searchQueryMeta =
      const VerificationMeta('searchQuery');
  @override
  late final GeneratedColumn<String> searchQuery = GeneratedColumn<String>(
      'search_query', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _cachedAtMeta =
      const VerificationMeta('cachedAt');
  @override
  late final GeneratedColumn<DateTime> cachedAt = GeneratedColumn<DateTime>(
      'cached_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _expiresAtMeta =
      const VerificationMeta('expiresAt');
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
      'expires_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        articleId,
        title,
        description,
        content,
        imageUrl,
        sourceUrl,
        sourceName,
        author,
        publishedAt,
        countryCode,
        searchQuery,
        cachedAt,
        expiresAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_news_articles';
  @override
  VerificationContext validateIntegrity(Insertable<CachedNews> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('article_id')) {
      context.handle(_articleIdMeta,
          articleId.isAcceptableOrUnknown(data['article_id']!, _articleIdMeta));
    } else if (isInserting) {
      context.missing(_articleIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content']!, _contentMeta));
    }
    if (data.containsKey('image_url')) {
      context.handle(_imageUrlMeta,
          imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta));
    }
    if (data.containsKey('source_url')) {
      context.handle(_sourceUrlMeta,
          sourceUrl.isAcceptableOrUnknown(data['source_url']!, _sourceUrlMeta));
    } else if (isInserting) {
      context.missing(_sourceUrlMeta);
    }
    if (data.containsKey('source_name')) {
      context.handle(
          _sourceNameMeta,
          sourceName.isAcceptableOrUnknown(
              data['source_name']!, _sourceNameMeta));
    } else if (isInserting) {
      context.missing(_sourceNameMeta);
    }
    if (data.containsKey('author')) {
      context.handle(_authorMeta,
          author.isAcceptableOrUnknown(data['author']!, _authorMeta));
    }
    if (data.containsKey('published_at')) {
      context.handle(
          _publishedAtMeta,
          publishedAt.isAcceptableOrUnknown(
              data['published_at']!, _publishedAtMeta));
    } else if (isInserting) {
      context.missing(_publishedAtMeta);
    }
    if (data.containsKey('country_code')) {
      context.handle(
          _countryCodeMeta,
          countryCode.isAcceptableOrUnknown(
              data['country_code']!, _countryCodeMeta));
    }
    if (data.containsKey('search_query')) {
      context.handle(
          _searchQueryMeta,
          searchQuery.isAcceptableOrUnknown(
              data['search_query']!, _searchQueryMeta));
    }
    if (data.containsKey('cached_at')) {
      context.handle(_cachedAtMeta,
          cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta));
    } else if (isInserting) {
      context.missing(_cachedAtMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(_expiresAtMeta,
          expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta));
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {articleId};
  @override
  CachedNews map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedNews(
      articleId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}article_id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      content: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content'])!,
      imageUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image_url'])!,
      sourceUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_url'])!,
      sourceName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_name'])!,
      author: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}author'])!,
      publishedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}published_at'])!,
      countryCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}country_code'])!,
      searchQuery: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}search_query'])!,
      cachedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}cached_at'])!,
      expiresAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}expires_at'])!,
    );
  }

  @override
  $CachedNewsArticlesTable createAlias(String alias) {
    return $CachedNewsArticlesTable(attachedDatabase, alias);
  }
}

class CachedNews extends DataClass implements Insertable<CachedNews> {
  final String articleId;
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final String sourceUrl;
  final String sourceName;
  final String author;
  final DateTime publishedAt;
  final String countryCode;
  final String searchQuery;
  final DateTime cachedAt;
  final DateTime expiresAt;
  const CachedNews(
      {required this.articleId,
      required this.title,
      required this.description,
      required this.content,
      required this.imageUrl,
      required this.sourceUrl,
      required this.sourceName,
      required this.author,
      required this.publishedAt,
      required this.countryCode,
      required this.searchQuery,
      required this.cachedAt,
      required this.expiresAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['article_id'] = Variable<String>(articleId);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['content'] = Variable<String>(content);
    map['image_url'] = Variable<String>(imageUrl);
    map['source_url'] = Variable<String>(sourceUrl);
    map['source_name'] = Variable<String>(sourceName);
    map['author'] = Variable<String>(author);
    map['published_at'] = Variable<DateTime>(publishedAt);
    map['country_code'] = Variable<String>(countryCode);
    map['search_query'] = Variable<String>(searchQuery);
    map['cached_at'] = Variable<DateTime>(cachedAt);
    map['expires_at'] = Variable<DateTime>(expiresAt);
    return map;
  }

  CachedNewsArticlesCompanion toCompanion(bool nullToAbsent) {
    return CachedNewsArticlesCompanion(
      articleId: Value(articleId),
      title: Value(title),
      description: Value(description),
      content: Value(content),
      imageUrl: Value(imageUrl),
      sourceUrl: Value(sourceUrl),
      sourceName: Value(sourceName),
      author: Value(author),
      publishedAt: Value(publishedAt),
      countryCode: Value(countryCode),
      searchQuery: Value(searchQuery),
      cachedAt: Value(cachedAt),
      expiresAt: Value(expiresAt),
    );
  }

  factory CachedNews.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedNews(
      articleId: serializer.fromJson<String>(json['articleId']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      content: serializer.fromJson<String>(json['content']),
      imageUrl: serializer.fromJson<String>(json['imageUrl']),
      sourceUrl: serializer.fromJson<String>(json['sourceUrl']),
      sourceName: serializer.fromJson<String>(json['sourceName']),
      author: serializer.fromJson<String>(json['author']),
      publishedAt: serializer.fromJson<DateTime>(json['publishedAt']),
      countryCode: serializer.fromJson<String>(json['countryCode']),
      searchQuery: serializer.fromJson<String>(json['searchQuery']),
      cachedAt: serializer.fromJson<DateTime>(json['cachedAt']),
      expiresAt: serializer.fromJson<DateTime>(json['expiresAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'articleId': serializer.toJson<String>(articleId),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'content': serializer.toJson<String>(content),
      'imageUrl': serializer.toJson<String>(imageUrl),
      'sourceUrl': serializer.toJson<String>(sourceUrl),
      'sourceName': serializer.toJson<String>(sourceName),
      'author': serializer.toJson<String>(author),
      'publishedAt': serializer.toJson<DateTime>(publishedAt),
      'countryCode': serializer.toJson<String>(countryCode),
      'searchQuery': serializer.toJson<String>(searchQuery),
      'cachedAt': serializer.toJson<DateTime>(cachedAt),
      'expiresAt': serializer.toJson<DateTime>(expiresAt),
    };
  }

  CachedNews copyWith(
          {String? articleId,
          String? title,
          String? description,
          String? content,
          String? imageUrl,
          String? sourceUrl,
          String? sourceName,
          String? author,
          DateTime? publishedAt,
          String? countryCode,
          String? searchQuery,
          DateTime? cachedAt,
          DateTime? expiresAt}) =>
      CachedNews(
        articleId: articleId ?? this.articleId,
        title: title ?? this.title,
        description: description ?? this.description,
        content: content ?? this.content,
        imageUrl: imageUrl ?? this.imageUrl,
        sourceUrl: sourceUrl ?? this.sourceUrl,
        sourceName: sourceName ?? this.sourceName,
        author: author ?? this.author,
        publishedAt: publishedAt ?? this.publishedAt,
        countryCode: countryCode ?? this.countryCode,
        searchQuery: searchQuery ?? this.searchQuery,
        cachedAt: cachedAt ?? this.cachedAt,
        expiresAt: expiresAt ?? this.expiresAt,
      );
  CachedNews copyWithCompanion(CachedNewsArticlesCompanion data) {
    return CachedNews(
      articleId: data.articleId.present ? data.articleId.value : this.articleId,
      title: data.title.present ? data.title.value : this.title,
      description:
          data.description.present ? data.description.value : this.description,
      content: data.content.present ? data.content.value : this.content,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
      sourceName:
          data.sourceName.present ? data.sourceName.value : this.sourceName,
      author: data.author.present ? data.author.value : this.author,
      publishedAt:
          data.publishedAt.present ? data.publishedAt.value : this.publishedAt,
      countryCode:
          data.countryCode.present ? data.countryCode.value : this.countryCode,
      searchQuery:
          data.searchQuery.present ? data.searchQuery.value : this.searchQuery,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedNews(')
          ..write('articleId: $articleId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('content: $content, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('sourceName: $sourceName, ')
          ..write('author: $author, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('countryCode: $countryCode, ')
          ..write('searchQuery: $searchQuery, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('expiresAt: $expiresAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      articleId,
      title,
      description,
      content,
      imageUrl,
      sourceUrl,
      sourceName,
      author,
      publishedAt,
      countryCode,
      searchQuery,
      cachedAt,
      expiresAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedNews &&
          other.articleId == this.articleId &&
          other.title == this.title &&
          other.description == this.description &&
          other.content == this.content &&
          other.imageUrl == this.imageUrl &&
          other.sourceUrl == this.sourceUrl &&
          other.sourceName == this.sourceName &&
          other.author == this.author &&
          other.publishedAt == this.publishedAt &&
          other.countryCode == this.countryCode &&
          other.searchQuery == this.searchQuery &&
          other.cachedAt == this.cachedAt &&
          other.expiresAt == this.expiresAt);
}

class CachedNewsArticlesCompanion extends UpdateCompanion<CachedNews> {
  final Value<String> articleId;
  final Value<String> title;
  final Value<String> description;
  final Value<String> content;
  final Value<String> imageUrl;
  final Value<String> sourceUrl;
  final Value<String> sourceName;
  final Value<String> author;
  final Value<DateTime> publishedAt;
  final Value<String> countryCode;
  final Value<String> searchQuery;
  final Value<DateTime> cachedAt;
  final Value<DateTime> expiresAt;
  final Value<int> rowid;
  const CachedNewsArticlesCompanion({
    this.articleId = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.content = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.sourceName = const Value.absent(),
    this.author = const Value.absent(),
    this.publishedAt = const Value.absent(),
    this.countryCode = const Value.absent(),
    this.searchQuery = const Value.absent(),
    this.cachedAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedNewsArticlesCompanion.insert({
    required String articleId,
    required String title,
    this.description = const Value.absent(),
    this.content = const Value.absent(),
    this.imageUrl = const Value.absent(),
    required String sourceUrl,
    required String sourceName,
    this.author = const Value.absent(),
    required DateTime publishedAt,
    this.countryCode = const Value.absent(),
    this.searchQuery = const Value.absent(),
    required DateTime cachedAt,
    required DateTime expiresAt,
    this.rowid = const Value.absent(),
  })  : articleId = Value(articleId),
        title = Value(title),
        sourceUrl = Value(sourceUrl),
        sourceName = Value(sourceName),
        publishedAt = Value(publishedAt),
        cachedAt = Value(cachedAt),
        expiresAt = Value(expiresAt);
  static Insertable<CachedNews> custom({
    Expression<String>? articleId,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? content,
    Expression<String>? imageUrl,
    Expression<String>? sourceUrl,
    Expression<String>? sourceName,
    Expression<String>? author,
    Expression<DateTime>? publishedAt,
    Expression<String>? countryCode,
    Expression<String>? searchQuery,
    Expression<DateTime>? cachedAt,
    Expression<DateTime>? expiresAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (articleId != null) 'article_id': articleId,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (content != null) 'content': content,
      if (imageUrl != null) 'image_url': imageUrl,
      if (sourceUrl != null) 'source_url': sourceUrl,
      if (sourceName != null) 'source_name': sourceName,
      if (author != null) 'author': author,
      if (publishedAt != null) 'published_at': publishedAt,
      if (countryCode != null) 'country_code': countryCode,
      if (searchQuery != null) 'search_query': searchQuery,
      if (cachedAt != null) 'cached_at': cachedAt,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedNewsArticlesCompanion copyWith(
      {Value<String>? articleId,
      Value<String>? title,
      Value<String>? description,
      Value<String>? content,
      Value<String>? imageUrl,
      Value<String>? sourceUrl,
      Value<String>? sourceName,
      Value<String>? author,
      Value<DateTime>? publishedAt,
      Value<String>? countryCode,
      Value<String>? searchQuery,
      Value<DateTime>? cachedAt,
      Value<DateTime>? expiresAt,
      Value<int>? rowid}) {
    return CachedNewsArticlesCompanion(
      articleId: articleId ?? this.articleId,
      title: title ?? this.title,
      description: description ?? this.description,
      content: content ?? this.content,
      imageUrl: imageUrl ?? this.imageUrl,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      sourceName: sourceName ?? this.sourceName,
      author: author ?? this.author,
      publishedAt: publishedAt ?? this.publishedAt,
      countryCode: countryCode ?? this.countryCode,
      searchQuery: searchQuery ?? this.searchQuery,
      cachedAt: cachedAt ?? this.cachedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (articleId.present) {
      map['article_id'] = Variable<String>(articleId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (sourceUrl.present) {
      map['source_url'] = Variable<String>(sourceUrl.value);
    }
    if (sourceName.present) {
      map['source_name'] = Variable<String>(sourceName.value);
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (publishedAt.present) {
      map['published_at'] = Variable<DateTime>(publishedAt.value);
    }
    if (countryCode.present) {
      map['country_code'] = Variable<String>(countryCode.value);
    }
    if (searchQuery.present) {
      map['search_query'] = Variable<String>(searchQuery.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<DateTime>(cachedAt.value);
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
    return (StringBuffer('CachedNewsArticlesCompanion(')
          ..write('articleId: $articleId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('content: $content, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('sourceName: $sourceName, ')
          ..write('author: $author, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('countryCode: $countryCode, ')
          ..write('searchQuery: $searchQuery, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FavoriteCountriesTable favoriteCountries =
      $FavoriteCountriesTable(this);
  late final $CachedCountriesTable cachedCountries =
      $CachedCountriesTable(this);
  late final $CachedPhotosTable cachedPhotos = $CachedPhotosTable(this);
  late final $CachedNewsArticlesTable cachedNewsArticles =
      $CachedNewsArticlesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [favoriteCountries, cachedCountries, cachedPhotos, cachedNewsArticles];
}

typedef $$FavoriteCountriesTableCreateCompanionBuilder
    = FavoriteCountriesCompanion Function({
  required String countryCode,
  required String countryName,
  required String flagEmoji,
  required String region,
  Value<String?> subregion,
  required String population,
  Value<String?> area,
  Value<String?> capital,
  required String currencies,
  required String languages,
  required String timezones,
  required DateTime addedAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$FavoriteCountriesTableUpdateCompanionBuilder
    = FavoriteCountriesCompanion Function({
  Value<String> countryCode,
  Value<String> countryName,
  Value<String> flagEmoji,
  Value<String> region,
  Value<String?> subregion,
  Value<String> population,
  Value<String?> area,
  Value<String?> capital,
  Value<String> currencies,
  Value<String> languages,
  Value<String> timezones,
  Value<DateTime> addedAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$FavoriteCountriesTableFilterComposer
    extends Composer<_$AppDatabase, $FavoriteCountriesTable> {
  $$FavoriteCountriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get countryCode => $composableBuilder(
      column: $table.countryCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get countryName => $composableBuilder(
      column: $table.countryName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get flagEmoji => $composableBuilder(
      column: $table.flagEmoji, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get region => $composableBuilder(
      column: $table.region, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get subregion => $composableBuilder(
      column: $table.subregion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get population => $composableBuilder(
      column: $table.population, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get area => $composableBuilder(
      column: $table.area, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get capital => $composableBuilder(
      column: $table.capital, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currencies => $composableBuilder(
      column: $table.currencies, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get languages => $composableBuilder(
      column: $table.languages, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get timezones => $composableBuilder(
      column: $table.timezones, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
      column: $table.addedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$FavoriteCountriesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoriteCountriesTable> {
  $$FavoriteCountriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get countryCode => $composableBuilder(
      column: $table.countryCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get countryName => $composableBuilder(
      column: $table.countryName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get flagEmoji => $composableBuilder(
      column: $table.flagEmoji, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get region => $composableBuilder(
      column: $table.region, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get subregion => $composableBuilder(
      column: $table.subregion, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get population => $composableBuilder(
      column: $table.population, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get area => $composableBuilder(
      column: $table.area, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get capital => $composableBuilder(
      column: $table.capital, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currencies => $composableBuilder(
      column: $table.currencies, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get languages => $composableBuilder(
      column: $table.languages, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get timezones => $composableBuilder(
      column: $table.timezones, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
      column: $table.addedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$FavoriteCountriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoriteCountriesTable> {
  $$FavoriteCountriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get countryCode => $composableBuilder(
      column: $table.countryCode, builder: (column) => column);

  GeneratedColumn<String> get countryName => $composableBuilder(
      column: $table.countryName, builder: (column) => column);

  GeneratedColumn<String> get flagEmoji =>
      $composableBuilder(column: $table.flagEmoji, builder: (column) => column);

  GeneratedColumn<String> get region =>
      $composableBuilder(column: $table.region, builder: (column) => column);

  GeneratedColumn<String> get subregion =>
      $composableBuilder(column: $table.subregion, builder: (column) => column);

  GeneratedColumn<String> get population => $composableBuilder(
      column: $table.population, builder: (column) => column);

  GeneratedColumn<String> get area =>
      $composableBuilder(column: $table.area, builder: (column) => column);

  GeneratedColumn<String> get capital =>
      $composableBuilder(column: $table.capital, builder: (column) => column);

  GeneratedColumn<String> get currencies => $composableBuilder(
      column: $table.currencies, builder: (column) => column);

  GeneratedColumn<String> get languages =>
      $composableBuilder(column: $table.languages, builder: (column) => column);

  GeneratedColumn<String> get timezones =>
      $composableBuilder(column: $table.timezones, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$FavoriteCountriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FavoriteCountriesTable,
    FavoriteCountry,
    $$FavoriteCountriesTableFilterComposer,
    $$FavoriteCountriesTableOrderingComposer,
    $$FavoriteCountriesTableAnnotationComposer,
    $$FavoriteCountriesTableCreateCompanionBuilder,
    $$FavoriteCountriesTableUpdateCompanionBuilder,
    (
      FavoriteCountry,
      BaseReferences<_$AppDatabase, $FavoriteCountriesTable, FavoriteCountry>
    ),
    FavoriteCountry,
    PrefetchHooks Function()> {
  $$FavoriteCountriesTableTableManager(
      _$AppDatabase db, $FavoriteCountriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoriteCountriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoriteCountriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoriteCountriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> countryCode = const Value.absent(),
            Value<String> countryName = const Value.absent(),
            Value<String> flagEmoji = const Value.absent(),
            Value<String> region = const Value.absent(),
            Value<String?> subregion = const Value.absent(),
            Value<String> population = const Value.absent(),
            Value<String?> area = const Value.absent(),
            Value<String?> capital = const Value.absent(),
            Value<String> currencies = const Value.absent(),
            Value<String> languages = const Value.absent(),
            Value<String> timezones = const Value.absent(),
            Value<DateTime> addedAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FavoriteCountriesCompanion(
            countryCode: countryCode,
            countryName: countryName,
            flagEmoji: flagEmoji,
            region: region,
            subregion: subregion,
            population: population,
            area: area,
            capital: capital,
            currencies: currencies,
            languages: languages,
            timezones: timezones,
            addedAt: addedAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String countryCode,
            required String countryName,
            required String flagEmoji,
            required String region,
            Value<String?> subregion = const Value.absent(),
            required String population,
            Value<String?> area = const Value.absent(),
            Value<String?> capital = const Value.absent(),
            required String currencies,
            required String languages,
            required String timezones,
            required DateTime addedAt,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              FavoriteCountriesCompanion.insert(
            countryCode: countryCode,
            countryName: countryName,
            flagEmoji: flagEmoji,
            region: region,
            subregion: subregion,
            population: population,
            area: area,
            capital: capital,
            currencies: currencies,
            languages: languages,
            timezones: timezones,
            addedAt: addedAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FavoriteCountriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FavoriteCountriesTable,
    FavoriteCountry,
    $$FavoriteCountriesTableFilterComposer,
    $$FavoriteCountriesTableOrderingComposer,
    $$FavoriteCountriesTableAnnotationComposer,
    $$FavoriteCountriesTableCreateCompanionBuilder,
    $$FavoriteCountriesTableUpdateCompanionBuilder,
    (
      FavoriteCountry,
      BaseReferences<_$AppDatabase, $FavoriteCountriesTable, FavoriteCountry>
    ),
    FavoriteCountry,
    PrefetchHooks Function()>;
typedef $$CachedCountriesTableCreateCompanionBuilder = CachedCountriesCompanion
    Function({
  required String countryCode,
  required String name,
  required String flagEmoji,
  required String region,
  Value<String?> subregion,
  required int population,
  Value<double?> area,
  Value<String?> capital,
  Value<String?> currenciesJson,
  Value<String?> languagesJson,
  Value<String?> timezonesJson,
  Value<String?> giniJson,
  Value<String?> bordersJson,
  required DateTime cachedAt,
  required DateTime expiresAt,
  Value<int> rowid,
});
typedef $$CachedCountriesTableUpdateCompanionBuilder = CachedCountriesCompanion
    Function({
  Value<String> countryCode,
  Value<String> name,
  Value<String> flagEmoji,
  Value<String> region,
  Value<String?> subregion,
  Value<int> population,
  Value<double?> area,
  Value<String?> capital,
  Value<String?> currenciesJson,
  Value<String?> languagesJson,
  Value<String?> timezonesJson,
  Value<String?> giniJson,
  Value<String?> bordersJson,
  Value<DateTime> cachedAt,
  Value<DateTime> expiresAt,
  Value<int> rowid,
});

class $$CachedCountriesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedCountriesTable> {
  $$CachedCountriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get countryCode => $composableBuilder(
      column: $table.countryCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get flagEmoji => $composableBuilder(
      column: $table.flagEmoji, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get region => $composableBuilder(
      column: $table.region, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get subregion => $composableBuilder(
      column: $table.subregion, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get population => $composableBuilder(
      column: $table.population, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get area => $composableBuilder(
      column: $table.area, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get capital => $composableBuilder(
      column: $table.capital, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currenciesJson => $composableBuilder(
      column: $table.currenciesJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get languagesJson => $composableBuilder(
      column: $table.languagesJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get timezonesJson => $composableBuilder(
      column: $table.timezonesJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get giniJson => $composableBuilder(
      column: $table.giniJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bordersJson => $composableBuilder(
      column: $table.bordersJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get cachedAt => $composableBuilder(
      column: $table.cachedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnFilters(column));
}

class $$CachedCountriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedCountriesTable> {
  $$CachedCountriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get countryCode => $composableBuilder(
      column: $table.countryCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get flagEmoji => $composableBuilder(
      column: $table.flagEmoji, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get region => $composableBuilder(
      column: $table.region, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get subregion => $composableBuilder(
      column: $table.subregion, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get population => $composableBuilder(
      column: $table.population, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get area => $composableBuilder(
      column: $table.area, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get capital => $composableBuilder(
      column: $table.capital, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currenciesJson => $composableBuilder(
      column: $table.currenciesJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get languagesJson => $composableBuilder(
      column: $table.languagesJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get timezonesJson => $composableBuilder(
      column: $table.timezonesJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get giniJson => $composableBuilder(
      column: $table.giniJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bordersJson => $composableBuilder(
      column: $table.bordersJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get cachedAt => $composableBuilder(
      column: $table.cachedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnOrderings(column));
}

class $$CachedCountriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedCountriesTable> {
  $$CachedCountriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get countryCode => $composableBuilder(
      column: $table.countryCode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get flagEmoji =>
      $composableBuilder(column: $table.flagEmoji, builder: (column) => column);

  GeneratedColumn<String> get region =>
      $composableBuilder(column: $table.region, builder: (column) => column);

  GeneratedColumn<String> get subregion =>
      $composableBuilder(column: $table.subregion, builder: (column) => column);

  GeneratedColumn<int> get population => $composableBuilder(
      column: $table.population, builder: (column) => column);

  GeneratedColumn<double> get area =>
      $composableBuilder(column: $table.area, builder: (column) => column);

  GeneratedColumn<String> get capital =>
      $composableBuilder(column: $table.capital, builder: (column) => column);

  GeneratedColumn<String> get currenciesJson => $composableBuilder(
      column: $table.currenciesJson, builder: (column) => column);

  GeneratedColumn<String> get languagesJson => $composableBuilder(
      column: $table.languagesJson, builder: (column) => column);

  GeneratedColumn<String> get timezonesJson => $composableBuilder(
      column: $table.timezonesJson, builder: (column) => column);

  GeneratedColumn<String> get giniJson =>
      $composableBuilder(column: $table.giniJson, builder: (column) => column);

  GeneratedColumn<String> get bordersJson => $composableBuilder(
      column: $table.bordersJson, builder: (column) => column);

  GeneratedColumn<DateTime> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);
}

class $$CachedCountriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedCountriesTable,
    CachedCountry,
    $$CachedCountriesTableFilterComposer,
    $$CachedCountriesTableOrderingComposer,
    $$CachedCountriesTableAnnotationComposer,
    $$CachedCountriesTableCreateCompanionBuilder,
    $$CachedCountriesTableUpdateCompanionBuilder,
    (
      CachedCountry,
      BaseReferences<_$AppDatabase, $CachedCountriesTable, CachedCountry>
    ),
    CachedCountry,
    PrefetchHooks Function()> {
  $$CachedCountriesTableTableManager(
      _$AppDatabase db, $CachedCountriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedCountriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedCountriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedCountriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> countryCode = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> flagEmoji = const Value.absent(),
            Value<String> region = const Value.absent(),
            Value<String?> subregion = const Value.absent(),
            Value<int> population = const Value.absent(),
            Value<double?> area = const Value.absent(),
            Value<String?> capital = const Value.absent(),
            Value<String?> currenciesJson = const Value.absent(),
            Value<String?> languagesJson = const Value.absent(),
            Value<String?> timezonesJson = const Value.absent(),
            Value<String?> giniJson = const Value.absent(),
            Value<String?> bordersJson = const Value.absent(),
            Value<DateTime> cachedAt = const Value.absent(),
            Value<DateTime> expiresAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedCountriesCompanion(
            countryCode: countryCode,
            name: name,
            flagEmoji: flagEmoji,
            region: region,
            subregion: subregion,
            population: population,
            area: area,
            capital: capital,
            currenciesJson: currenciesJson,
            languagesJson: languagesJson,
            timezonesJson: timezonesJson,
            giniJson: giniJson,
            bordersJson: bordersJson,
            cachedAt: cachedAt,
            expiresAt: expiresAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String countryCode,
            required String name,
            required String flagEmoji,
            required String region,
            Value<String?> subregion = const Value.absent(),
            required int population,
            Value<double?> area = const Value.absent(),
            Value<String?> capital = const Value.absent(),
            Value<String?> currenciesJson = const Value.absent(),
            Value<String?> languagesJson = const Value.absent(),
            Value<String?> timezonesJson = const Value.absent(),
            Value<String?> giniJson = const Value.absent(),
            Value<String?> bordersJson = const Value.absent(),
            required DateTime cachedAt,
            required DateTime expiresAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedCountriesCompanion.insert(
            countryCode: countryCode,
            name: name,
            flagEmoji: flagEmoji,
            region: region,
            subregion: subregion,
            population: population,
            area: area,
            capital: capital,
            currenciesJson: currenciesJson,
            languagesJson: languagesJson,
            timezonesJson: timezonesJson,
            giniJson: giniJson,
            bordersJson: bordersJson,
            cachedAt: cachedAt,
            expiresAt: expiresAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedCountriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedCountriesTable,
    CachedCountry,
    $$CachedCountriesTableFilterComposer,
    $$CachedCountriesTableOrderingComposer,
    $$CachedCountriesTableAnnotationComposer,
    $$CachedCountriesTableCreateCompanionBuilder,
    $$CachedCountriesTableUpdateCompanionBuilder,
    (
      CachedCountry,
      BaseReferences<_$AppDatabase, $CachedCountriesTable, CachedCountry>
    ),
    CachedCountry,
    PrefetchHooks Function()>;
typedef $$CachedPhotosTableCreateCompanionBuilder = CachedPhotosCompanion
    Function({
  required String photoId,
  required String countryQuery,
  required String photoUrl,
  required String thumbnailUrl,
  required String photographerName,
  Value<String?> photographerUrl,
  required int width,
  required int height,
  required DateTime cachedAt,
  required DateTime expiresAt,
  Value<int> rowid,
});
typedef $$CachedPhotosTableUpdateCompanionBuilder = CachedPhotosCompanion
    Function({
  Value<String> photoId,
  Value<String> countryQuery,
  Value<String> photoUrl,
  Value<String> thumbnailUrl,
  Value<String> photographerName,
  Value<String?> photographerUrl,
  Value<int> width,
  Value<int> height,
  Value<DateTime> cachedAt,
  Value<DateTime> expiresAt,
  Value<int> rowid,
});

class $$CachedPhotosTableFilterComposer
    extends Composer<_$AppDatabase, $CachedPhotosTable> {
  $$CachedPhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get photoId => $composableBuilder(
      column: $table.photoId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get countryQuery => $composableBuilder(
      column: $table.countryQuery, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get photoUrl => $composableBuilder(
      column: $table.photoUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get thumbnailUrl => $composableBuilder(
      column: $table.thumbnailUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get photographerName => $composableBuilder(
      column: $table.photographerName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get photographerUrl => $composableBuilder(
      column: $table.photographerUrl,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get width => $composableBuilder(
      column: $table.width, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get height => $composableBuilder(
      column: $table.height, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get cachedAt => $composableBuilder(
      column: $table.cachedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnFilters(column));
}

class $$CachedPhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedPhotosTable> {
  $$CachedPhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get photoId => $composableBuilder(
      column: $table.photoId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get countryQuery => $composableBuilder(
      column: $table.countryQuery,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get photoUrl => $composableBuilder(
      column: $table.photoUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get thumbnailUrl => $composableBuilder(
      column: $table.thumbnailUrl,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get photographerName => $composableBuilder(
      column: $table.photographerName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get photographerUrl => $composableBuilder(
      column: $table.photographerUrl,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get width => $composableBuilder(
      column: $table.width, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get height => $composableBuilder(
      column: $table.height, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get cachedAt => $composableBuilder(
      column: $table.cachedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnOrderings(column));
}

class $$CachedPhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedPhotosTable> {
  $$CachedPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get photoId =>
      $composableBuilder(column: $table.photoId, builder: (column) => column);

  GeneratedColumn<String> get countryQuery => $composableBuilder(
      column: $table.countryQuery, builder: (column) => column);

  GeneratedColumn<String> get photoUrl =>
      $composableBuilder(column: $table.photoUrl, builder: (column) => column);

  GeneratedColumn<String> get thumbnailUrl => $composableBuilder(
      column: $table.thumbnailUrl, builder: (column) => column);

  GeneratedColumn<String> get photographerName => $composableBuilder(
      column: $table.photographerName, builder: (column) => column);

  GeneratedColumn<String> get photographerUrl => $composableBuilder(
      column: $table.photographerUrl, builder: (column) => column);

  GeneratedColumn<int> get width =>
      $composableBuilder(column: $table.width, builder: (column) => column);

  GeneratedColumn<int> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<DateTime> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);
}

class $$CachedPhotosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedPhotosTable,
    CachedPhoto,
    $$CachedPhotosTableFilterComposer,
    $$CachedPhotosTableOrderingComposer,
    $$CachedPhotosTableAnnotationComposer,
    $$CachedPhotosTableCreateCompanionBuilder,
    $$CachedPhotosTableUpdateCompanionBuilder,
    (
      CachedPhoto,
      BaseReferences<_$AppDatabase, $CachedPhotosTable, CachedPhoto>
    ),
    CachedPhoto,
    PrefetchHooks Function()> {
  $$CachedPhotosTableTableManager(_$AppDatabase db, $CachedPhotosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> photoId = const Value.absent(),
            Value<String> countryQuery = const Value.absent(),
            Value<String> photoUrl = const Value.absent(),
            Value<String> thumbnailUrl = const Value.absent(),
            Value<String> photographerName = const Value.absent(),
            Value<String?> photographerUrl = const Value.absent(),
            Value<int> width = const Value.absent(),
            Value<int> height = const Value.absent(),
            Value<DateTime> cachedAt = const Value.absent(),
            Value<DateTime> expiresAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedPhotosCompanion(
            photoId: photoId,
            countryQuery: countryQuery,
            photoUrl: photoUrl,
            thumbnailUrl: thumbnailUrl,
            photographerName: photographerName,
            photographerUrl: photographerUrl,
            width: width,
            height: height,
            cachedAt: cachedAt,
            expiresAt: expiresAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String photoId,
            required String countryQuery,
            required String photoUrl,
            required String thumbnailUrl,
            required String photographerName,
            Value<String?> photographerUrl = const Value.absent(),
            required int width,
            required int height,
            required DateTime cachedAt,
            required DateTime expiresAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedPhotosCompanion.insert(
            photoId: photoId,
            countryQuery: countryQuery,
            photoUrl: photoUrl,
            thumbnailUrl: thumbnailUrl,
            photographerName: photographerName,
            photographerUrl: photographerUrl,
            width: width,
            height: height,
            cachedAt: cachedAt,
            expiresAt: expiresAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedPhotosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedPhotosTable,
    CachedPhoto,
    $$CachedPhotosTableFilterComposer,
    $$CachedPhotosTableOrderingComposer,
    $$CachedPhotosTableAnnotationComposer,
    $$CachedPhotosTableCreateCompanionBuilder,
    $$CachedPhotosTableUpdateCompanionBuilder,
    (
      CachedPhoto,
      BaseReferences<_$AppDatabase, $CachedPhotosTable, CachedPhoto>
    ),
    CachedPhoto,
    PrefetchHooks Function()>;
typedef $$CachedNewsArticlesTableCreateCompanionBuilder
    = CachedNewsArticlesCompanion Function({
  required String articleId,
  required String title,
  Value<String> description,
  Value<String> content,
  Value<String> imageUrl,
  required String sourceUrl,
  required String sourceName,
  Value<String> author,
  required DateTime publishedAt,
  Value<String> countryCode,
  Value<String> searchQuery,
  required DateTime cachedAt,
  required DateTime expiresAt,
  Value<int> rowid,
});
typedef $$CachedNewsArticlesTableUpdateCompanionBuilder
    = CachedNewsArticlesCompanion Function({
  Value<String> articleId,
  Value<String> title,
  Value<String> description,
  Value<String> content,
  Value<String> imageUrl,
  Value<String> sourceUrl,
  Value<String> sourceName,
  Value<String> author,
  Value<DateTime> publishedAt,
  Value<String> countryCode,
  Value<String> searchQuery,
  Value<DateTime> cachedAt,
  Value<DateTime> expiresAt,
  Value<int> rowid,
});

class $$CachedNewsArticlesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedNewsArticlesTable> {
  $$CachedNewsArticlesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get articleId => $composableBuilder(
      column: $table.articleId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imageUrl => $composableBuilder(
      column: $table.imageUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceUrl => $composableBuilder(
      column: $table.sourceUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceName => $composableBuilder(
      column: $table.sourceName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get author => $composableBuilder(
      column: $table.author, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get publishedAt => $composableBuilder(
      column: $table.publishedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get countryCode => $composableBuilder(
      column: $table.countryCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get searchQuery => $composableBuilder(
      column: $table.searchQuery, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get cachedAt => $composableBuilder(
      column: $table.cachedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnFilters(column));
}

class $$CachedNewsArticlesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedNewsArticlesTable> {
  $$CachedNewsArticlesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get articleId => $composableBuilder(
      column: $table.articleId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imageUrl => $composableBuilder(
      column: $table.imageUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceUrl => $composableBuilder(
      column: $table.sourceUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceName => $composableBuilder(
      column: $table.sourceName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get author => $composableBuilder(
      column: $table.author, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get publishedAt => $composableBuilder(
      column: $table.publishedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get countryCode => $composableBuilder(
      column: $table.countryCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get searchQuery => $composableBuilder(
      column: $table.searchQuery, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get cachedAt => $composableBuilder(
      column: $table.cachedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnOrderings(column));
}

class $$CachedNewsArticlesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedNewsArticlesTable> {
  $$CachedNewsArticlesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get articleId =>
      $composableBuilder(column: $table.articleId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);

  GeneratedColumn<String> get sourceName => $composableBuilder(
      column: $table.sourceName, builder: (column) => column);

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumn<DateTime> get publishedAt => $composableBuilder(
      column: $table.publishedAt, builder: (column) => column);

  GeneratedColumn<String> get countryCode => $composableBuilder(
      column: $table.countryCode, builder: (column) => column);

  GeneratedColumn<String> get searchQuery => $composableBuilder(
      column: $table.searchQuery, builder: (column) => column);

  GeneratedColumn<DateTime> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);
}

class $$CachedNewsArticlesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedNewsArticlesTable,
    CachedNews,
    $$CachedNewsArticlesTableFilterComposer,
    $$CachedNewsArticlesTableOrderingComposer,
    $$CachedNewsArticlesTableAnnotationComposer,
    $$CachedNewsArticlesTableCreateCompanionBuilder,
    $$CachedNewsArticlesTableUpdateCompanionBuilder,
    (
      CachedNews,
      BaseReferences<_$AppDatabase, $CachedNewsArticlesTable, CachedNews>
    ),
    CachedNews,
    PrefetchHooks Function()> {
  $$CachedNewsArticlesTableTableManager(
      _$AppDatabase db, $CachedNewsArticlesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedNewsArticlesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedNewsArticlesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedNewsArticlesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> articleId = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<String> content = const Value.absent(),
            Value<String> imageUrl = const Value.absent(),
            Value<String> sourceUrl = const Value.absent(),
            Value<String> sourceName = const Value.absent(),
            Value<String> author = const Value.absent(),
            Value<DateTime> publishedAt = const Value.absent(),
            Value<String> countryCode = const Value.absent(),
            Value<String> searchQuery = const Value.absent(),
            Value<DateTime> cachedAt = const Value.absent(),
            Value<DateTime> expiresAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedNewsArticlesCompanion(
            articleId: articleId,
            title: title,
            description: description,
            content: content,
            imageUrl: imageUrl,
            sourceUrl: sourceUrl,
            sourceName: sourceName,
            author: author,
            publishedAt: publishedAt,
            countryCode: countryCode,
            searchQuery: searchQuery,
            cachedAt: cachedAt,
            expiresAt: expiresAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String articleId,
            required String title,
            Value<String> description = const Value.absent(),
            Value<String> content = const Value.absent(),
            Value<String> imageUrl = const Value.absent(),
            required String sourceUrl,
            required String sourceName,
            Value<String> author = const Value.absent(),
            required DateTime publishedAt,
            Value<String> countryCode = const Value.absent(),
            Value<String> searchQuery = const Value.absent(),
            required DateTime cachedAt,
            required DateTime expiresAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedNewsArticlesCompanion.insert(
            articleId: articleId,
            title: title,
            description: description,
            content: content,
            imageUrl: imageUrl,
            sourceUrl: sourceUrl,
            sourceName: sourceName,
            author: author,
            publishedAt: publishedAt,
            countryCode: countryCode,
            searchQuery: searchQuery,
            cachedAt: cachedAt,
            expiresAt: expiresAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedNewsArticlesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedNewsArticlesTable,
    CachedNews,
    $$CachedNewsArticlesTableFilterComposer,
    $$CachedNewsArticlesTableOrderingComposer,
    $$CachedNewsArticlesTableAnnotationComposer,
    $$CachedNewsArticlesTableCreateCompanionBuilder,
    $$CachedNewsArticlesTableUpdateCompanionBuilder,
    (
      CachedNews,
      BaseReferences<_$AppDatabase, $CachedNewsArticlesTable, CachedNews>
    ),
    CachedNews,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FavoriteCountriesTableTableManager get favoriteCountries =>
      $$FavoriteCountriesTableTableManager(_db, _db.favoriteCountries);
  $$CachedCountriesTableTableManager get cachedCountries =>
      $$CachedCountriesTableTableManager(_db, _db.cachedCountries);
  $$CachedPhotosTableTableManager get cachedPhotos =>
      $$CachedPhotosTableTableManager(_db, _db.cachedPhotos);
  $$CachedNewsArticlesTableTableManager get cachedNewsArticles =>
      $$CachedNewsArticlesTableTableManager(_db, _db.cachedNewsArticles);
}
