import 'package:newst/imports.dart';

class NewsModel {
  final String status;
  final int totalResults;
  final List<ArticleModel> articles;

  NewsModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });

  factory NewsModel.fromMap(Map<String, dynamic> map) => NewsModel(
    status: map["status"],
    totalResults: map["totalResults"],
    articles: List<ArticleModel>.from(
      map["articles"].map((x) => ArticleModel.fromMap(x)),
    ),
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "totalResults": totalResults,
    "articles": List<dynamic>.from(articles.map((x) => x.toMap())),
  };
}
