import 'global_screens/global_screen.dart';
import 'package:flutter/material.dart';

class Fancy extends StatelessWidget {
  const Fancy({super.key});

  @override
  Widget build(BuildContext context) {
    return GlobalScreen(
        title: 'Fancy Breeds',
        name1: 'FCR Calculator',
        name2: 'Feed Calculator',
        name3: 'Vaccinations',
        name4: 'Tips',
        image1: 'https://bit.ly/4dli2Go',
        image2: 'https://bit.ly/3WPSr1g',
        image3: 'https://bit.ly/4diYFxI',
        image4: 'https://bit.ly/4fOXNTl',
        ontap1: () {},
        ontap2: () {},
        ontap3: () {},
        ontap4: () {}
    );
  }
}