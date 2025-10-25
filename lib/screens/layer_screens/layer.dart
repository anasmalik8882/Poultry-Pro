import '../page_transitions/page_transition.dart';
import '../global_screens/global_screen.dart';
import 'package:flutter/material.dart';
import 'layer_feed_calc.dart';
import 'layer_fcr.dart';

class Layer extends StatelessWidget {
  const Layer({super.key});

  @override
  Widget build(BuildContext context) {
    return GlobalScreen(
        title: 'Layer',
        name1: 'FCR Calculator',
        name2: 'Feed Calculator',
        name3: 'Vaccinations',
        name4: 'Tips',
        image1: 'https://bit.ly/4dli2Go',
        image2: 'https://bit.ly/3WPSr1g',
        image3: 'https://bit.ly/4diYFxI',
        image4: 'https://bit.ly/4fOXNTl',
        ontap1: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const LayerFcr()));
        },
        ontap2: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const LayerFeedCalc()));
        },
        ontap3: () {},
        ontap4: () {}
    );
  }
}
