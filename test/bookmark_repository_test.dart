import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:news_app/features/bookmark/data/bookmark_repository.dart';
import 'package:news_app/features/home/models/news_article_model.dart';

void main() {
  late Directory directory;
  final repository = BookmarkRepository();

  setUpAll(() async {
    directory = await Directory.systemTemp.createTemp('news_app_bookmarks');
    Hive.init(directory.path);
    await repository.init();
  });

  tearDownAll(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('saves, reloads, and removes bookmarked articles by URL', () async {
    final article = NewsArticleModel(
      author: 'News Author',
      title: 'Saved article',
      description: 'Article description',
      url: 'https://example.com/article',
      urlToImage: 'https://example.com/image.jpg',
      publishedAt: DateTime.utc(2025, 1, 2),
      content: 'Article content',
    );

    await repository.saveBookmark(article);
    await repository.saveBookmark(
      NewsArticleModel(
        author: article.author,
        title: 'Updated saved article',
        description: article.description,
        url: article.url,
        urlToImage: article.urlToImage,
        publishedAt: article.publishedAt,
        content: article.content,
      ),
    );

    expect(repository.isBookmarked(article.url), isTrue);
    expect(repository.getBookmarks(), hasLength(1));

    await Hive.close();
    await repository.init();

    expect(repository.getBookmarks().single.title, 'Updated saved article');
    expect(repository.getBookmarks().single.publishedAt, article.publishedAt);

    await repository.removeBookmark(article.url);

    expect(repository.isBookmarked(article.url), isFalse);
    expect(repository.getBookmarks(), isEmpty);
  });
}
