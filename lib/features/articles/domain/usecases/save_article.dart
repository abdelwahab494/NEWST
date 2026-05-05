import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class SaveArticleUsecase extends Usecase<Unit, SaveArticleParams> {
  final NewsRepo repo;

  SaveArticleUsecase(this.repo);

  @override
  Future<Either<Failure, Unit>> call(SaveArticleParams params) {
    return repo.saveArticle(params.article);
  }
}

class SaveArticleParams {
  final ArticleEntity article;

  SaveArticleParams(this.article);
}
