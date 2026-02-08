import 'package:http/http.dart' as http;
import 'package:newst/imports.dart';

class ApiService {
  //   Future<void> getEverything() async {
  //   var urlForeverything = Uri.https("newsapi.org", "v2/everything", {
  //     "apiKey": "ef6715b03cd948eab59d4cbb91a8cb3d",
  //     "q": "all",
  //   });
  //   final http.Response response = await http.get(urlForeverything);
  //   print(response.statusCode);
  //   final NewsModel everything = NewsModel.fromJson(jsonDecode(response.body));
  //   setState(() {
  //     everythingList = everything.articles;
  //   });
  // }

  // Future<void> getTopHeadlines() async {
  //   var urlForTopHeadlines = Uri.https("newsapi.org", "v2/top-headlines", {
  //     "apiKey": "ef6715b03cd948eab59d4cbb91a8cb3d",
  //     "country": "us",
  //     "category": "business",
  //   });
  //   final http.Response response = await http.get(urlForTopHeadlines);
  //   final NewsModel topHeadlines = NewsModel.fromJson(
  //     jsonDecode(response.body),
  //   );
  //   setState(() {
  //     topHeadlinesList = topHeadlines.articles;
  //   });
  // }

  Future<NewsModel>   get({
    required String endPoint,
    String? q,
    Map<String, dynamic>? params,
  }) async {
    try {
      var url = Uri.https(ApiConfigs.baseUrl, "v2/$endPoint", {
        "apiKey": ApiConfigs.apiKey,
        "q": q ?? "all",
        ...?params,
      });
      final http.Response response = await http.get(url);
      return NewsModel.fromJson(jsonDecode(response.body));
    } catch (e) {
      throw Exception("Failed To Load Data: $e");
    }
  }
}
