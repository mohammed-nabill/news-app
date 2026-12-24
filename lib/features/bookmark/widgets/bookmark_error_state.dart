import 'package:flutter/material.dart';
import 'package:news_app/core/constants/app_sizes.dart';

class BookmarkErrorState extends StatelessWidget {
  const BookmarkErrorState({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSizes.h24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Unable to load bookmarks: $message'),
            SizedBox(height: AppSizes.h12),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
