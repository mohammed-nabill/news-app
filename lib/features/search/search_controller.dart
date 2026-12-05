import 'package:flutter/cupertino.dart';
import 'package:news_app/core/mixins/safe_notify_mixin.dart';

import '../../core/enums/request_status_enum.dart';
import '../../core/repos/news_repository.dart';
import '../home/models/news_article_model.dart';

class SearchScreenController with ChangeNotifier, SafeNotifyMixin {
  List<NewsArticleModel> newsEverythingList = [];
  String? errorMessage;
  RequestStatusEnum everythingStatus = RequestStatusEnum.loading;
  NewsRepository newsRepository = NewsRepository();
  TextEditingController searchController = TextEditingController();

  Future<void> getEverything() async {
    try {
      newsEverythingList = await newsRepository.getEverything(
        query: searchController.text,
      );
      everythingStatus = RequestStatusEnum.loaded;
      errorMessage = null;
    } catch (e) {
      everythingStatus = RequestStatusEnum.error;
      errorMessage = e.toString();
    }
    safeNotify();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
