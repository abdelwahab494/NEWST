import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class NewsRepoImpl implements NewsRepo {
  final NewsRemoteDatasource remoteSource;
  final NewsLocalDarasource localSource;

  NewsRepoImpl({required this.remoteSource, required this.localSource});

  @override
  Future<Either<Failure, List<ArticleEntity>>> getEverythingNews({
    Map<String, dynamic>? params,
    String? query,
  }) async {
    try {
      final List<ArticleModel> articlesModels = await remoteSource
          .getEverythingNews(params: params, query: query);
      return Right(articlesModels.map((a) => a.toEntity()).toList());
    } on ServerException {
      return Left(ServerFailure(message: "Failed To Fetch News"));
    } catch (e) {
      return Left(UnExpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ArticleEntity>>> getTopHeadlines({
    Map<String, dynamic>? params,
  }) async {
    try {
      final List<ArticleModel> articlesModels = await remoteSource
          .getTopHeadlines(params: params);
      return Right(articlesModels.map((a) => a.toEntity()).toList());
    } on ServerException {
      return Left(ServerFailure(message: "Failed To Fetch News"));
    } catch (e) {
      return Left(UnExpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveArticle(ArticleEntity article) async {
    try {
      final ArticleModel model = ArticleModel.fromEntity(article);
      await localSource.saveArticle(model);
      return Right(unit);
    } on CacheException {
      return Left(CacheFailure(message: "Failed To Save Article"));
    } catch (e) {
      return Left(UnExpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> unSaveArticle(ArticleEntity article) async {
    try {
      final ArticleModel model = ArticleModel.fromEntity(article);
      await localSource.unSaveArticle(model);
      return Right(unit);
    } on CacheException {
      return Left(CacheFailure(message: "Failed To Unsave Article"));
    } catch (e) {
      return Left(UnExpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ArticleEntity>>> getSavedArticles() async {
    try {
      final articlesModels = await localSource.getSavedArticles();
      return Right(articlesModels.map((a) => a.toEntity()).toList());
    } on CacheException {
      return Left(CacheFailure(message: "Failed To Get Saved Articles"));
    } catch (e) {
      return Left(UnExpectedFailure(message: e.toString()));
    }
  }
}
