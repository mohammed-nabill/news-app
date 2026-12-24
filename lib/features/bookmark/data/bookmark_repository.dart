import 'package:hive_ce_flutter/adapters.dart';
import 'package:news_app/features/home/models/news_article_model.dart';

/// Persists saved article snapshots in the local bookmarks box.
class BookmarkRepository {
  BookmarkRepository._internal();

  static final BookmarkRepository _instance = BookmarkRepository._internal();

  factory BookmarkRepository() => _instance;

  static const String _boxName = 'bookmarks';
  Box<NewsArticleModel>? _bookmarkBox;

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(NewsArticleModelAdapter().typeId)) {
      Hive.registerAdapter(NewsArticleModelAdapter());
    }

    _bookmarkBox = Hive.isBoxOpen(_boxName)
        ? Hive.box<NewsArticleModel>(_boxName)
        : await Hive.openBox<NewsArticleModel>(_boxName);
  }

  Box<NewsArticleModel> get _box {
    final box = _bookmarkBox;
    if (box == null) {
      throw StateError('BookmarkRepository has not been initialized.');
    }
    return box;
  }

  List<NewsArticleModel> getBookmarks() => _box.values.toList();

  bool isBookmarked(String articleUrl) => _box.containsKey(articleUrl);

  // Article URLs are stable keys, so saving the same article updates its snapshot.
  Future<void> saveBookmark(NewsArticleModel article) async {
    await _box.put(article.url, article);
  }

  Future<void> removeBookmark(String articleUrl) async {
    await _box.delete(articleUrl);
  }
}
