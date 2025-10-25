import '../../global/tips_screen.dart';
import 'package:flutter/material.dart';

class BroilerTips extends StatelessWidget {
  const BroilerTips({super.key});

  @override
  Widget build(BuildContext context) {
    return GlobalTips(
        title: 'Broiler Tips',
        tips: tips,
        days: days,
        temperature: temperature);
  }
}

final tips = [
  'Tips💡',
  'Ensure warm and dry environment.',
  'Reduce Temperature gradually.',
  'Vantilation becomes important.',
  'Check for signs of respiratory issues.',
  'Maintain biosecurity measures.',
  'Prepare for harvest at day 42.'
];

final temperature = [
  'Temperature',
  '32-34°C',
  '30-32°C',
  '27-29°C',
  '25-27°C',
  '23-25°C',
  '21-23°C'
];

final days = [
  'Days',
  '1 - 7',
  '8 - 14',
  '15 - 21',
  '22 - 28',
  '29 - 35',
  '36 - 42'
];
