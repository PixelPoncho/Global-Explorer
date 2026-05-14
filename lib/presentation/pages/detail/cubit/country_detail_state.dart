// State definitions for CountryDetailCubit.
//
// CountryDetailLoaded carries all page data in one immutable snapshot. copyWith
// is used by the favorite-status stream subscription to update isFavorite without
// re-fetching news or photos.

part of 'country_detail_cubit.dart';

abstract class CountryDetailState extends Equatable {
  const CountryDetailState();
}

class CountryDetailInitial extends CountryDetailState {
  /// No fields — pre-load state carries no data.
  @override
  List<Object> get props => [];
}

class CountryDetailLoading extends CountryDetailState {
  /// No fields — loading state has no additional data.
  @override
  List<Object> get props => [];
}

class CountryDetailLoaded extends CountryDetailState {
  final Country country;
  final List<NewsArticle> news;
  final List<Photo> photos;
  final bool isFavorite;

  const CountryDetailLoaded({
    required this.country,
    required this.news,
    required this.photos,
    required this.isFavorite,
  });

  /// Return a new CountryDetailLoaded with any provided fields overriding current values.
  CountryDetailLoaded copyWith({
    Country? country,
    List<NewsArticle>? news,
    List<Photo>? photos,
    bool? isFavorite,
  }) =>
      CountryDetailLoaded(
        country: country ?? this.country,
        news: news ?? this.news,
        photos: photos ?? this.photos,
        isFavorite: isFavorite ?? this.isFavorite,
      );

  /// All four fields included; isFavorite change from the stream subscription triggers a rebuild.
  @override
  List<Object> get props => [country, news, photos, isFavorite];
}

class CountryDetailError extends CountryDetailState {
  final String message;

  const CountryDetailError(this.message);

  /// Includes message so distinct errors produce distinct states.
  @override
  List<Object> get props => [message];
}
