import 'package:newst/imports.dart';

abstract interface class NewsRemoteDatasource {
  Future<List<ArticleModel>> getEverythingNews({
    Map<String, dynamic>? params,
    String? query,
  });

  Future<List<ArticleModel>> getTopHeadlines({Map<String, dynamic>? params});
}

class NewsRemoteDatasourceImpl implements NewsRemoteDatasource {
  final ApiService service;

  NewsRemoteDatasourceImpl(this.service);

  @override
  Future<List<ArticleModel>> getEverythingNews({
    Map<String, dynamic>? params,
    String? query,
  }) async {
    try {
      final NewsModel everythingModel = await service.get(
        endPoint: ApiConfigs.everything,
        params: params ?? {"language": "en"},
        q: query,
      );

      return everythingModel.articles;
    } catch (_) {
      throw ServerException();
    }
  }

  @override
  Future<List<ArticleModel>> getTopHeadlines({
    Map<String, dynamic>? params,
  }) async {
    try {
      final NewsModel topHeadlinesModel = await service.get(
        endPoint: ApiConfigs.topHeadlines,
        params: params ?? {"category": "business"},
      );

      return topHeadlinesModel.articles;
    } catch (_) {
      throw ServerException();
    }
  }
}
