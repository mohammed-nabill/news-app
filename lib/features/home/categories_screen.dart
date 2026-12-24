import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/home/cubit/home_cubit.dart';

import '../../core/constants/app_sizes.dart';
import 'components/categories_list.dart';
import 'components/news_item.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Categories"), centerTitle: true),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: AppSizes.w16,
                  bottom: AppSizes.h16,
                  top: AppSizes.h20,
                ),
                child: SizedBox(
                  height: AppSizes.h40,
                  child: ListView.separated(
                    itemCount: categories.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      state.selectedCategory;
                      return GestureDetector(
                        onTap: () {
                          context.read<HomeCubit>().updateSelectedCategory(
                            categories[index],
                          );
                        },
                        child: IntrinsicWidth(
                          child: Column(
                            children: [
                              Text(
                                categories[index][0].toUpperCase() +
                                    categories[index].substring(1),
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(color: Color(0xFF363636)),
                              ),
                              if (state.selectedCategory ==
                                  categories[index]) ...[
                                SizedBox(height: AppSizes.h6),
                                Container(
                                  height: AppSizes.h2,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(width: AppSizes.w12);
                    },
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: state.newsTopHeadlineList.length,
                  itemBuilder: (BuildContext context, int index) {
                    final model = state.newsTopHeadlineList[index];
                    return NewsItem(model: model);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
