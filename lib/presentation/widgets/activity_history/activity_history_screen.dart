import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'widgets/summary_stats_widget.dart';
import 'widgets/filter_chips_widget.dart';
import 'widgets/activity_list_widget.dart';
import 'activity_history_controller.dart';

class ActivityHistoryScreen extends GetView<ActivityHistoryController> {
  const ActivityHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Activity History')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              SummaryStatsWidget(controller: controller),
              FilterChipsWidget(controller: controller),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.40,
                child: ActivityListWidget(controller: controller),
              ),
            ],
          ),
        );
      }),
    );
  }
}
