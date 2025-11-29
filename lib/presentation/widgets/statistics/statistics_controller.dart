import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../data/models/activity_model.dart';
import '../../../data/models/repository/activity_repository.dart';

class StatisticsController extends GetxController {
  final ActivityRepository _repository = ActivityRepository();

  final RxList<ActivityModel> weekActivities = <ActivityModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString selectedPeriod = 'Week'.obs;

  @override
  void onInit() {
    super.onInit();
    loadStatistics();
  }

  Future<void> loadStatistics() async {
    try {
      isLoading.value = true;
      weekActivities.value = await _repository.getWeekActivities();
    } finally {
      isLoading.value = false;
    }
  }

  List<FlSpot> get stepsChartData {
    final data = <FlSpot>[];
    final now = DateTime.now();

    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final dayActivities = weekActivities.where((activity) {
        return activity.date.day == date.day &&
            activity.date.month == date.month &&
            activity.date.year == date.year;
      });

      final totalSteps = dayActivities.fold<int>(
        0,
            (sum, activity) => sum + activity.steps,
      );

      data.add(FlSpot((6 - i).toDouble(), totalSteps.toDouble()));
    }

    return data;
  }

  List<FlSpot> get caloriesChartData {
    final data = <FlSpot>[];
    final now = DateTime.now();

    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final dayActivities = weekActivities.where((activity) {
        return activity.date.day == date.day &&
            activity.date.month == date.month &&
            activity.date.year == date.year;
      });

      final totalCalories = dayActivities.fold<int>(
        0,
            (sum, activity) => sum + activity.caloriesBurned,
      );

      data.add(FlSpot((6 - i).toDouble(), totalCalories.toDouble()));
    }

    return data;
  }

  List<BarChartGroupData> get activityTypeChartData {
    final typeMap = <String, int>{};

    for (var activity in weekActivities) {
      typeMap[activity.type] = (typeMap[activity.type] ?? 0) + 1;
    }

    final data = <BarChartGroupData>[];
    int index = 0;

    typeMap.forEach((type, count) {
      data.add(
        BarChartGroupData(
          x: index++,
          barRods: [
            BarChartRodData(
              toY: count.toDouble(),
              width: 20,
              color:   Color(0xFF000000),
              borderRadius: BorderRadius.circular(4),
            ),
          ],
        ),
      );
    });

    return data;
  }

  List<String> get activityTypeLabels {
    final typeMap = <String, int>{};

    for (var activity in weekActivities) {
      typeMap[activity.type] = (typeMap[activity.type] ?? 0) + 1;
    }

    return typeMap.keys.toList();
  }

  int get averageStepsPerDay {
    if (weekActivities.isEmpty) return 0;
    final totalSteps = weekActivities.fold<int>(
      0,
          (sum, activity) => sum + activity.steps,
    );
    return totalSteps ~/ 7;
  }

  int get averageCaloriesPerDay {
    if (weekActivities.isEmpty) return 0;
    final totalCalories = weekActivities.fold<int>(
      0,
          (sum, activity) => sum + activity.caloriesBurned,
    );
    return totalCalories ~/ 7;
  }

  int get averageDurationPerDay {
    if (weekActivities.isEmpty) return 0;
    final totalDuration = weekActivities.fold<int>(
      0,
          (sum, activity) => sum + activity.duration,
    );
    return totalDuration ~/ 7;
  }
}