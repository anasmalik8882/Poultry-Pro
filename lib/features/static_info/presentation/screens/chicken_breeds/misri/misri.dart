import '../../../../../../core/constants/global_images.dart';
import '../../../../../../core/utils/page_transition.dart';
import '../../global/options_screen.dart';
import 'package:flutter/material.dart';
import 'misri_feed_calc.dart';
import 'misri_vaccine.dart';
import 'misri_tips.dart';
import 'misri_fcr.dart';

class Misri extends StatelessWidget {
  const Misri({super.key});

  @override
  Widget build(BuildContext context) {
    return OptionsScreen(
        title: 'Golden Misri',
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
                  child: const MisriFcr()));
        },
        ontap2: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const MisriFeedCalc()));
        },
        ontap3: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const MisriVaccine()));
        },
        ontap4: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const MisriTips()));
        });
  }
}
