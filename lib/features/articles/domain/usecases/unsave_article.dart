import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class UnSaveArticleUsecase extends Usecase<Unit, UnSaveArticleParams> {
  final NewsRepo repo;

  UnSaveArticleUsecase(this.repo);

  @override
  Future<Either<Failure, Unit>> call(UnSaveArticleParams params) {
    return repo.unSaveArticle(params.article);
  }
}

class UnSaveArticleParams {
  final ArticleEntity article;

  UnSaveArticleParams(this.article);
}
