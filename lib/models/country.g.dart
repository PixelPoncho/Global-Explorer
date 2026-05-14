// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Country _$CountryFromJson(Map<String, dynamic> json) => Country(
      code: json['code'] as String,
      name: json['name'] as String,
      flagEmoji: json['flagEmoji'] as String,
      region: json['region'] as String,
      subregion: json['subregion'] as String?,
      population: (json['population'] as num).toInt(),
      area: (json['area'] as num?)?.toDouble(),
      capital: json['capital'] as String?,
      currencies: json['currencies'] as Map<String, dynamic>?,
      languages: json['languages'] as Map<String, dynamic>?,
      timezones: (json['timezones'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      gini: json['gini'] as Map<String, dynamic>?,
      borders:
          (json['borders'] as List<dynamic>?)?.map((e) => e as String).toList(),
      isFavorite: json['isFavorite'] as bool? ?? false,
    );

Map<String, dynamic> _$CountryToJson(Country instance) => <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'flagEmoji': instance.flagEmoji,
      'region': instance.region,
      'subregion': instance.subregion,
      'population': instance.population,
      'area': instance.area,
      'capital': instance.capital,
      'currencies': instance.currencies,
      'languages': instance.languages,
      'timezones': instance.timezones,
      'gini': instance.gini,
      'borders': instance.borders,
      'isFavorite': instance.isFavorite,
    };
