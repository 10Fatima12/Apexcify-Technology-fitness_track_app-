import 'package:get/get.dart';
import 'package:fitness_track_app/presentation/widgets/dashboard/dashboard_screen.dart';
import '../../../presentation/widgets/dashboard/dashboard_controller.dart';
import '../../../presentation/widgets/add_activity/add_activity_screen.dart';
import '../../../presentation/widgets/add_activity/add_activity_controller.dart';
import '../../../presentation/widgets/activity_history/activity_history_screen.dart';
import '../../../presentation/widgets/activity_history/activity_history_controller.dart';
import '../../../presentation/widgets/statistics/statistics_screen.dart';
import '../../../presentation/widgets/statistics/statistics_controller.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DashboardController>(() => DashboardController());
      }),
    ),
    GetPage(
      name: AppRoutes.addActivity,
      page: () => const AddActivityScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AddActivityController>(() => AddActivityController());
      }),
    ),
    GetPage(
      name: AppRoutes.activityHistory,
      page: () => const ActivityHistoryScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ActivityHistoryController>(() => ActivityHistoryController());
      }),
    ),
    GetPage(
      name: AppRoutes.statistics,
      page: () => const StatisticsScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<StatisticsController>(() => StatisticsController());
      }),
    ),
  ];
}