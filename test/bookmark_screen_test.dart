import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/features/bookmark/bookmark_controller.dart';
import 'package:news_app/features/bookmark/bookmark_screen.dart';
import 'package:news_app/features/home/models/news_article_model.dart';
import 'package:provider/provider.dart';

import 'helpers/in_memory_bookmark_repository.dart';

void main() {
  final article = NewsArticleModel(
    author: 'News author',
    title: 'Saved article title',
    description: 'Saved article description',
    url: 'https://example.com/saved',
    urlToImage: null,
    publishedAt: DateTime.utc(2025, 1, 2),
    content: 'Saved article content',
  );

  Future<BookmarkController> createController(
    InMemoryBookmarkRepository repository,
  ) async {
    final controller = BookmarkController(repository: repository);
    await controller.loadBookmarks();
    return controller;
  }

  Future<void> pumpBookmarkScreen(
    WidgetTester tester,
    BookmarkController controller,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 832),
        builder: (_, _) => ChangeNotifierProvider.value(
          value: controller,
          child: const MaterialApp(home: BookmarkScreen()),
        ),
      ),
    );
  }

  testWidgets('shows an empty state when there are no saved articles', (
    tester,
  ) async {
    final controller = await createController(InMemoryBookmarkRepository());
    addTearDown(controller.dispose);

    await pumpBookmarkScreen(tester, controller);

    expect(find.text('No bookmarks yet'), findsOneWidget);
    expect(find.text('Saved article title'), findsNothing);
  });

  testWidgets('shows saved article details and a remove control', (
    tester,
  ) async {
    final repository = InMemoryBookmarkRepository();
    await repository.saveBookmark(article);
    final controller = await createController(repository);
    addTearDown(controller.dispose);

    await pumpBookmarkScreen(tester, controller);

    expect(find.text(article.title), findsOneWidget);
    expect(find.textContaining(article.author), findsOneWidget);
    expect(find.byTooltip('Remove bookmark'), findsOneWidget);
  });
}
