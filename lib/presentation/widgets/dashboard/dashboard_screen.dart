import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/routes/app_routes.dart';
import '../../../core/theme/utils/app_constants.dart';
import '../../../core/theme/utils/responsive_utils.dart';
import 'dashboard_controller.dart';
import 'widgets/animated_header.dart';
import 'widgets/quick_stats.dart';
import 'widgets/goals_section.dart';
import 'widgets/recent_activities.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final padding = ResponsiveUtils.getScreenPadding(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Fitness Tracker', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, letterSpacing: 0.5)),
        actions: [
          _buildAppBarButton(Icons.bar_chart_rounded, AppRoutes.statistics),
          _buildAppBarButton(Icons.history_rounded, AppRoutes.activityHistory),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return _buildLoading();
        }

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.black, Colors.grey.shade900, Colors.black],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
          child: RefreshIndicator(
            onRefresh: controller.refreshData,
            color: Colors.white,
            backgroundColor: Colors.black,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: padding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: size.height * 0.12),
                  AnimatedHeader(theme: theme),
                  QuickStats(theme: theme),
                  const SizedBox(height: 32),
                  GoalsSection(theme: theme),
                  const SizedBox(height: 32),
                  RecentActivities(theme: theme),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        );
      }),
      floatingActionButton: _buildAddActivityButton(),
    );
  }

  Widget _buildAppBarButton(IconData icon, String route) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: IconButton(icon: Icon(icon, size: 28), onPressed: () => Get.toNamed(route)),
    );
  }

  Widget _buildLoading() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.black, Colors.grey.shade900]),
      ),
      child: const Center(child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3)),
    );
  }

  Widget _buildAddActivityButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF303030), Color(0xFF000000)]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.white.withValues(alpha: 0.3), blurRadius: 20, spreadRadius: 2)],
      ),
      child: FloatingActionButton.extended(
        onPressed: () async {
          await Get.toNamed(AppRoutes.addActivity);
          controller.refreshData();
        },
        icon: const Icon(Icons.add_rounded, size: 28),
        label: const Text('Add Activity', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
    );
  }
}
