import '../../../../../../core/constants/global_images.dart';
import '../../../../../../core/utils/page_transition.dart';
import '../../global/options_screen.dart';
import 'package:flutter/material.dart';
import 'layer_feed_calc.dart';
import 'layer_vaccine.dart';
import 'layer_tips.dart';
import 'layer_fcr.dart';

class Layer extends StatelessWidget {
  const Layer({super.key});

  @override
  Widget build(BuildContext context) {
    return OptionsScreen(
        title: 'Layer',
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
        ontap3: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const LayerVaccine()));
        },
        ontap4: () {
          Navigator.push(
              context,
              PageTransition(
                  duration: const Duration(milliseconds: 600),
                  reverseDuration: const Duration(milliseconds: 600),
                  alignment: Alignment.bottomCenter,
                  child: const LayerTips()));
        });
  }
}
