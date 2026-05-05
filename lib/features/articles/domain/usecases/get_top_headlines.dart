import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class GetTopHeadlinesUsecase
    extends Usecase<List<ArticleEntity>, GetTopHeadlinesParams?> {
  final NewsRepo repo;

  GetTopHeadlinesUsecase(this.repo);

  @override
  Future<Either<Failure, List<ArticleEntity>>> call(
    GetTopHeadlinesParams? params,
  ) {
    return repo.getTopHeadlines(params: params?.params);
  }
}

class GetTopHeadlinesParams {
  Map<String, dynamic>? params;

  GetTopHeadlinesParams({this.params});
}
