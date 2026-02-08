import 'package:newst/imports.dart';

class HomeController extends ChangeNotifier {
  final ApiService apiService = ApiService();
  List<ArticleModel> _everything = [];
  List<ArticleModel> _topHeadlines = [];
  String? _errorMessage;
  RequestStatusEnum _everythingStatus = RequestStatusEnum.loaded;
  RequestStatusEnum _topHeadlinesStatus = RequestStatusEnum.loaded;
  final List<String> _categories = [
    "general",
    "business",
    "entertainment",
    "health",
    "science",
    "sports",
    "technology",
  ];
  String? _selectedCategory = "general";

  List<ArticleModel> get everything => _everything;
  List<ArticleModel> get topHeadlines => _topHeadlines;
  String? get errorMessage => _errorMessage;
  RequestStatusEnum get everythingStatus => _everythingStatus;
  RequestStatusEnum get topHeadlinesStatus => _topHeadlinesStatus;
  List<String> get categories => _categories;
  String? get selectedCategory => _selectedCategory;

  set selectedCategory(String? value) {
    _selectedCategory = value;
    getTopHeadlines();
    notifyListeners();
  }

  HomeController() {
    getEverything();
    getTopHeadlines();
  }

  Future<void> getEverything() async {
    try {
      _everythingStatus = RequestStatusEnum.loading;
      notifyListeners();

      final NewsModel everythingModel = await apiService.get(
        endPoint: ApiConfigs.everything,
        params: {"language": "en"},
      );
      _everything = everythingModel.articles;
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
        params: {"category": _selectedCategory},
      );
      _topHeadlines = topHeadlinesModel.articles;
      _topHeadlinesStatus = RequestStatusEnum.loaded;
    } catch (e) {
      _topHeadlinesStatus = RequestStatusEnum.error;
    }
    notifyListeners();
  }
}
