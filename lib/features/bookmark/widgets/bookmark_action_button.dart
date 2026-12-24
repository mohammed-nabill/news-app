import 'package:flutter/material.dart';
import 'package:news_app/core/widgets/bookmark_button.dart' as core;
import 'package:news_app/features/bookmark/bookmark_controller.dart';
import 'package:news_app/features/home/models/news_article_model.dart';
import 'package:provider/provider.dart';

class BookmarkActionButton extends StatelessWidget {
  const BookmarkActionButton({
    super.key,
    required this.article,
    this.iconSize = 24,
    this.color,
  });

  final NewsArticleModel article;
  final double iconSize;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Consumer<BookmarkController>(
      builder: (context, controller, _) {
        return core.BookmarkButton(
          isBookmarked: controller.isBookmarked(article.url),
          iconSize: iconSize,
          color: color,
          onPressed: () async {
            await controller.toggleBookmark(article);
            if (!context.mounted) return;

            final errorMessage = controller.errorMessage;
            if (errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Unable to update bookmark: $errorMessage'),
                ),
              );
            }
          },
        );
      },
    );
  }
}
