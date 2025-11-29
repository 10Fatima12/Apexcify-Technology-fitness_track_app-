import 'package:get/get.dart';
import '../../../data/models/activity_model.dart';
import '../../../data/models/repository/activity_repository.dart';
import '../../../core/theme/utils/app_constants.dart';

class DashboardController extends GetxController {
  final ActivityRepository _repository = ActivityRepository();

  final RxList<ActivityModel> todayActivities = <ActivityModel>[].obs;
  final RxList<ActivityModel> weekActivities = <ActivityModel>[].obs;
  final RxBool isLoading = false.obs;

  final RxInt totalStepsToday = 0.obs;
  final RxInt totalCaloriesToday = 0.obs;
  final RxInt totalDurationToday = 0.obs;
  final RxInt weeklyWorkouts = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadDashboardData();
  }

  Future<void> loadDashboardData() async {
    try {
      isLoading.value = true;
      await Future.wait([
        loadTodayActivities(),
        loadWeekActivities(),
      ]);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadTodayActivities() async {
    todayActivities.value = await _repository.getTodayActivities();
    calculateTodayStats();
  }

  Future<void> loadWeekActivities() async {
    weekActivities.value = await _repository.getWeekActivities();
    calculateWeekStats();
  }

  void calculateTodayStats() {
    totalStepsToday.value =
        todayActivities.fold(0, (sum, activity) => sum + activity.steps);
    totalCaloriesToday.value =
        todayActivities.fold(0, (sum, activity) => sum + activity.caloriesBurned);
    totalDurationToday.value =
        todayActivities.fold(0, (sum, activity) => sum + activity.duration);
  }

  void calculateWeekStats() {
    weeklyWorkouts.value = weekActivities.length;
  }

  double get stepsProgress =>
      (totalStepsToday.value / AppConstants.dailyStepsGoal).clamp(0.0, 1.0);

  double get caloriesProgress =>
      (totalCaloriesToday.value / AppConstants.dailyCaloriesGoal).clamp(0.0, 1.0);

  double get workoutsProgress =>
      (weeklyWorkouts.value / AppConstants.weeklyWorkoutGoal).clamp(0.0, 1.0);

  Future<void> refreshData() async {
    await loadDashboardData();
  }

  // ✅ Delete function must be inside controller
  Future<void> deleteActivity(int id) async {
    try {
      isLoading.value = true;
      await _repository.deleteActivity(id);
      await loadDashboardData(); // refresh list after deletion
    } finally {
      isLoading.value = false;
    }
  }
}
