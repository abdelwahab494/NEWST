import 'package:newst/imports.dart';

class NewsRepoImpl2 implements NewsRepo2 {
  final ApiService apiService;

  NewsRepoImpl2(this.apiService);

  @override
  Future<List<ArticleModel>> getEverything({
    Map<String, dynamic>? params,
    String? query,
  }) async {
    final NewsModel everythingModel = await apiService.get(
      endPoint: ApiConfigs.everything,
      params: params ?? {"language": "en"},
      q: query,
    );

    return everythingModel.articles;
  }

  @override
  Future<List<ArticleModel>> getTopHeadlines({
    Map<String, dynamic>? params,
  }) async {
    final NewsModel topHeadlinesModel = await apiService.get(
      endPoint: ApiConfigs.topHeadlines,
      params: params ?? {"category": "general"},
    );

    return topHeadlinesModel.articles;
  }
}
