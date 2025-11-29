import '../database/database_helper.dart';
import '../../../data/models/activity_model.dart';

class ActivityRepository {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  Future<int> addActivity(ActivityModel activity) async {
    return await _databaseHelper.insertActivity(activity);
  }

  Future<List<ActivityModel>> getAllActivities() async {
    return await _databaseHelper.getAllActivities();
  }

  Future<List<ActivityModel>> getActivitiesForDateRange(
      DateTime start,
      DateTime end,
      ) async {
    return await _databaseHelper.getActivitiesByDateRange(start, end);
  }

  Future<List<ActivityModel>> getTodayActivities() async {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);
    return await _databaseHelper.getActivitiesByDateRange(startOfDay, endOfDay);
  }

  Future<List<ActivityModel>> getWeekActivities() async {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final startDate = DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);
    final endDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
    return await _databaseHelper.getActivitiesByDateRange(startDate, endDate);
  }

  Future<int> updateActivity(ActivityModel activity) async {
    return await _databaseHelper.updateActivity(activity);
  }

  Future<int> deleteActivity(int id) async {
    return await _databaseHelper.deleteActivity(id);
  }
}