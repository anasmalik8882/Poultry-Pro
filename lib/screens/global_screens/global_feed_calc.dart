import 'package:flutter/material.dart';
import '../helper/helper.dart';

class GlobalFeedCalc extends StatefulWidget {
  final String title;
  final List <int>feedCahrt;

  const GlobalFeedCalc({
    super.key, required this.title, required this.feedCahrt,
  });

  @override
  State<GlobalFeedCalc> createState() => _GlobalFeedCalcState();
}

class _GlobalFeedCalcState extends State<GlobalFeedCalc> {
  TextEditingController chicksController = TextEditingController();
  TextEditingController daysController = TextEditingController();
  double result = 0;
  @override
  Widget build(BuildContext context) {
    double finalResult = result;
    String text = '';
    if (result > 0 && result < 1000) {
      text = '(Grams)';
    }
    if (result > 1000) {
      finalResult = result / 1000;
      text = '(Kg)';
    }
    if (result > 50000) {
      finalResult = result / 50000;
      text = '(50 Kg Pack)';
    }
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
        ),
        body: ListView(
          children: [
            const SizedBox(
              height: 50,
            ),
            textBox('Chicks', chicksController),
            const SizedBox(
              height: 30,
            ),
            textBox('Days 1 to 42', daysController),
            const SizedBox(
              height: 30,
            ),
            roundButton('Calculate', () {
              final chicks = double.parse(chicksController.text.toString());
              final days = int.parse(daysController.text.toString());
              int totalFeedPerChick = 0;

              for (var i = 0; i < days; i++) {
                totalFeedPerChick += widget.feedCahrt[i];
              }

              result = totalFeedPerChick * chicks;
              result = double.parse(result.toStringAsFixed(2));

              setState(() {
                chicksController.clear();
                daysController.clear();
              });
            }),
            const SizedBox(
              height: 30,
            ),
            Center(
                child: Text(
              'Expected Feed = $finalResult $text',
              style: const TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ))
          ],
        ),
      ),
    );
  }
}
