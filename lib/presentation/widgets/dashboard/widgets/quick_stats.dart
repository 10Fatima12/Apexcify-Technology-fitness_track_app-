import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/utils/app_constants.dart';
import '../../../../core/theme/utils/responsive_utils.dart';
import '../dashboard_controller.dart';
import '../../../widgets/stat_card.dart';

class QuickStats extends GetView<DashboardController> {
  final ThemeData theme;
  const QuickStats({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = ResponsiveUtils.getCrossAxisCount(context);
    final stats = [
      {
        'title': 'Steps',
        'value': '${controller.totalStepsToday.value}',
        'subtitle': 'Goal: ${AppConstants.dailyStepsGoal}',
        'icon': Icons.directions_walk_rounded,
        'gradient': [const Color(0xFF2196F3), const Color(0xFF1976D2)],
      },
      {
        'title': 'Calories',
        'value': '${controller.totalCaloriesToday.value}',
        'subtitle': 'kcal burned',
        'icon': Icons.local_fire_department_rounded,
        'gradient': [const Color(0xFFFF9800), const Color(0xFFF57C00)],
      },
      {
        'title': 'Duration',
        'value': '${controller.totalDurationToday.value}',
        'subtitle': 'minutes',
        'icon': Icons.timer_rounded,
        'gradient': [const Color(0xFF4CAF50), const Color(0xFF388E3C)],
      },
      {
        'title': 'Workouts',
        'value': '${controller.weeklyWorkouts.value}',
        'subtitle': 'this week',
        'icon': Icons.fitness_center_rounded,
        'gradient': [const Color(0xFF9C27B0), const Color(0xFF7B1FA2)],
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 16,
        crossAxisSpacing: 10,
        childAspectRatio: 1.2,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final stat = stats[index];
        return StatCard( // 👈 use reusable widget
          title: stat['title'] as String,
          value: stat['value'] as String,
          subtitle: stat['subtitle'] as String,
          icon: stat['icon'] as IconData,
          gradient: stat['gradient'] as List<Color>,
        );
      },
    );
  }
}
