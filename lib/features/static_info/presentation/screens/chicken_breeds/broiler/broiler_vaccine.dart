import '../../global/vaccine_screen.dart';
import 'package:flutter/material.dart';

class BroilerVaccine extends StatelessWidget {
  const BroilerVaccine({super.key});

  @override
  Widget build(BuildContext context) {
    return GlobalVaccine(
        title: 'Broiler Vaccinations', titles: titles, subTitles: subTitles);
  }
}

final titles = [
  'NDV (New Castle Desease)',
  'IB (Infectious Bronchitis)',
  'IBD (Infectious Bursal Desease)',
  'NDV Booster'
];

final subTitles = ['1 - 7', '8 - 14', '15 - 21', '22 - 28'];
