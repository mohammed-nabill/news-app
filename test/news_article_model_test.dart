import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/features/home/models/news_article_model.dart';

void main() {
  test('malformed article values use safe defaults', () {
    final article = NewsArticleModel.fromMap({
      'author': 42,
      'title': null,
      'description': ['unexpected'],
      'urlToImage': 'not a URL',
      'publishedAt': 123,
      'content': false,
    });

    expect(article.author, isEmpty);
    expect(article.title, isEmpty);
    expect(article.description, isEmpty);
    expect(article.imageUrl, isNull);
    expect(article.content, isEmpty);
    expect(article.publishedAt, isA<DateTime>());
  });

  test('image URL accepts only absolute HTTP URLs', () {
    final article = NewsArticleModel.fromMap({
      'urlToImage': ' https://example.com/image.jpg ',
    });

    expect(article.imageUrl, 'https://example.com/image.jpg');
  });
}
