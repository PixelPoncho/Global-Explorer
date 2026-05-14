class NewsResponse {
  final List<NewsArticleDto> articles;

  const NewsResponse({required this.articles});

  factory NewsResponse.fromJson(Map<String, dynamic> json) => NewsResponse(
        // whereType drops null/removed entries NewsAPI returns for deleted articles
        articles: (json['articles'] as List?)
                ?.whereType<Map<String, dynamic>>()
                .map(NewsArticleDto.fromJson)
                .toList() ??
            [],
      );
}

class NewsArticleDto {
  final NewsSourceDto? source;
  final String? author;
  final String title;
  final String? description;
  final String url;
  final String? urlToImage;
  final String? publishedAt;
  final String? content;

  const NewsArticleDto({
    this.source,
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.urlToImage,
    this.publishedAt,
    // NewsAPI free tier truncates this at ~200 chars and appends "[+N chars]"
    this.content,
  });

  factory NewsArticleDto.fromJson(Map<String, dynamic> json) => NewsArticleDto(
        source: json['source'] == null
            ? null
            : NewsSourceDto.fromJson(json['source'] as Map<String, dynamic>),
        author: json['author'] as String?,
        title: json['title'] as String? ?? '',
        description: json['description'] as String?,
        url: json['url'] as String? ?? '',
        urlToImage: json['urlToImage'] as String?,
        publishedAt: json['publishedAt'] as String?,
        content: json['content'] as String?,
      );
}

class NewsSourceDto {
  final String name;

  const NewsSourceDto({required this.name});

  factory NewsSourceDto.fromJson(Map<String, dynamic> json) => NewsSourceDto(
        name: json['name'] as String? ?? '',
      );
}
