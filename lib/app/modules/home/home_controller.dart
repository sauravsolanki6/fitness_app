import 'package:get/get.dart';
import 'package:health/health.dart';
import 'package:flutter/material.dart';

class HomeController extends GetxController {
  RxInt steps = 0.obs;
  RxDouble calories = 0.0.obs;
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  final Health health = Health();

  final List<HealthDataType> types = [
    HealthDataType.STEPS,
    HealthDataType.ACTIVE_ENERGY_BURNED,
  ];

  @override
  void onInit() {
    super.onInit();
    fetchHealthData();
  }

  Future<void> fetchHealthData() async {
    isLoading.value = true;
    errorMessage.value = '';
    steps.value = 0;
    calories.value = 0.0;

    // 1. Check for Health Connect availability on Android
    if (GetPlatform.isAndroid) {
      bool isAvailable = await health.isHealthConnectAvailable();
      if (!isAvailable) {
        // Display a message and prompt the user to install it
        errorMessage.value =
            "Health Connect is required for fitness data on Android. Please install it.";

        // Optional: Immediately launch the installation prompt
        health.installHealthConnect();

        isLoading.value = false;
        return;
      }
    }

    try {
      // 2. Request/Check authorization
      bool? hasPermissions = await health.hasPermissions(types);

      if (!(hasPermissions ?? false)) {
        bool granted = await health.requestAuthorization(types);
        if (!granted) {
          errorMessage.value =
              "Permission denied. Please allow access to fetch data.";
          isLoading.value = false;
          return;
        }
      }

      // 3. Fetch data
      DateTime endDate = DateTime.now();
      DateTime startDate = endDate.subtract(const Duration(days: 1));

      List<HealthDataPoint> data = await health.getHealthDataFromTypes(
        types: types,
        startTime: startDate,
        endTime: endDate,
      );

      int totalSteps = 0;
      double totalCalories = 0.0;

      // 4. Aggregate data
      for (var point in data) {
        final valueString = point.value.toString();

        if (point.type == HealthDataType.STEPS) {
          totalSteps += int.tryParse(valueString) ?? 0;
        } else if (point.type == HealthDataType.ACTIVE_ENERGY_BURNED) {
          totalCalories += double.tryParse(valueString) ?? 0.0;
        }
      }

      steps.value = totalSteps;
      calories.value = totalCalories;
    } catch (e) {
      // Catch any other errors, including those during authorization/fetching
      errorMessage.value = "Failed to fetch health data: ${e.toString()}";
      print("Error fetching health data: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
