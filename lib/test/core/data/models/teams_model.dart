// team.dart
import 'package:project3/core/data/models/team_model.dart';

class TeamsResponse {
  final List<Team> teams;
  TeamsResponse({required this.teams});

  factory TeamsResponse.fromJson(Map<String, dynamic> json) {
    var list = json['teams'] as List<dynamic>? ?? [];
    List<Team> teamsList = list
        .map((e) => Team.fromJson(e as Map<String, dynamic>))
        .toList();
    return TeamsResponse(teams: teamsList);
  }
}
