import 'package:newst/imports.dart';

void newsInjection() {
  getIt.registerLazySingleton<ApiService>(() => ApiServiceImp());
  getIt.registerLazySingleton<Box<ArticleModel>>(() => HiveHelper.articleBox);

  getIt.registerLazySingleton<NewsRemoteDatasource>(
    () => NewsRemoteDatasourceImpl(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<NewsLocalDarasource>(
    () => NewsHiveDatasource(getIt<Box<ArticleModel>>()),
  );

  getIt.registerLazySingleton<NewsRepo>(
    () => NewsRepoImpl(
      remoteSource: getIt<NewsRemoteDatasource>(),
      localSource: getIt<NewsLocalDarasource>(),
    ),
  );

  getIt.registerLazySingleton(
    () => GetEverythingNewsUsecase(getIt<NewsRepo>()),
  );
  getIt.registerLazySingleton(() => GetTopHeadlinesUsecase(getIt<NewsRepo>()));
  getIt.registerLazySingleton(() => GetSavedArticlesUsecase(getIt<NewsRepo>()));
  getIt.registerLazySingleton(() => SaveArticleUsecase(getIt<NewsRepo>()));
  getIt.registerLazySingleton(() => UnSaveArticleUsecase(getIt<NewsRepo>()));

  getIt.registerFactory(
    () => NewsCubit(
      getEverythingNewsUsecase: getIt(),
      getTopHeadlinesUsecase: getIt(),
      getSavedArticlesUsecase: getIt(),
      saveArticleUsecase: getIt(),
      unSaveArticleUsecase: getIt(),
    ),
  );
}
