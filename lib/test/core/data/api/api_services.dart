import 'package:dio/dio.dart';
import 'package:newst/test/core/data/models/team_model.dart';
import 'package:newst/test/core/data/models/teams_model.dart';

class ApiServices {
  final Dio dio = Dio();

  Future<List<Team>> getDate() async {
    final Response response = await dio.get(
      "https://www.thesportsdb.com/api/v1/json/3/search_all_teams.php?l=English%20Premier%20League",
    );

    final data = response.data;
    final TeamsResponse model = TeamsResponse.fromJson(data);
    return model.teams;
  }
}
