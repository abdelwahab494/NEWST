import 'package:newst/imports.dart';

class HomeController extends ChangeNotifier {
  final ApiService apiService = ApiService();
  List<ArticleModel> _everything = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<ArticleModel> get everything => _everything;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  HomeController() {
    getEverything();
  }

  Future<void> getEverything() async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final NewsModel everythingModel = await apiService.get(
        endPoint: ApiConfigs.everything,
        params: {"language": "fr"},
      );
      _everything = everythingModel.articles;
      _isLoading = false;
      _errorMessage = null;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }
}
