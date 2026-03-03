import 'package:newst/imports.dart';

class SearchFController extends ChangeNotifier with NotifyListnersMixin {
  final NewsRepo newsRepo;
  SearchFController(this.newsRepo);

  List<ArticleModel> _everything = [];
  RequestStatusEnum _everythingStatus = RequestStatusEnum.loaded;

  List<ArticleModel> get everything => _everything;
  RequestStatusEnum get everythingStatus => _everythingStatus;

  Future<void> getEverything(String query) async {
    try {
      _everythingStatus = RequestStatusEnum.loading;
      notifyListeners();

      _everything = await newsRepo.getEverything(
        params: {"language": "en"},
        query: query
      );
      _everythingStatus = RequestStatusEnum.loaded;
    } catch (e) {
      _everythingStatus = RequestStatusEnum.error;
    }
    notifyListeners();
  }
}
