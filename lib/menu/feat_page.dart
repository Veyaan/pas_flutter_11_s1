import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/team_controller.dart';

class Feat extends StatelessWidget {
  const Feat({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TeamController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('English Premier League Teams'),
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return ListView.builder(
          itemCount: controller.teams.length,
          itemBuilder: (context, index) {
            final team = controller.teams[index];

            return ListTile(
              leading: Image.network(
                team.strBadge,
                width: 50,
                height: 50,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.sports_soccer);
                },
              ),

              title: Text(team.strTeam),

              subtitle: Text(team.strStadium),
            );
          },
        );
      }),
    );
  }
}