import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/enums/request_status_enum.dart';
import '../../../core/repos/news_repository.dart';
import '../models/news_article_model.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeState()) {
    _getTopHeadline();
    _getEverything();
  }

  NewsRepository newsRepository = NewsRepository();

  Future<void> _getTopHeadline({String? category = "general"}) async {
    try {
      emit(state.copyWith(topHeadlineStatus: RequestStatusEnum.loading));
      final List<NewsArticleModel> articles = await newsRepository
          .getTopHeadline(category: category);
      emit(
        state.copyWith(
          newsTopHeadlineList: articles,
          topHeadlineStatus: RequestStatusEnum.loaded,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          topHeadlineStatus: RequestStatusEnum.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _getEverything() async {
    try {
      final List<NewsArticleModel> articles = await newsRepository
          .getEverything();
      emit(
        state.copyWith(
          newsEverythingList: articles,
          everythingStatus: RequestStatusEnum.loaded,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          everythingStatus: RequestStatusEnum.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void updateSelectedCategory(String category) {
    emit(state.copyWith(selectedCategory: category));
    _getTopHeadline(category: state.selectedCategory);
  }
}
