import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

abstract class NewsRepo {
  Future<Either<Failure, List<ArticleEntity>>> getEverythingNews({
    Map<String, dynamic>? params,
    String? query,
  });

  Future<Either<Failure, List<ArticleEntity>>> getTopHeadlines({
    Map<String, dynamic>? params,
  });

  Future<Either<Failure, Unit>> saveArticle(ArticleEntity article);

  Future<Either<Failure, Unit>> unSaveArticle(ArticleEntity article);

  Future<Either<Failure, List<ArticleEntity>>> getSavedArticles();
}
