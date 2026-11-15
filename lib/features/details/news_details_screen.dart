import 'package:flutter/material.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/features/home/models/news_article_model.dart';

import '../../core/widgets/custome_cached_network_image.dart';

class NewsDetailsScreen extends StatelessWidget {
  const NewsDetailsScreen({super.key, required this.model});

  final NewsArticleModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("News Details"), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(AppSizes.h16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            SizedBox(height: AppSizes.h4),
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(AppSizes.r4),
              child: CustomCachedNetworkImage(
                imagePath: model.urlToImage ?? "",
                height: AppSizes.h200,
                width: double.infinity,
              ),
            ),
            SizedBox(height: AppSizes.h12),
            Text(model.title, style: Theme.of(context).textTheme.displayLarge),
            SizedBox(height: AppSizes.h8),
          ],
        ),
      ),
    );
  }
}
