import '../../../core/data_source/remote_data/api_config.dart';
import '../../../core/data_source/remote_data/api_services.dart';
import '../../features/home/models/news_article_model.dart';

class NewsRepository {
  final ApiServices apiServices = ApiServices();

  Future<List<NewsArticleModel>> getTopHeadline({String? category}) async {
    final result = await apiServices.get(
      ApiConfig.topHeadlines,
      params: {"country": "us", "category": category},
    );

    return _parseArticles(result);
  }

  Future<List<NewsArticleModel>> getEverything({String? query = "news"}) async {
    final result = await apiServices.get(
      ApiConfig.everything,
      params: {"q": query},
    );
    return _parseArticles(result);
  }

  List<NewsArticleModel> _parseArticles(Map<String, dynamic> result) {
    final articles = result['articles'];
    if (articles is! List) {
      throw const FormatException(
        'The news service response has no article list.',
      );
    }

    return articles.map((article) {
      if (article is! Map<String, dynamic>) {
        throw const FormatException(
          'The news service returned an invalid article.',
        );
      }
      return NewsArticleModel.fromMap(article);
    }).toList();
  }
}
