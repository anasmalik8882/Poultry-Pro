import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeedCalcController extends GetxController {

  
  final TextEditingController chicksController = TextEditingController();
  final TextEditingController daysController = TextEditingController();

  RxBool chickValidator = false.obs;
  RxBool daysValidator = false.obs;
  RxDouble expectedFeed = 0.0.obs;
  RxDouble finalResult = 0.0.obs;
  RxString text = ''.obs;

  makeFinalResult() {
    finalResult.value = expectedFeed.value;
    if (expectedFeed.value > 0 && expectedFeed.value < 1000) {
      text.value = '(Grams)';
    }
    if (expectedFeed.value > 1000) {
      finalResult.value = (expectedFeed.value / 1000);
      text.value = '(Kg)';
    }
    if (expectedFeed.value > 50000) {
      finalResult.value = (expectedFeed.value / 50000);
      text.value = '(50 Kg Pack)';
    }
  }

  updateValidator() {
    chickValidator.value = chicksController.text.isEmpty;
    daysValidator.value = daysController.text.isEmpty;
  }

  clearText(){
    chicksController.clear();
    daysController.clear();
  }

}
