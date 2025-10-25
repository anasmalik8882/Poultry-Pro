import '../../controllers/global_svreens/fcr_controller.dart';
import '../../widgets/custom_textbox.dart';
import '../../widgets/round_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

final FcrController fcrController = Get.put(FcrController());

class FcrCalculator extends StatelessWidget {
  final String title;
  const FcrCalculator({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(title: Text(title)),
            body: ListView(children: [
              const SizedBox(height: 10),
              Obx(() {
                return CustomTextBox(
                    hint: 'Total Chicken',
                    errorText: "Chicken can't be empty",
                    validate: fcrController.chickenValidator.value,
                    controller: fcrController.chickenController);
              }),
              const SizedBox(height: 20),
              Obx(() {
                return CustomTextBox(
                    hint: 'Consumed Feed 50Kg Pack',
                    errorText: "Feed can't be empty",
                    validate: fcrController.feedValidator.value,
                    controller: fcrController.feedController);
              }),
              const SizedBox(height: 20),
              Obx(() {
                return CustomTextBox(
                    hint: 'Total Live Meat',
                    errorText: "Live Meat can't be empty",
                    validate: fcrController.meatValidator.value,
                    controller: fcrController.meatController);
              }),
              const SizedBox(height: 20),
              RoundButton(
                  text: 'Calculate FCR',
                  onPressed: () {
                    if (fcrController.chickenController.text.isEmpty ||
                        fcrController.meatController.text.isEmpty ||
                        fcrController.feedController.text.isEmpty) {
                      fcrController.updateValidator();
                    } else {
                      fcrController.updateValidator();
                      fcrController.fcrCalculations();
                      fcrController.clearText();
                    }
                  }),
              const SizedBox(
                height: 30,
              ),
              Obx(() {
                return Text(
                  'FCR (50Kg Pack) = ${fcrController.fcr50kg.value}',
                  style: const TextStyle(fontSize: 20),
                  textAlign: TextAlign.center,
                );
              }),
              Obx(() {
                return Text(
                  'FCR per 1Kg = ${fcrController.result.value}',
                  style: const TextStyle(fontSize: 20),
                  textAlign: TextAlign.center,
                );
              }),
              Obx(() {
                return Text(
                  'Avg weight = ${fcrController.meatAvg.value}',
                  style: const TextStyle(fontSize: 20),
                  textAlign: TextAlign.center,
                );
              }),
              Obx(() {
                return Text(
                  'Feed Avg = ${fcrController.feedAvg.value}',
                  style: const TextStyle(fontSize: 20),
                  textAlign: TextAlign.center,
                );
              }),
              const SizedBox(
                height: 30,
              )
            ])));
  }
}
