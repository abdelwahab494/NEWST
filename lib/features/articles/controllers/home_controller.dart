// import 'package:newst/imports.dart';

// class HomeController extends ChangeNotifier with NotifyListnersMixin{
//   final NewsRepo2 newsRepo;

//   HomeController(this.newsRepo) {
//     getEverything();
//     getTopHeadlines();
//   }

//   List<ArticleModel> _everything = [];
//   List<ArticleModel> _topHeadlines = [];
//   String? _errorMessage;
//   RequestStatusEnum _everythingStatus = RequestStatusEnum.loaded;
//   RequestStatusEnum _topHeadlinesStatus = RequestStatusEnum.loaded;
//   final List<String> _categories = [
//     "general",
//     "business",
//     "entertainment",
//     "health",
//     "science",
//     "sports",
//     "technology",
//   ];
//   String? _selectedCategory = "general";

//   List<ArticleModel> get everything => _everything;
//   List<ArticleModel> get topHeadlines => _topHeadlines;
//   String? get errorMessage => _errorMessage;
//   RequestStatusEnum get everythingStatus => _everythingStatus;
//   RequestStatusEnum get topHeadlinesStatus => _topHeadlinesStatus;
//   List<String> get categories => _categories;
//   String? get selectedCategory => _selectedCategory;

//   set selectedCategory(String? value) {
//     _selectedCategory = value;
//     getTopHeadlines();
//     notifyListeners();
//   }

//   // @override
//   // void notifyListeners() {
//   //   if (_isDispose) return;
//   //   super.notifyListeners();
//   // }

//   // @override
//   // void dispose() {
//   //   _isDispose = true;
//   //   super.dispose();
//   // }

//   Future<void> getEverything() async {
//     try {
//       _everythingStatus = RequestStatusEnum.loading;
//       notifyListeners();

//       _everything = await newsRepo.getEverything(params: {"language": "en"});
//       _everythingStatus = RequestStatusEnum.loaded;
//     } catch (e) {
//       _everythingStatus = RequestStatusEnum.error;
//     }
//     notifyListeners();
//   }

//   Future<void> getTopHeadlines() async {
//     try {
//       _topHeadlinesStatus = RequestStatusEnum.loading;
//       notifyListeners();

//       _topHeadlines = await newsRepo.getTopHeadlines(
//         params: {"category": _selectedCategory},
//       );
//       _topHeadlinesStatus = RequestStatusEnum.loaded;
//     } catch (e) {
//       _topHeadlinesStatus = RequestStatusEnum.error;
//     }
//     notifyListeners();
//   }
// }
