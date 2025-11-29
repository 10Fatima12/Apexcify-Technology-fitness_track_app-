import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/routes/app_routes.dart';
import '../dashboard_controller.dart';

class RecentActivities extends GetView<DashboardController> {
  final ThemeData theme;
  const RecentActivities({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    if (controller.todayActivities.isEmpty) {
      return _buildEmptyActivities();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Recent Activities', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 0.5)),
            TextButton(
              onPressed: () => Get.toNamed(AppRoutes.activityHistory),
              style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), backgroundColor: Colors.white.withOpacity(0.1), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: const Row(
                children: [Text('View All', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)), SizedBox(width: 4), Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18)],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.todayActivities.take(3).length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final activity = controller.todayActivities[index];
            final activityIcon = _getActivityIcon(activity.type);
            final activityColor = _getActivityColor(activity.type);

            return Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.white.withOpacity(0.1), Colors.white.withOpacity(0.05)]),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                leading: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [activityColor, activityColor.withOpacity(0.7)]),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: activityColor.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 3))],
                  ),
                  child: Icon(activityIcon, color: Colors.white, size: 24),
                ),
                title: Text(activity.type, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16)),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text('${activity.duration} min • ${activity.caloriesBurned} kcal', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14)),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () async {
                    final id = activity.id;
                    if (id == null) return;
                    await controller.deleteActivity(id);
                  },
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildEmptyActivities() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Recent Activities', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 0.5)),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(40),
          decoration: BoxDecoration(
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.white.withOpacity(0.08), Colors.white.withOpacity(0.03)]),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
          ),
          child: Center(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(colors: [Colors.white.withOpacity(0.2), Colors.white.withOpacity(0.1)])),
                  child: Icon(Icons.fitness_center_rounded, size: 60, color: Colors.white.withOpacity(0.5)),
                ),
                const SizedBox(height: 20),
                const Text('No activities today', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 8),
                Text('Add your first activity to get started!', style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.6)), textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Color _getActivityColor(String type) {
    switch (type.toLowerCase()) {
      case 'running': return const Color(0xFF2196F3);
      case 'walking': return const Color(0xFF4CAF50);
      case 'cycling': return const Color(0xFFFF9800);
      case 'swimming': return const Color(0xFF00BCD4);
      case 'gym': return const Color(0xFF9C27B0);
      case 'yoga': return const Color(0xFFE91E63);
      default: return const Color(0xFF607D8B);
    }
  }

  IconData _getActivityIcon(String type) {
    switch (type.toLowerCase()) {
      case 'running': return Icons.directions_run;
      case 'walking': return Icons.directions_walk;
      case 'cycling': return Icons.directions_bike;
      case 'swimming': return Icons.pool;
      case 'gym': return Icons.fitness_center;
      case 'yoga': return Icons.self_improvement;
      default: return Icons.sports;
    }
  }
}
