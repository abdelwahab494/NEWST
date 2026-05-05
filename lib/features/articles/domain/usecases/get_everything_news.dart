import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class GetEverythingNewsUsecase
    extends Usecase<List<ArticleEntity>, GetEverythingParams?> {
  final NewsRepo repo;

  GetEverythingNewsUsecase(this.repo);

  @override
  Future<Either<Failure, List<ArticleEntity>>> call(
    GetEverythingParams? params,
  ) {
    return repo.getEverythingNews(params: params?.params, query: params?.query);
  }
}

class GetEverythingParams {
  Map<String, dynamic>? params;
  String? query;

  GetEverythingParams({this.params, this.query});
}
