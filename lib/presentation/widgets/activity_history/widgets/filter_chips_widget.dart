import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/utils/app_constants.dart';
import '../activity_history_controller.dart';

class FilterChipsWidget extends StatelessWidget {
  final ActivityHistoryController controller;

  const FilterChipsWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final filters = ['All', ...AppConstants.activityTypes];
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      height: 50,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = filters[index];
          return Obx(() {
            final isSelected = controller.filterType.value == filter;
            return FilterChip(
              label: Text(filter),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) controller.updateFilterType(filter);
              },
              selectedColor: theme.colorScheme.primary,
              labelStyle: TextStyle(
                color: isSelected
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurface,
              ),
            );
          });
        },
      ),
    );
  }
}
