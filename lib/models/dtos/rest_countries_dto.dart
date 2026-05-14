import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'rest_countries_dto.g.dart';

@JsonSerializable()
class RestCountriesDto extends Equatable {
  final CountryName? name;
  final String? cca2; // ISO 3166-1 alpha-2 code
  final String? cca3; // ISO 3166-1 alpha-3 code
  final String? ccn3; // ISO 3166-1 numeric code
  // Top-level emoji field from the API — distinct from flags.svg/png
  final String? flag;
  final List<String>? capital;
  final String? region;
  final String? subregion;
  final double? area; // in square kilometers
  final int? population;
  final List<String>? timezones;
  final Map<String, dynamic>? languages;
  final Map<String, dynamic>? currencies;
  final Map<String, dynamic>? gini;
  final CountryFlags? flags;
  final CountryCoatOfArms? coatOfArms;
  final List<double>? latlng; // [latitude, longitude]
  final List<String>? borders;

  const RestCountriesDto({
    this.name,
    this.cca2,
    this.cca3,
    this.ccn3,
    this.flag,
    this.capital,
    this.region,
    this.subregion,
    this.area,
    this.population,
    this.timezones,
    this.languages,
    this.currencies,
    this.gini,
    this.flags,
    this.coatOfArms,
    this.latlng,
    this.borders,
  });

  String get commonName => name?.common ?? 'Unknown';
  String get officialName => name?.official ?? commonName;
  String get flagEmoji => flag ?? '🏁';
  String get flagUrl => flags?.svg ?? '';
  String get capitalCity => capital?.isNotEmpty == true ? capital!.first : 'N/A';
  double? get latitude => latlng?.isNotEmpty == true ? latlng![0] : null;
  double? get longitude => latlng?.isNotEmpty == true ? latlng![1] : null;

  factory RestCountriesDto.fromJson(Map<String, dynamic> json) =>
      _$RestCountriesDtoFromJson(json);
  Map<String, dynamic> toJson() => _$RestCountriesDtoToJson(this);

  @override
  List<Object?> get props => [cca2, name, flags];
}

@JsonSerializable()
class CountryName extends Equatable {
  final String? common;
  final String? official;
  final Map<String, dynamic>? nativeName;

  const CountryName({
    this.common,
    this.official,
    this.nativeName,
  });

  factory CountryName.fromJson(Map<String, dynamic> json) =>
      _$CountryNameFromJson(json);
  Map<String, dynamic> toJson() => _$CountryNameToJson(this);

  @override
  List<Object?> get props => [common, official];
}

@JsonSerializable()
class CountryFlags extends Equatable {
  final String? png;
  final String? svg;
  final String? alt;

  const CountryFlags({
    this.png,
    this.svg,
    this.alt,
  });

  factory CountryFlags.fromJson(Map<String, dynamic> json) =>
      _$CountryFlagsFromJson(json);
  Map<String, dynamic> toJson() => _$CountryFlagsToJson(this);

  @override
  List<Object?> get props => [svg, png];
}

@JsonSerializable()
class CountryCoatOfArms extends Equatable {
  final String? png;
  final String? svg;

  const CountryCoatOfArms({
    this.png,
    this.svg,
  });

  factory CountryCoatOfArms.fromJson(Map<String, dynamic> json) =>
      _$CountryCoatOfArmsFromJson(json);
  Map<String, dynamic> toJson() => _$CountryCoatOfArmsToJson(this);

  @override
  List<Object?> get props => [svg, png];
}
