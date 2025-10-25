import '../../../../../../core/constants/global_images.dart';
import '../../../../../../core/utils/page_transition.dart';
import '../../global/options_screen.dart';
import 'package:flutter/material.dart';
import 'broiler_feed_calc.dart';
import 'broiler_vaccine.dart';
import 'broiler_tips.dart';
import 'fcr.dart';

class Broiler extends StatelessWidget {
  const Broiler({super.key});

  @override
  Widget build(BuildContext context) {
    return OptionsScreen(
        title: 'Broiler',
        name1: 'FCR Calculator',
        name2: 'Feed Calculator',
        name3: 'Vaccinations',
        name4: 'Tips',
        image1: image1,
        image2: image2,
        image3: image3,
        image4: image4,
        ontap1: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const BroilerFcr()));
        },
        ontap2: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const BroilerFeedCalc()));
        },
        ontap3: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const BroilerVaccine()));
        },
        ontap4: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const BroilerTips()));
        });
  }
}
