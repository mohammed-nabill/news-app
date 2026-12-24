import 'package:news_app/features/bookmark/data/bookmark_repository.dart';
import 'package:news_app/features/home/models/news_article_model.dart';

class InMemoryBookmarkRepository implements BookmarkRepository {
  final Map<String, NewsArticleModel> _bookmarks = {};

  @override
  Future<void> init() async {}

  @override
  List<NewsArticleModel> getBookmarks() => _bookmarks.values.toList();

  @override
  bool isBookmarked(String articleUrl) => _bookmarks.containsKey(articleUrl);

  @override
  Future<void> saveBookmark(NewsArticleModel article) async {
    _bookmarks[article.url] = article;
  }

  @override
  Future<void> removeBookmark(String articleUrl) async {
    _bookmarks.remove(articleUrl);
  }
}
