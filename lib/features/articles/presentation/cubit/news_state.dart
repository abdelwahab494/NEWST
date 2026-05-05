// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'news_cubit.dart';

sealed class NewsState extends Equatable {
  const NewsState();

  @override
  List<Object> get props => [];
}

final class NewsInitial extends NewsState {}

final class NewsLoading extends NewsState {}

final class NewsLoaded extends NewsState {
  final List<ArticleEntity> everythingList;
  final List<ArticleEntity> topHeadlinesList;
  final List<ArticleEntity> savedArticlesList;
  final List<ArticleEntity>? searchList;
  final String selectedCategory;
  bool isSaved(ArticleEntity article) =>
      savedArticlesList.any((a) => a.url == article.url);
  List<String> get categories => [
    "business",
    "entertainment",
    "health",
    "science",
    "sports",
    "technology",
  ];

  const NewsLoaded({
    required this.everythingList,
    required this.topHeadlinesList,
    required this.savedArticlesList,
    this.searchList,
    this.selectedCategory = "business",
  });

  NewsLoaded copyWith({
    List<ArticleEntity>? everythingList,
    List<ArticleEntity>? topHeadlinesList,
    List<ArticleEntity>? savedArticlesList,
    List<ArticleEntity>? searchList,
    String? selectedCategory,
  }) {
    return NewsLoaded(
      everythingList: everythingList ?? this.everythingList,
      topHeadlinesList: topHeadlinesList ?? this.topHeadlinesList,
      savedArticlesList: savedArticlesList ?? this.savedArticlesList,
      searchList: searchList ?? this.searchList,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }

  @override
  List<Object> get props => [
    everythingList,
    topHeadlinesList,
    savedArticlesList,
    selectedCategory,
  ];
}

final class NewsSuccess extends NewsState {
  final String message;

  const NewsSuccess(this.message);

  @override
  List<Object> get props => [message];
}

final class NewsError extends NewsState {
  final String? message;

  const NewsError(this.message);
}
