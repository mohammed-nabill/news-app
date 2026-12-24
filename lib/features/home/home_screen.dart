import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'components/categories_list.dart';
import 'components/top_headline.dart';
import 'components/trending_news.dart';
import 'cubit/home_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [TrendingNews(), CategoriesList(), TopHeadline()],
        ),
      ),
    );
  }
}
