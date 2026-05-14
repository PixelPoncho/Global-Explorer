// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_countries_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestCountriesDto _$RestCountriesDtoFromJson(Map<String, dynamic> json) =>
    RestCountriesDto(
      name: json['name'] == null
          ? null
          : CountryName.fromJson(json['name'] as Map<String, dynamic>),
      cca2: json['cca2'] as String?,
      cca3: json['cca3'] as String?,
      ccn3: json['ccn3'] as String?,
      flag: json['flag'] as String?,
      capital:
          (json['capital'] as List<dynamic>?)?.map((e) => e as String).toList(),
      region: json['region'] as String?,
      subregion: json['subregion'] as String?,
      area: (json['area'] as num?)?.toDouble(),
      population: (json['population'] as num?)?.toInt(),
      timezones: (json['timezones'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      languages: json['languages'] as Map<String, dynamic>?,
      currencies: json['currencies'] as Map<String, dynamic>?,
      gini: json['gini'] as Map<String, dynamic>?,
      flags: json['flags'] == null
          ? null
          : CountryFlags.fromJson(json['flags'] as Map<String, dynamic>),
      coatOfArms: json['coatOfArms'] == null
          ? null
          : CountryCoatOfArms.fromJson(
              json['coatOfArms'] as Map<String, dynamic>),
      latlng: (json['latlng'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
      borders:
          (json['borders'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$RestCountriesDtoToJson(RestCountriesDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'cca2': instance.cca2,
      'cca3': instance.cca3,
      'ccn3': instance.ccn3,
      'flag': instance.flag,
      'capital': instance.capital,
      'region': instance.region,
      'subregion': instance.subregion,
      'area': instance.area,
      'population': instance.population,
      'timezones': instance.timezones,
      'languages': instance.languages,
      'currencies': instance.currencies,
      'gini': instance.gini,
      'flags': instance.flags,
      'coatOfArms': instance.coatOfArms,
      'latlng': instance.latlng,
      'borders': instance.borders,
    };

CountryName _$CountryNameFromJson(Map<String, dynamic> json) => CountryName(
      common: json['common'] as String?,
      official: json['official'] as String?,
      nativeName: json['nativeName'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$CountryNameToJson(CountryName instance) =>
    <String, dynamic>{
      'common': instance.common,
      'official': instance.official,
      'nativeName': instance.nativeName,
    };

CountryFlags _$CountryFlagsFromJson(Map<String, dynamic> json) => CountryFlags(
      png: json['png'] as String?,
      svg: json['svg'] as String?,
      alt: json['alt'] as String?,
    );

Map<String, dynamic> _$CountryFlagsToJson(CountryFlags instance) =>
    <String, dynamic>{
      'png': instance.png,
      'svg': instance.svg,
      'alt': instance.alt,
    };

CountryCoatOfArms _$CountryCoatOfArmsFromJson(Map<String, dynamic> json) =>
    CountryCoatOfArms(
      png: json['png'] as String?,
      svg: json['svg'] as String?,
    );

Map<String, dynamic> _$CountryCoatOfArmsToJson(CountryCoatOfArms instance) =>
    <String, dynamic>{
      'png': instance.png,
      'svg': instance.svg,
    };
