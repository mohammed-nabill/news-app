import 'package:flutter/material.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/extensions/date_time_extension.dart';
import 'package:news_app/features/bookmark/widgets/bookmark_action_button.dart';
import 'package:news_app/features/home/models/news_article_model.dart';

import '../../core/widgets/custome_cached_network_image.dart';

class NewsDetailsScreen extends StatelessWidget {
  const NewsDetailsScreen({super.key, required this.model});

  final NewsArticleModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("News Details"), centerTitle: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSizes.h16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            SizedBox(height: AppSizes.h4),
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(AppSizes.r4),
              child: model.imageUrl == null
                  ? SizedBox(
                      height: AppSizes.h200,
                      width: double.infinity,
                      child: const Center(
                        child: Icon(Icons.image_not_supported),
                      ),
                    )
                  : CustomCachedNetworkImage(
                      imagePath: model.imageUrl!,
                      height: AppSizes.h200,
                      width: double.infinity,
                    ),
            ),
            SizedBox(height: AppSizes.h12),
            Text(model.title, style: Theme.of(context).textTheme.displayLarge),
            SizedBox(height: AppSizes.h8),
            Row(
              children: [
                if (model.imageUrl != null) ...[
                  CircleAvatar(
                    radius: AppSizes.r16,
                    child: Icon(Icons.person, size: AppSizes.r16),
                  ),
                  SizedBox(width: AppSizes.w4),
                ],
                Expanded(
                  child: Text(
                    model.author,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                SizedBox(width: AppSizes.w8),
                Text(
                  model.publishedAt.formatDate(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: const Color(0xFF363636),
                  ),
                ),
                SizedBox(width: AppSizes.w4),
                BookmarkActionButton(article: model, iconSize: AppSizes.r24),
              ],
            ),
            SizedBox(height: AppSizes.h12),
            Text(
              model.description,
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ],
        ),
      ),
    );
  }
}
