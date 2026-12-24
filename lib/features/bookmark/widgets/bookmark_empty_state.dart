import 'package:flutter/material.dart';
import 'package:news_app/core/constants/app_sizes.dart';

class BookmarkEmptyState extends StatelessWidget {
  const BookmarkEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSizes.h24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.bookmark_border_outlined,
              size: AppSizes.r56,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            SizedBox(height: AppSizes.h12),
            Text(
              'No bookmarks yet',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(height: AppSizes.h4),
            Text(
              'Save articles to find them here later.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
