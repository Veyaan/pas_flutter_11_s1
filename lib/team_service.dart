import 'package:http/http.dart' as http;
import 'package:pas_flutter_11_s1/models/team_model.dart';

class TeamService {
  Future<List<Team>> getTeams() async {
    final url = Uri.parse(
      'https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final result = premierLeagueModelFromJson(response.body);
      return result.teams;
    } else {
      throw Exception('Failed to load teams');
    }
  }
}