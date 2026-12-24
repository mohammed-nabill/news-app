import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/features/bookmark/bookmark_controller.dart';
import 'package:news_app/features/details/news_details_screen.dart';
import 'package:news_app/features/home/models/news_article_model.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('article details scroll with missing images and long text', (
    WidgetTester tester,
  ) async {
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;

    final article = NewsArticleModel(
      author: 'A very long author name',
      title: 'A long news title ' * 8,
      description: 'A long news description. ' * 80,
      url: 'https://example.com/article',
      urlToImage: null,
      publishedAt: DateTime.now(),
      content: '',
    );

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 832),
        builder: (_, _) => ChangeNotifierProvider(
          create: (_) => BookmarkController(),
          child: MaterialApp(home: NewsDetailsScreen(model: article)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('News Details'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
