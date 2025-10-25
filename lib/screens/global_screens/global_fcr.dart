import 'package:flutter/material.dart';
import '../helper/helper.dart';

class GlobalFcr extends StatefulWidget {
  final String title;
  const GlobalFcr({super.key, required this.title});

  @override
  State<GlobalFcr> createState() => _GlobalFcrState();
}

class _GlobalFcrState extends State<GlobalFcr> {
  final TextEditingController chickenController = TextEditingController();
  final TextEditingController meatController = TextEditingController();
  final TextEditingController feedController = TextEditingController();
  double meatAvg = 0;
  double feedAvg = 0;
  double fcr50kg = 0;
  double result = 0;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(title: Text(widget.title)),
            body: ListView(children: [
              const SizedBox(height: 10),
              textBox('Total Chicken', chickenController),
              const SizedBox(height: 20),
              textBox('Consumed Feed 50Kg Pack', feedController),
              const SizedBox(height: 20),
              textBox('Total Live Meat', meatController),
              const SizedBox(height: 20),
              roundButton('Calculate FCR', () {
                if (chickenController.text.isEmpty ||
                    meatController.text.isEmpty ||
                    feedController.text.isEmpty) {
                  print('object');
                } else {
                  final totalChicken =
                      double.parse(chickenController.text.toString());
                  final liveMeat = double.parse(meatController.text.toString());
                  final totalFeed =
                      (double.parse(feedController.text.toString()) * 50);
                  meatAvg = liveMeat / totalChicken;
                  feedAvg = totalFeed / totalChicken;
                  result = feedAvg / meatAvg;
                  fcr50kg = result * 50;
                  meatAvg = double.parse(meatAvg.toStringAsFixed(2));
                  feedAvg = double.parse(feedAvg.toStringAsFixed(2));
                  result = double.parse(result.toStringAsFixed(2));
                  fcr50kg = double.parse(fcr50kg.toStringAsFixed(2));
                  setState(() {
                    chickenController.clear();
                    meatController.clear();
                    feedController.clear();
                  });
                }
              }),
              const SizedBox(
                height: 30,
              ),
              Center(
                  child: Text(
                'FCR (50Kg Pack) = $fcr50kg',
                style: const TextStyle(fontSize: 20),
              )),
              Center(
                  child: Text(
                'FCR per 1Kg = $result',
                style: const TextStyle(fontSize: 20),
              )),
              Center(
                  child: Text(
                'Avg weight = $meatAvg',
                style: const TextStyle(fontSize: 20),
              )),
              Center(
                  child: Text(
                'Feed Avg = $feedAvg',
                style: const TextStyle(fontSize: 20),
              )),
            ])));
  }
}
