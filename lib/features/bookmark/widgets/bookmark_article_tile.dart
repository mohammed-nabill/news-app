import 'package:flutter/material.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/extensions/date_time_extension.dart';
import 'package:news_app/core/widgets/custome_cached_network_image.dart';
import 'package:news_app/features/bookmark/widgets/bookmark_action_button.dart';
import 'package:news_app/features/details/news_details_screen.dart';
import 'package:news_app/features/home/models/news_article_model.dart';

class BookmarkArticleTile extends StatelessWidget {
  const BookmarkArticleTile({super.key, required this.article});

  final NewsArticleModel article;

  void _openArticle(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => NewsDetailsScreen(model: article)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppSizes.w16,
        vertical: AppSizes.h4,
      ),
      leading: _ArticleThumbnail(imageUrl: article.imageUrl),
      title: Text(
        article.title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      subtitle: Padding(
        padding: EdgeInsets.only(top: AppSizes.h4),
        child: Text(
          '${article.author} · ${article.publishedAt.formatDate()}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      trailing: BookmarkActionButton(article: article),
      onTap: () => _openArticle(context),
    );
  }
}

class _ArticleThumbnail extends StatelessWidget {
  const _ArticleThumbnail({required this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final imageUrl = this.imageUrl;
    if (imageUrl == null) {
      return SizedBox(
        width: AppSizes.w70,
        height: AppSizes.h64,
        child: const Icon(Icons.image_not_supported_outlined),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.r4),
      child: CustomCachedNetworkImage(
        imagePath: imageUrl,
        width: AppSizes.w70,
        height: AppSizes.h64,
      ),
    );
  }
}
