import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/utils/app_constants.dart';
import '../dashboard_controller.dart';

class GoalsSection extends GetView<DashboardController> {
  final ThemeData theme;
  const GoalsSection({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Daily Goals', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 0.5)),
        const SizedBox(height: 20),
        _buildEnhancedProgress('Steps Goal', controller.totalStepsToday.value, AppConstants.dailyStepsGoal, 'steps', Icons.directions_walk_rounded, const Color(0xFF2196F3)),
        const SizedBox(height: 16),
        _buildEnhancedProgress('Calories Goal', controller.totalCaloriesToday.value, AppConstants.dailyCaloriesGoal, 'kcal', Icons.local_fire_department_rounded, const Color(0xFFFF9800)),
        const SizedBox(height: 16),
        _buildEnhancedProgress('Weekly Workouts', controller.weeklyWorkouts.value, AppConstants.weeklyWorkoutGoal, 'workouts', Icons.fitness_center_rounded, const Color(0xFF9C27B0)),
      ],
    );
  }

  Widget _buildEnhancedProgress(String title, int currentValue, int goalValue, String unit, IconData icon, Color color) {
    final progress = goalValue > 0 ? (currentValue / goalValue).clamp(0.0, 1.0) : 0.0;
    final percentage = (progress * 100).toInt();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.white.withOpacity(0.1), Colors.white.withOpacity(0.05)]),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [color, color.withOpacity(0.7)]),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: color.withOpacity(0.5), blurRadius: 8, offset: const Offset(0, 3))],
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
                    const SizedBox(height: 4),
                    Text('$currentValue / $goalValue $unit', style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.7))),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [color.withOpacity(0.3), color.withOpacity(0.1)]),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('$percentage%', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Stack(
            children: [
              Container(height: 12, decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(10))),
              FractionallySizedBox(
                widthFactor: progress,
                child: Container(
                  height: 12,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [color, color.withOpacity(0.7)]),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [BoxShadow(color: color.withOpacity(0.5), blurRadius: 8, offset: const Offset(0, 2))],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
