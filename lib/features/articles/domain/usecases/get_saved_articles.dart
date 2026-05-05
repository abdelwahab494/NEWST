import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class GetSavedArticlesUsecase extends Usecase<List<ArticleEntity>, NoParams> {
  final NewsRepo repo;

  GetSavedArticlesUsecase(this.repo);

  @override
  Future<Either<Failure, List<ArticleEntity>>> call(NoParams params) {
    return repo.getSavedArticles();
  }
}
