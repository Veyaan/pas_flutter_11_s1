import 'package:get/get.dart';
import 'package:pas_flutter_11_s1/models/team_model.dart';
import 'package:pas_flutter_11_s1/team_service.dart';

class TeamController extends GetxController {
  final TeamService service = TeamService();

  var teams = <Team>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTeams();
  }

  Future<void> fetchTeams() async {
    try {
      isLoading.value = true;

      final result = await service.getTeams();
      teams.assignAll(result);
    } catch (e) {
      print(e);
    } finally {
      await Future.delayed(const Duration(seconds: 3));
      isLoading.value = false;
    }
  }
}