import 'package:newst/imports.dart';

abstract class NewsRepo2 {
  Future<List<ArticleModel>> getEverything({
    Map<String, dynamic>? params,
    String? query = "news",
  });

  Future<List<ArticleModel>> getTopHeadlines({Map<String, dynamic>? params});
}
