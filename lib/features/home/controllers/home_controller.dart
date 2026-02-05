import 'package:newst/imports.dart';

class HomeController extends ChangeNotifier {
  final ApiService apiService = ApiService();
  List<ArticleModel> _everything = [];
  List<ArticleModel> _topHeadlines = [];
  String? _errorMessage;
  RequestStatusEnum _everythingStatus = RequestStatusEnum.loaded;
  RequestStatusEnum _topHeadlinesStatus = RequestStatusEnum.loaded;

  List<ArticleModel> get everything => _everything;
  List<ArticleModel> get topHeadlines => _topHeadlines;
  String? get errorMessage => _errorMessage;
  RequestStatusEnum get everythingStatus => _everythingStatus;
  RequestStatusEnum get topHeadlinesStatus => _topHeadlinesStatus;

  HomeController() {
    getEverything();
  }

  Future<void> getEverything() async {
    try {
      _everythingStatus = RequestStatusEnum.loading;
      notifyListeners();

      final NewsModel everythingModel = await apiService.get(
        endPoint: ApiConfigs.everything,
        params: {"language": "fr"},
      );
      _everything = everythingModel.articles
          .where(
            (element) =>
                element.urlToImage != "" && element.urlToImage.isNotEmpty,
          )
          .toList();
      _everythingStatus = RequestStatusEnum.loaded;
    } catch (e) {
      _everythingStatus = RequestStatusEnum.error;
    }
    notifyListeners();
  }

  Future<void> getTopHeadlines() async {
    try {
      _topHeadlinesStatus = RequestStatusEnum.loading;
      notifyListeners();

      final NewsModel topHeadlinesModel = await apiService.get(
        endPoint: ApiConfigs.topHeadlines,
      );
      _topHeadlines = topHeadlinesModel.articles
          .where(
            (element) =>
                element.urlToImage != "" && element.urlToImage.isNotEmpty,
          )
          .toList();
      _topHeadlinesStatus = RequestStatusEnum.loaded;
    } catch (e) {
      _topHeadlinesStatus = RequestStatusEnum.error;
    }
    notifyListeners();
  }
}
