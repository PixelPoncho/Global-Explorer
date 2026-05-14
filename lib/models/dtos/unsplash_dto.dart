class UnsplashSearchResponse {
  final List<UnsplashPhoto> results;

  const UnsplashSearchResponse({required this.results});

  factory UnsplashSearchResponse.fromJson(Map<String, dynamic> json) =>
      UnsplashSearchResponse(
        // whereType drops null/malformed entries that can appear in search results
        results: (json['results'] as List?)
                ?.whereType<Map<String, dynamic>>()
                .map(UnsplashPhoto.fromJson)
                .toList() ??
            [],
      );
}

class UnsplashPhoto {
  final String id;
  final UnsplashUrls urls;
  final UnsplashUser user;
  final int width;
  final int height;
  final int likes;
  final String? color;
  final String? description;

  const UnsplashPhoto({
    required this.id,
    required this.urls,
    required this.user,
    required this.width,
    required this.height,
    required this.likes,
    this.color,
    this.description,
  });

  factory UnsplashPhoto.fromJson(Map<String, dynamic> json) => UnsplashPhoto(
        id: json['id'] as String? ?? '',
        urls: UnsplashUrls.fromJson(
            json['urls'] as Map<String, dynamic>? ?? {}),
        user: UnsplashUser.fromJson(
            json['user'] as Map<String, dynamic>? ?? {}),
        width: json['width'] as int? ?? 0,
        height: json['height'] as int? ?? 0,
        likes: json['likes'] as int? ?? 0,
        color: json['color'] as String?,
        description: json['description'] as String?,
      );
}

class UnsplashUrls {
  final String full;
  final String regular;
  final String small;
  final String thumb;

  const UnsplashUrls({
    required this.full,
    required this.regular,
    required this.small,
    required this.thumb,
  });

  factory UnsplashUrls.fromJson(Map<String, dynamic> json) => UnsplashUrls(
        full: json['full'] as String? ?? '',
        regular: json['regular'] as String? ?? '',
        small: json['small'] as String? ?? '',
        thumb: json['thumb'] as String? ?? '',
      );
}

class UnsplashUser {
  final String name;
  final String? portfolioUrl;
  final Map<String, String>? profileImage;

  const UnsplashUser({
    required this.name,
    this.portfolioUrl,
    this.profileImage,
  });

  factory UnsplashUser.fromJson(Map<String, dynamic> json) => UnsplashUser(
        name: json['name'] as String? ?? '',
        portfolioUrl: json['portfolio_url'] as String?,
        profileImage: (json['profile_image'] as Map?)
            ?.map((k, v) => MapEntry(k.toString(), v.toString())),
      );
}
