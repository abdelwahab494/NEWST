import 'package:http/http.dart' as http;
import 'package:newst/imports.dart';

class ApiServiceImp implements ApiService {
  @override
  Future<NewsModel> get({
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
      return NewsModel.fromMap(jsonDecode(response.body));
    } catch (e) {
      throw ServerFailure(message: "Failed To Load Data: $e");
    }
  }
}
