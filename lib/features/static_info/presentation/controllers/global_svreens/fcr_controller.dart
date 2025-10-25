import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FcrController extends GetxController {
  final TextEditingController chickenController = TextEditingController();
  final TextEditingController meatController = TextEditingController();
  final TextEditingController feedController = TextEditingController();

  RxBool chickenValidator = false.obs;
  RxBool feedValidator = false.obs;
  RxBool meatValidator = false.obs;
  RxDouble meatAvg = 0.0.obs;
  RxDouble feedAvg = 0.0.obs;
  RxDouble fcr50kg = 0.0.obs;
  RxDouble result = 0.0.obs;

  fcrCalculations() {
    final totalChicken = double.parse(chickenController.text.toString());
    final liveMeat = double.parse(meatController.text.toString());
    final totalFeed = (double.parse(feedController.text.toString()) * 50);
    meatAvg.value = liveMeat / totalChicken;
    feedAvg.value = totalFeed / totalChicken;
    result.value = feedAvg.value / meatAvg.value;
    fcr50kg.value = (meatAvg.value / feedAvg.value) * 50;
    meatAvg.value = double.parse(meatAvg.value.toStringAsFixed(2));
    feedAvg.value = double.parse(feedAvg.value.toStringAsFixed(2));
    result.value = double.parse(result.value.toStringAsFixed(2));
    fcr50kg.value = double.parse(fcr50kg.value.toStringAsFixed(2));
  }

  updateValidator() {
    chickenValidator.value = chickenController.text.isEmpty;
    feedValidator.value = feedController.text.isEmpty;
    meatValidator.value = meatController.text.isEmpty;
  }

  clearText() {
    chickenController.clear();
    meatController.clear();
    feedController.clear();
  }
}
