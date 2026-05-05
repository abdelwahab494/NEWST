import 'package:newst/imports.dart';

abstract class NewsLocalDarasource {
  Future<void> saveArticle(ArticleModel article);

  Future<void> unSaveArticle(ArticleModel article);

  Future<List<ArticleModel>> getSavedArticles();
}

class NewsHiveDatasource implements NewsLocalDarasource {
  final Box<ArticleModel> box;

  const NewsHiveDatasource(this.box);

  @override
  Future<void> unSaveArticle(ArticleModel article) async {
    try {
      await box.delete(article.title);
    } catch (_) {
      throw CacheException();
    }
  }

  @override
  Future<List<ArticleModel>> getSavedArticles() async {
    try {
      return box.values.toList();
    } catch (_) {
      throw CacheException();
    }
  }

  @override
  Future<void> saveArticle(ArticleModel article) async {
    try {
      await box.put(article.title, article);
    } catch (_) {
      throw CacheException();
    }
  }
}
