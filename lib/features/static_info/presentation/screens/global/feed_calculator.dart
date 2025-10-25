import '../../controllers/global_svreens/feed_calc_controller.dart';
import '../../../../../core/utils/utils.dart';
import '../../widgets/custom_textbox.dart';
import '../../widgets/round_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

final FeedCalcController feedCalcController = Get.put(FeedCalcController());

class FeedCalculator extends StatelessWidget {
  final bool isBroiler;
  final String title, hint;
  final List<int> feedCahrt;

  const FeedCalculator(
      {super.key,
      required this.hint,
      required this.title,
      this.isBroiler = false,
      required this.feedCahrt});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        body: ListView(
          children: [
            const SizedBox(
              height: 50,
            ),
            Obx(() {
              return CustomTextBox(
                  hint: 'Chicks',
                  errorText: "Chicks can't be empty",
                  validate: feedCalcController.chickValidator.value,
                  controller: feedCalcController.chicksController);
            }),
            const SizedBox(
              height: 30,
            ),
            Obx(() {
              return CustomTextBox(
                  hint: hint,
                  errorText: "Days can't be empty",
                  validate: feedCalcController.daysValidator.value,
                  controller: feedCalcController.daysController);
            }),
            const SizedBox(
              height: 30,
            ),
            RoundButton(
                text: 'Calculate',
                onPressed: () {
                  if (feedCalcController.chicksController.text.isEmpty ||
                      feedCalcController.daysController.text.isEmpty) {
                    feedCalcController.updateValidator();
                  } else {
                    feedCalcController.updateValidator();
                    if (isBroiler) {
                      if (int.parse(feedCalcController.daysController.text) <=
                        42) {
                      final chicks = double.parse(
                          feedCalcController.chicksController.text.toString());
                      final days = int.parse(
                          feedCalcController.daysController.text.toString());
                      int totalFeedPerChick = 0;

                      for (var i = 0; i < days; i++) {
                        totalFeedPerChick += feedCahrt[i];
                      }

                      feedCalcController.expectedFeed.value =
                          totalFeedPerChick * chicks;
                      feedCalcController.expectedFeed.value = double.parse(
                          feedCalcController.expectedFeed.value
                              .toStringAsFixed(2));
                      feedCalcController.makeFinalResult();
                      feedCalcController.clearText();
                    } else {
                      Utils().toastMessage('Insert Days under 42');
                    }
                    }else {
                      if (int.parse(feedCalcController.daysController.text) <=
                        140) {
                      final chicks = double.parse(
                          feedCalcController.chicksController.text.toString());
                      final days = int.parse(
                          feedCalcController.daysController.text.toString());
                      int totalFeedPerChick = 0;

                      for (var i = 0; i < days; i++) {
                        totalFeedPerChick += feedCahrt[i];
                      }

                      feedCalcController.expectedFeed.value =
                          totalFeedPerChick * chicks;
                      feedCalcController.expectedFeed.value = double.parse(
                          feedCalcController.expectedFeed.value
                              .toStringAsFixed(2));
                      feedCalcController.makeFinalResult();
                      feedCalcController.clearText();
                    } else {
                      Utils().toastMessage('Insert Days under 140');
                    }
                    }
                  }
                }),
            const SizedBox(
              height: 30,
            ),
            Center(child: Obx(
              () {
                return Text(
                  'Expected Feed = ${feedCalcController.finalResult.value} ${feedCalcController.text.value}',
                  style: const TextStyle(fontSize: 20),
                  textAlign: TextAlign.center,
                );
              },
            ))
          ],
        ),
      ),
    );
  }
}
