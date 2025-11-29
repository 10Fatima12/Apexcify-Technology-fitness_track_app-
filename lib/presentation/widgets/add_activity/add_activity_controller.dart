import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/activity_model.dart';
import '../../../data/models/repository/activity_repository.dart';
import '../../../core/theme/utils/app_constants.dart';

class AddActivityController extends GetxController {
  final ActivityRepository _repository = ActivityRepository();

  final formKey = GlobalKey<FormState>();
  final typeController = TextEditingController();
  final stepsController = TextEditingController(text: '0');
  final durationController = TextEditingController();
  final caloriesController = TextEditingController();
  final notesController = TextEditingController();
  final dateController = TextEditingController();

  final Rx<DateTime> selectedDate = DateTime.now().obs;
  final RxString selectedType = 'Running'.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    typeController.text = selectedType.value;
    _updateDateController();
  }

  @override
  void onClose() {
    typeController.dispose();
    stepsController.dispose();
    durationController.dispose();
    caloriesController.dispose();
    notesController.dispose();
    dateController.dispose();
    super.onClose();
  }

  void updateSelectedType(String type) {
    selectedType.value = type;
    typeController.text = type;
  }

  void updateSelectedDate(DateTime date) {
    selectedDate.value = date;
    _updateDateController();
  }

  void _updateDateController() {
    final formattedDate =
        '${selectedDate.value.day}/${selectedDate.value.month}/${selectedDate.value.year}';
    dateController.text = formattedDate;
  }

  Future<void> selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      updateSelectedDate(picked);
    }
  }

  String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }
    return null;
  }

  String? validateNumber(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }
    if (int.tryParse(value) == null) {
      return 'Please enter a valid number';
    }
    if (int.parse(value) < 0) {
      return '$fieldName cannot be negative';
    }
    return null;
  }

  Future<void> saveActivity() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      isLoading.value = true;

      final activity = ActivityModel(
        type: selectedType.value,
        steps: int.parse(stepsController.text),
        duration: int.parse(durationController.text),
        caloriesBurned: int.parse(caloriesController.text),
        date: DateTime(
          selectedDate.value.year,
          selectedDate.value.month,
          selectedDate.value.day,
          DateTime.now().hour,
          DateTime.now().minute,
        ),
        notes: notesController.text.isNotEmpty ? notesController.text : null,
      );

      await _repository.addActivity(activity);

      Get.back();
      Get.snackbar(
        'Success',
        'Activity added successfully',
        backgroundColor: Colors.black,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to add activity: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }
}