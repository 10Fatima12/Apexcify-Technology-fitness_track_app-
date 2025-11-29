import 'package:get/get.dart';
import '../../../data/models/activity_model.dart';
import 'package:fitness_track_app/data/models/repository/activity_repository.dart';

class ActivityHistoryController extends GetxController {
  final ActivityRepository _repository = ActivityRepository();

  // List of all activities
  final RxList<ActivityModel> activities = <ActivityModel>[].obs;

  // Loading state
  final RxBool isLoading = false.obs;

  // Filter by category (chips)
  final RxString filterType = 'All'.obs;

  @override
  void onInit() {
    super.onInit();
    loadActivities();
  }

  // Load all activities from repository
  Future<void> loadActivities() async {
    try {
      isLoading.value = true;
      activities.value = await _repository.getAllActivities();
    } finally {
      isLoading.value = false;
    }
  }

  // Get activities filtered by category
  List<ActivityModel> get filteredActivities {
    var filtered = activities.toList();

    if (filterType.value != 'All') {
      filtered = filtered
          .where((activity) =>
      activity.type.toLowerCase().trim() ==
          filterType.value.toLowerCase().trim())
          .toList();
    }

    return filtered;
  }

  // Update filter type when user selects a chip
  void updateFilterType(String type) {
    filterType.value = type;
  }

  // Refresh data
  Future<void> refreshData() async {
    await loadActivities();
  }

  // Delete an activity
  Future<void> deleteActivity(int id) async {
    try {
      await _repository.deleteActivity(id);
      await loadActivities();
      Get.snackbar(
        'Success',
        'Activity deleted successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to delete activity',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Total statistics
  int get totalActivities => activities.length;
  int get totalSteps => activities.fold(0, (sum, a) => sum + a.steps);
  int get totalCalories => activities.fold(0, (sum, a) => sum + a.caloriesBurned);
  int get totalDuration => activities.fold(0, (sum, a) => sum + a.duration);
}
