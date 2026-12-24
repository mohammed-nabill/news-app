part of 'home_cubit.dart';

class HomeState extends Equatable {
  final List<NewsArticleModel> newsTopHeadlineList;
  final List<NewsArticleModel> newsEverythingList;
  final String? errorMessage;
  final RequestStatusEnum everythingStatus;
  final RequestStatusEnum topHeadlineStatus;
  final String? selectedCategory;

  const HomeState({
    this.newsTopHeadlineList = const [],
    this.newsEverythingList = const [],
    this.errorMessage,
    this.everythingStatus = RequestStatusEnum.loading,
    this.topHeadlineStatus = RequestStatusEnum.loading,
    this.selectedCategory = "business",
  });

  HomeState copyWith({
    List<NewsArticleModel>? newsTopHeadlineList,
    List<NewsArticleModel>? newsEverythingList,
    String? errorMessage,
    RequestStatusEnum? everythingStatus,
    RequestStatusEnum? topHeadlineStatus,
    String? selectedCategory,
  }) {
    return HomeState(
      newsTopHeadlineList: newsTopHeadlineList ?? this.newsTopHeadlineList,
      newsEverythingList: newsEverythingList ?? this.newsEverythingList,
      errorMessage: errorMessage,
      everythingStatus: everythingStatus ?? this.everythingStatus,
      topHeadlineStatus: topHeadlineStatus ?? this.topHeadlineStatus,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }

  @override
  List<Object?> get props => [
    newsTopHeadlineList,
    newsEverythingList,
    errorMessage,
    everythingStatus,
    topHeadlineStatus,
    selectedCategory,
  ];
}
