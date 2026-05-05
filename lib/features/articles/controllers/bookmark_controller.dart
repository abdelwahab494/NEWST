// import 'package:newst/imports.dart';

// class BookmarkController extends ChangeNotifier with NotifyListnersMixin{
//   final List<ArticleModel> _bookmarks = [];

//   List<ArticleModel> get bookmart => _bookmarks;
//   bool isMarked(ArticleModel article) => _bookmarks.contains(article);

//   void addBookmark(ArticleModel article) {
//     if (isMarked(article)) {
//       _bookmarks.removeWhere((element) => element == article);
//     } else {
//       _bookmarks.add(article);
//     }
//     notifyListeners();
//   }
// }
