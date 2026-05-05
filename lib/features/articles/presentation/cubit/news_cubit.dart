import 'package:newst/imports.dart';

part 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  final GetEverythingNewsUsecase getEverythingNewsUsecase;
  final GetTopHeadlinesUsecase getTopHeadlinesUsecase;
  final GetSavedArticlesUsecase getSavedArticlesUsecase;
  final SaveArticleUsecase saveArticleUsecase;
  final UnSaveArticleUsecase unSaveArticleUsecase;

  NewsCubit({
    required this.getEverythingNewsUsecase,
    required this.getTopHeadlinesUsecase,
    required this.getSavedArticlesUsecase,
    required this.saveArticleUsecase,
    required this.unSaveArticleUsecase,
  }) : super(NewsInitial());

  Future<void> getNews({
    GetEverythingParams? everythingParams,
    GetTopHeadlinesParams? topHeadlinesParams,
     bool loadNews = true,
  }) async {
    emit(NewsLoading());

    if (!loadNews) {
      final savedArticlesResult = await getSavedArticlesUsecase(NoParams());

      savedArticlesResult.fold((failure) => emit(NewsError(failure.message)), (
        savedArticlesList,
      ) {
        emit(
          NewsLoaded(
            everythingList: [],
            topHeadlinesList: [],
            savedArticlesList: savedArticlesList,
          ),
        );
      });

      return;
    }

    final everythingResult = await getEverythingNewsUsecase(everythingParams);
    final topHeadlinesResult = await getTopHeadlinesUsecase(topHeadlinesParams);
    final savedArticlesResult = await getSavedArticlesUsecase(NoParams());

    everythingResult.fold((failure) => emit(NewsError(failure.message)), (
      everythingList,
    ) {
      topHeadlinesResult.fold((failure) => emit(NewsError(failure.message)), (
        topHeadlinesList,
      ) {
        savedArticlesResult.fold(
          (failure) => emit(NewsError(failure.message)),
          (savedArticlesList) {
            emit(
              NewsLoaded(
                everythingList: everythingList,
                topHeadlinesList: topHeadlinesList,
                savedArticlesList: savedArticlesList,
              ),
            );
          },
        );
      });
    });
  }

  Future<void> selectCategory(String category) async {
    if (state is! NewsLoaded) return;

    final curr = state as NewsLoaded;

    final categoryListResult = await getTopHeadlinesUsecase(
      GetTopHeadlinesParams(params: {"category": category}),
    );

    categoryListResult.fold(
      (failure) => emit(NewsError(failure.message)),
      (categoryList) => emit(
        curr.copyWith(
          selectedCategory: category,
          topHeadlinesList: categoryList,
        ),
      ),
    );
  }

  Future<void> toggleSave(ArticleEntity article) async {
    if (state is! NewsLoaded) return;

    final curr = state as NewsLoaded;

    if (curr.isSaved(article)) {
      final result = await unSaveArticleUsecase(UnSaveArticleParams(article));

      result.fold((failure) => emit(NewsError(failure.message)), (_) {
        final updatedSavedArticles = List<ArticleEntity>.from(
          curr.savedArticlesList,
        )..removeWhere((e) => e.urlToImage == article.urlToImage);

        emit(curr.copyWith(savedArticlesList: updatedSavedArticles));
      });
    } else {
      final result = await saveArticleUsecase(SaveArticleParams(article));

      result.fold((failure) => emit(NewsError(failure.message)), (_) {
        final updatedSavedArticles = List<ArticleEntity>.from(
          curr.savedArticlesList,
        )..add(article);

        emit(curr.copyWith(savedArticlesList: updatedSavedArticles));
      });
    }
  }

  Future<void> searchEverything(GetEverythingParams params) async {
    await Future.delayed(Duration(seconds: 1));

    final searchResult = await getEverythingNewsUsecase(params);

    searchResult.fold(
      (failure) => emit(NewsError(failure.message)),
      (searchList) => emit(NewsSearch(searchList)),
    );
  }
}
