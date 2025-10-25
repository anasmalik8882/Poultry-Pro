import '../../global/vaccine_screen.dart';
import 'package:flutter/material.dart';

class MisriVaccine extends StatelessWidget {
  const MisriVaccine({super.key});

  @override
  Widget build(BuildContext context) {
    return GlobalVaccine(title: 'Misri Vaccinations', titles: titles, subTitles: subTitles);
  }
}

final titles = [
  'NDV (Newcastle Disease)',
  'IB (Infectious Bronchitis)',
  'IBD (Infectious Bursal Disease)',
  'No additional vaccination',
  'NDV Booster',
  'Fowl Pox (optional)',
  'No additional vaccination',
  'Deworming',
  'IB Booster',
  'No additional vaccination',
  'NDV Booster & EDS (Egg Drop Syndrome)',
  'Deworming'
];

final subTitles = [
  '1 - 7',
  '8 - 14',
  '15 - 21',
  '22 - 28',
  '29 - 35',
  '36 - 42',
  '43 - 49',
  '50 - 70',
  '71 - 84',
  '85 - 105',
  '106 - 126',
  '127 - 140'
  ];