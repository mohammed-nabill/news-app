import 'package:flutter/material.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/features/bookmark/bookmark_controller.dart';
import 'package:news_app/features/bookmark/widgets/bookmark_article_tile.dart';
import 'package:news_app/features/bookmark/widgets/bookmark_empty_state.dart';
import 'package:news_app/features/bookmark/widgets/bookmark_error_state.dart';
import 'package:provider/provider.dart';

class BookmarkScreen extends StatelessWidget {
  const BookmarkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bookmarks'), centerTitle: true),
      body: Consumer<BookmarkController>(
        builder: (context, controller, _) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final bookmarks = controller.bookmarks;
          final errorMessage = controller.errorMessage;

          if (errorMessage != null && bookmarks.isEmpty) {
            return BookmarkErrorState(
              message: errorMessage,
              onRetry: controller.loadBookmarks,
            );
          }

          if (bookmarks.isEmpty) {
            return const BookmarkEmptyState();
          }

          // Controller notifications refresh the list after each save or removal.
          return ListView.separated(
            padding: EdgeInsets.symmetric(vertical: AppSizes.h8),
            itemCount: bookmarks.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, index) {
              return BookmarkArticleTile(article: bookmarks[index]);
            },
          );
        },
      ),
    );
  }
}
