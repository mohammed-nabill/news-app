import 'package:flutter/foundation.dart';
import 'package:news_app/core/mixins/safe_notify_mixin.dart';
import 'package:news_app/features/home/models/news_article_model.dart';

import 'data/bookmark_repository.dart';

/// Keeps the persisted bookmarks in sync with all screens using this feature.
class BookmarkController with ChangeNotifier, SafeNotifyMixin {
  BookmarkController({BookmarkRepository? repository})
    : _repository = repository ?? BookmarkRepository();

  final BookmarkRepository _repository;
  List<NewsArticleModel> _bookmarks = [];
  bool _isLoading = true;
  String? _errorMessage;

  /// Returns a read-only view so screens cannot mutate controller state directly.
  List<NewsArticleModel> get bookmarks => List.unmodifiable(_bookmarks);

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  bool isBookmarked(String articleUrl) =>
      _bookmarks.any((article) => article.url == articleUrl);

  Future<void> loadBookmarks() async {
    _isLoading = true;
    _errorMessage = null;
    safeNotify();

    try {
      _bookmarks = _repository.getBookmarks();
    } catch (error) {
      _errorMessage = error.toString();
    } finally {
      _isLoading = false;
      safeNotify();
    }
  }

  Future<void> toggleBookmark(NewsArticleModel article) async {
    try {
      if (isBookmarked(article.url)) {
        await _repository.removeBookmark(article.url);
        _bookmarks = _bookmarks
            .where((bookmark) => bookmark.url != article.url)
            .toList();
      } else {
        await _repository.saveBookmark(article);
        _bookmarks = [..._bookmarks, article];
      }
      _errorMessage = null;
    } catch (error) {
      _errorMessage = error.toString();
    }
    safeNotify();
  }
}
