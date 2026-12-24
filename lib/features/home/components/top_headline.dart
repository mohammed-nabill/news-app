import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/enums/request_status_enum.dart';
import 'package:news_app/features/home/components/top_headline_shimmer.dart';
import 'package:news_app/features/home/cubit/home_cubit.dart';

import 'news_item.dart';

class TopHeadline extends StatelessWidget {
  const TopHeadline({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        switch (state.topHeadlineStatus) {
          case RequestStatusEnum.loading:
            return TopHeadlineShimmer();
          case RequestStatusEnum.error:
            return SliverToBoxAdapter(
              child: Center(
                child: Text(state.errorMessage ?? 'Unable to load headlines.'),
              ),
            );
          case RequestStatusEnum.loaded:
            return SliverList.builder(
              itemCount: state.newsTopHeadlineList.length,
              itemBuilder: (BuildContext context, int index) {
                final model = state.newsTopHeadlineList[index];
                return NewsItem(model: model);
              },
            );
        }
      },
    );
  }
}
