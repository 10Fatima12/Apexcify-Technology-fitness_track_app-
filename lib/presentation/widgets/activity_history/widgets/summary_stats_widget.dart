import 'package:flutter/material.dart';
import '../../../../core/theme/utils/responsive_utils.dart';
import '../../../../presentation/widgets/stat_card.dart';
import '../activity_history_controller.dart';

class SummaryStatsWidget extends StatelessWidget {
  final ActivityHistoryController controller;

  const SummaryStatsWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = ResponsiveUtils.getCrossAxisCount(context);

    return Container(
      padding: ResponsiveUtils.getScreenPadding(context),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.2,
        children: [
          StatCard(
            title: 'Total Activities',
            value: '${controller.totalActivities}',
            icon: Icons.fitness_center,
            gradient: [Colors.blue, Colors.blueAccent],
            subtitle: '',
          ),
          StatCard(
            title: 'Total Steps',
            value: '${controller.totalSteps}',
            icon: Icons.directions_walk,
            gradient: [Colors.green, Colors.lightGreen],
            subtitle: '',
          ),
          StatCard(
            title: 'Total Calories',
            value: '${controller.totalCalories}',
            icon: Icons.local_fire_department,
            gradient: [Colors.orange, Colors.deepOrange],
            subtitle: '',
          ),
          StatCard(
            title: 'Total Duration',
            value: '${controller.totalDuration}m',
            icon: Icons.timer,
            gradient: [Colors.purple, Colors.deepPurple],
            subtitle: '',
          ),
        ],
      ),
    );
  }
}
