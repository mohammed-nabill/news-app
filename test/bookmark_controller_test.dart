import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/features/bookmark/bookmark_controller.dart';
import 'package:news_app/features/bookmark/widgets/bookmark_action_button.dart';
import 'package:news_app/features/home/models/news_article_model.dart';
import 'package:provider/provider.dart';

import 'helpers/in_memory_bookmark_repository.dart';

void main() {
  test('loads saved bookmarks and notifies when toggled', () async {
    final article = NewsArticleModel(
      author: 'News Author',
      title: 'Saved article',
      description: 'Article description',
      url: 'https://example.com/article',
      urlToImage: null,
      publishedAt: DateTime.utc(2025, 1, 2),
      content: 'Article content',
    );
    final repository = InMemoryBookmarkRepository();
    await repository.saveBookmark(article);

    final controller = BookmarkController(repository: repository);
    var notifications = 0;
    controller.addListener(() => notifications++);
    addTearDown(controller.dispose);

    await controller.loadBookmarks();

    expect(controller.isLoading, isFalse);
    expect(controller.bookmarks, hasLength(1));
    expect(controller.isBookmarked(article.url), isTrue);

    await controller.toggleBookmark(article);

    expect(controller.bookmarks, isEmpty);
    expect(controller.isBookmarked(article.url), isFalse);

    await controller.toggleBookmark(article);

    expect(controller.bookmarks, hasLength(1));
    expect(controller.isBookmarked(article.url), isTrue);
    expect(notifications, greaterThan(0));
    expect(controller.errorMessage, isNull);
  });

  testWidgets('bookmark controls stay in sync through shared state', (
    tester,
  ) async {
    final article = NewsArticleModel(
      author: 'Shared state author',
      title: 'Shared state article',
      description: 'Article description',
      url: 'https://example.com/shared-state',
      urlToImage: null,
      publishedAt: DateTime.utc(2025, 1, 2),
      content: 'Article content',
    );
    final repository = InMemoryBookmarkRepository();

    final controller = BookmarkController(repository: repository);
    await controller.loadBookmarks();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: controller,
        child: MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                BookmarkActionButton(article: article),
                BookmarkActionButton(article: article),
              ],
            ),
          ),
        ),
      ),
    );

    expect(find.byTooltip('Save bookmark'), findsNWidgets(2));

    await controller.toggleBookmark(article);
    await tester.pump();

    expect(find.byTooltip('Remove bookmark'), findsNWidgets(2));
    expect(find.byIcon(Icons.bookmark), findsNWidgets(2));

    await controller.toggleBookmark(article);
    await tester.pump();

    expect(find.byTooltip('Save bookmark'), findsNWidgets(2));
    expect(find.byIcon(Icons.bookmark_border_outlined), findsNWidgets(2));
  });
}
