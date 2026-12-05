class NewsArticleModel {
  final String author;

  final String title;

  final String description;

  final String url;

  final String? urlToImage;

  final DateTime publishedAt;

  final String content;

  String? get imageUrl {
    final value = urlToImage?.trim();
    if (value == null || value.isEmpty) return null;

    final uri = Uri.tryParse(value);
    if (uri == null ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.host.isEmpty) {
      return null;
    }
    return value;
  }

  NewsArticleModel({
    required this.author,
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
  });

  Map<String, dynamic> toMap() {
    return {
      'author': author,
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': urlToImage,
      'publishedAt': publishedAt,
      'content': content,
    };
  }

  factory NewsArticleModel.fromMap(Map<String, dynamic> map) {
    final publishedAt = map['publishedAt'];
    return NewsArticleModel(
      author: _stringValue(map['author']),
      title: _stringValue(map['title']),
      description: _stringValue(map['description']),
      url: _stringValue(map['url']),
      urlToImage: map['urlToImage'] is String
          ? map['urlToImage'] as String
          : null,
      publishedAt: publishedAt is String
          ? DateTime.tryParse(publishedAt) ?? DateTime.now()
          : DateTime.now(),
      content: _stringValue(map['content']),
    );
  }

  static String _stringValue(Object? value) => value is String ? value : '';
}
