import 'package:newst/imports.dart';

abstract class ApiService {
  Future<NewsModel> get({
    required String endPoint,
    String? q,
    Map<String, dynamic>? params,
  });
}
