import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../activity_history_controller.dart';

class ActivityListWidget extends StatelessWidget {
  final ActivityHistoryController controller;

  const ActivityListWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Obx(() {
      final filteredActivities = controller.filteredActivities;

      if (filteredActivities.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.inbox, size: 64,
                  color: theme.colorScheme.secondary.withOpacity(0.3)),
              const SizedBox(height: 16),
              Text('No activities found', style: theme.textTheme.bodyLarge),
            ],
          ),
        );
      }

      return ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: filteredActivities.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final activity = filteredActivities[index];

          return Dismissible(
            key: Key(activity.id.toString()),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            confirmDismiss: (direction) async {
              return await Get.dialog<bool>(
                AlertDialog(
                  title: const Text('Delete Activity'),
                  content: const Text(
                      'Are you sure you want to delete this activity?'),
                  actions: [
                    TextButton(
                        onPressed: () => Get.back(result: false),
                        child: const Text('Cancel')),
                    TextButton(
                        onPressed: () => Get.back(result: true),
                        child: const Text('Delete')),
                  ],
                ),
              ) ??
                  false;
            },
            onDismissed: (direction) {
              controller.deleteActivity(activity.id!);
            },
            child: Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                  theme.colorScheme.primary.withOpacity(0.1),
                  child: Icon(_getActivityIcon(activity.type),
                      color: theme.colorScheme.primary),
                ),
                title: Text(activity.type,
                    style: theme.textTheme.titleMedium),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(DateFormat('MMM dd, yyyy - HH:mm')
                        .format(activity.date)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.directions_walk,
                            size: 14,
                            color: theme.colorScheme.secondary),
                        const SizedBox(width: 4),
                        Text('${activity.steps} steps'),
                        const SizedBox(width: 16),
                        Icon(Icons.timer,
                            size: 14,
                            color: theme.colorScheme.secondary),
                        const SizedBox(width: 4),
                        Text('${activity.duration} min'),
                      ],
                    ),
                  ],
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('${activity.caloriesBurned}',
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    Text('kcal', style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
            ),
          );
        },
      );
    });
  }

  IconData _getActivityIcon(String type) {
    switch (type.toLowerCase()) {
      case 'running':
        return Icons.directions_run;
      case 'walking':
        return Icons.directions_walk;
      case 'cycling':
        return Icons.directions_bike;
      case 'swimming':
        return Icons.pool;
      case 'gym':
        return Icons.fitness_center;
      case 'yoga':
        return Icons.self_improvement;
      default:
        return Icons.sports;
    }
  }
}
